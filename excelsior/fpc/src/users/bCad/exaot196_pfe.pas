unit ExAot196_pfe;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from bCad/pfe.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init196(var Image: TCodeModule);
procedure Run196(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init196(var Image: TCodeModule);
  const DataBytes: array[0..2011] of Byte = (
    112,102,101,0,100,105,114,101,99,116,105,111,110,32,105,115,32,37,100,32,33,33,33,92,110,92,110,0,243,0,0,0,
    38,1,0,0,245,0,0,0,251,0,0,0,38,1,0,0,38,1,0,0,38,1,0,0,38,1,0,0,1,1,0,0,
    38,1,0,0,7,1,0,0,13,1,0,0,19,1,0,0,38,1,0,0,25,1,0,0,31,1,0,0,169,1,0,0,
    174,1,0,0,185,1,0,0,179,1,0,0,32,32,89,101,115,0,0,0,32,32,78,111,32,0,0,0,125,2,0,0,
    131,2,0,0,32,67,79,78,84,82,79,76,32,32,0,0,32,32,32,87,114,105,116,101,32,32,32,0,32,32,32,69,
    120,105,116,32,32,32,32,0,32,32,32,81,117,105,116,32,32,32,32,0,32,32,32,76,111,97,100,32,32,32,32,0,
    32,32,32,78,97,109,101,32,32,32,32,0,83,111,117,114,99,101,61,32,32,32,32,0,32,32,68,117,112,108,105,99,
    97,116,101,0,32,32,79,112,116,105,109,105,122,101,32,0,32,32,32,67,114,101,97,116,101,32,32,0,32,32,80,108,
    111,116,116,101,114,32,70,111,110,116,32,69,100,105,116,111,114,32,86,49,46,51,49,32,32,37,99,32,75,82,79,78,
    79,83,32,49,57,57,49,32,0,0,0,0,70,111,110,116,58,0,0,0,0,0,0,0,0,0,0,0,46,112,108,102,
    0,0,0,0,0,0,0,0,78,97,109,101,32,102,111,110,116,32,32,60,42,46,112,108,102,62,58,0,0,0,0,0,
    37,115,46,112,108,102,0,0,37,115,0,0,32,70,111,110,116,58,32,37,115,32,119,61,37,100,32,104,61,37,100,0,
    32,87,32,103,114,105,100,58,0,0,0,0,32,72,32,103,114,105,100,58,0,0,0,0,46,0,0,0,94,42,46,42,
    124,42,46,112,108,102,0,0,70,105,108,101,32,34,37,115,34,58,32,37,37,115,92,110,0,0,0,0,0,0,0,0,
    114,0,0,0,70,105,108,101,115,32,97,114,101,32,110,111,116,32,102,111,117,110,100,58,32,37,115,32,92,110,0,0,
    37,115,0,0,37,115,0,0,114,119,0,0,119,0,0,0,80,76,70,32,115,97,118,101,100,32,37,115,92,110,0,0,
    99,104,97,114,61,37,36,51,98,99,32,91,37,99,93,32,32,0,0,0,87,114,105,116,101,63,0,0,69,120,105,116,
    63,0,0,0,81,117,105,116,63,0,0,0,83,111,117,114,99,101,61,32,37,36,51,98,99,32,91,37,99,93,32,0,
    67,111,112,121,32,115,111,117,114,115,101,32,116,111,32,37,36,51,98,99,32,91,37,99,93,0,0,0,67,114,97,116,
    101,32,110,101,119,32,102,111,110,116,63,0,0,0,0,0,78,79,84,32,67,82,69,65,84,69,32,32,79,82,32,76,
    79,65,68,32,70,79,78,84,33,33,33,0,12,16,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,12,16,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,9,17,0,0,201,16,0,0,39,16,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,34,17,0,0,169,17,0,0,
    52,17,0,0,103,17,0,0,169,17,0,0,68,16,0,0,169,17,0,0,108,16,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,17,16,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,9,17,0,0,201,16,0,0,39,16,0,0,
    169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,169,17,0,0,34,17,0,0,169,17,0,0,
    52,17,0,0,103,17,0,0,169,17,0,0,68,16,0,0,169,17,0,0,108,16,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,17,16,0,0,169,17,0,0,169,17,0,0,102,16,0,0,169,17,0,0,169,17,0,0,169,17,0,0,
    169,17,0,0,169,17,0,0,137,15,0,0,152,15,0,0,109,15,0,0,123,15,0,0,217,15,0,0,243,15,0,0,
    166,15,0,0,192,15,0,0,120,61,37,36,51,100,32,91,37,100,93,32,0,0,0,0,121,61,37,36,51,100,32,91,
    37,100,93,32,0,0,0,0,99,104,97,114,61,37,36,51,111,99,32,91,37,99,93,32,0,0,0,0,60,25,0,0,
    40,25,0,0,36,25,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,49,25,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,146,25,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,60,25,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,81,25,0,0,130,24,0,0,85,25,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,169,25,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,146,25,0,0,
    77,25,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,89,25,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,169,25,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,
    130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,146,25,0,0,
    77,25,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,89,25,0,0,130,24,0,0,130,24,0,0,
    44,25,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,130,24,0,0,180,24,0,0,192,24,0,0,
    168,24,0,0,156,24,0,0,248,24,0,0,14,25,0,0,226,24,0,0,204,24,0,0,36,25,0,0,40,25,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,49,26,0,0,168,0,0,0,70,1,0,0,104,1,0,0,189,1,0,0,
    234,1,0,0,147,2,0,0,116,4,0,0,248,5,0,0,37,6,0,0,75,6,0,0,150,6,0,0,162,7,0,0,
    203,6,0,0,212,9,0,0,44,10,0,0,89,10,0,0,207,10,0,0,24,11,0,0,144,11,0,0,219,11,0,0,
    4,12,0,0,128,13,0,0,44,15,0,0,129,14,0,0,170,14,0,0,227,14,0,0,26,24,0,0,175,17,0,0,
    211,17,0,0,102,18,0,0,181,20,0,0,110,21,0,0,29,21,0,0,29,23,0,0,68,23,0,0,122,23,0,0,
    246,23,0,0,22,24,0,0,25,24,0,0,232,25,0,0,16,26,0,0,15,0,0,0,36,0,0,0,12,0,0,0,
    10,0,0,0,11,0,0,0,8,0,0,0,10,0,0,0,8,0,0,0,4,0,0,0,2,3,0,0);

  begin with Image do begin
    Name := 'pfe'; Path := Name+'.pas';
    Pool := 451; Procs := 42; Code := Procs;
    Multi := 5; Extra := 832;
    Globals := 36; SetLength(Imports,14);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 130;
    Imports[2].Target := 43;
    Imports[3].Target := 129;
    Imports[4].Target := 132;
    Imports[5].Target := 67;
    Imports[6].Target := 68;
    Imports[7].Target := 134;
    Imports[8].Target := 34;
    Imports[9].Target := 36;
    Imports[10].Target := 72;
    Imports[11].Target := 6;
    Imports[12].Target := 7;
    Imports[13].Target := 45;
  end end;

procedure Run196(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B168, B183, B192, B201, B205, B211, B220, B230, B234, B240, B243, B245, B251, B257, B263, B269, B275, B281, B287, B293, B294, B317, B322, B325;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      168: goto B168;
      183: goto B183;
      192: goto B192;
      201: goto B201;
      205: goto B205;
      211: goto B211;
      220: goto B220;
      230: goto B230;
      234: goto B234;
      240: goto B240;
      243: goto B243;
      245: goto B245;
      251: goto B251;
      257: goto B257;
      263: goto B263;
      269: goto B269;
      275: goto B275;
      281: goto B281;
      287: goto B287;
      293: goto B293;
      294: goto B294;
      317: goto B317;
      322: goto B322;
      325: goto B325;
    else D.Trap('invalid continuation') end;
  B168:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+7;
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v3 := D.Words[D.Global(8)];
    v4 := Abs(v3);
    v5 := Ord(v4 > 8);
    if v5=0 then begin D.Step(205); goto B205 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(201); goto B201 end else begin D.Step(192); goto B192 end;
  B192:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],8);
    v2 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(205); goto B205 end;
  B201:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],8);
    begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Global(9)];
    v2 := Abs(v1);
    v3 := Ord(v2 > 8);
    if v3=0 then begin D.Step(234); goto B234 end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],8);
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(230); goto B230 end else begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],8);
    v2 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v2)],4);
    begin D.Step(234); goto B234 end;
  B230:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],8);
    begin D.Step(234); goto B234 end;
  B234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=15));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(293); goto B293 end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B243:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B245:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 130;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 131;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 128;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 132;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B269:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 134;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 129;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 133;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 135;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B293:
    v1 := D.Argument();
    begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Store(240);
    v2 := D.Pool()+1;
    D.ResultWord(180);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 317;
    D.Invoke(D.Target(10),13);
    Exit;
  B317:
    D.Release(2);
    D.Trap('TRAP 72');
    Exit;
  B322:
    D.Trap('TRAP 70');
    Exit;
  B325:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B326, B333, B341, B350, B359;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      326: goto B326;
      333: goto B333;
      341: goto B341;
      350: goto B350;
      359: goto B359;
    else D.Trap('invalid continuation') end;
  B326:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    PC := 333;
    D.Invoke(D.Target(4),2);
    Exit;
  B333:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(359); goto B359 end else begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 350;
    D.Invoke(D.Target(4),1);
    Exit;
  B350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(341); goto B341 end else begin D.Step(359); goto B359 end;
  B359:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B360, B369, B372, B376, B380, B387, B390, B394, B401, B406, B410, B422, B425, B429, B430, B434, B435, B439, B440, B441;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      360: goto B360;
      369: goto B369;
      372: goto B372;
      376: goto B376;
      380: goto B380;
      387: goto B387;
      390: goto B390;
      394: goto B394;
      401: goto B401;
      406: goto B406;
      410: goto B410;
      422: goto B422;
      425: goto B425;
      429: goto B429;
      430: goto B430;
      434: goto B434;
      435: goto B435;
      439: goto B439;
      440: goto B440;
      441: goto B441;
    else D.Trap('invalid continuation') end;
  B360:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+23;
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(369); goto B369 end;
  B369:
    PC := 372;
    D.Invoke(D.Target(3),5);
    Exit;
  B372:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(387); goto B387 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 380;
    D.Invoke(D.Target(3),1);
    Exit;
  B380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B387:
    PC := 390;
    D.Invoke(D.Target(4),2);
    Exit;
  B390:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(369); goto B369 end else begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 401;
    D.Invoke(D.Target(4),1);
    Exit;
  B401:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(410); goto B410 end else begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B410:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(440); goto B440 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B425:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    PC := 429;
    D.Enter(2,D.Frame^);
    Exit;
  B429:
    D.ReturnFrame();
    Exit;
  B430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    PC := 434;
    D.Enter(2,D.Frame^);
    Exit;
  B434:
    D.ReturnFrame();
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    PC := 439;
    D.Enter(2,D.Frame^);
    Exit;
  B439:
    D.ReturnFrame();
    Exit;
  B440:
    v1 := D.Argument();
    begin D.Step(441); goto B441 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B445, B448, B451, B453, B456, B458, B464, B466, B468, B470, B472, B473, B474, B477, B478, B480;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      445: goto B445;
      448: goto B448;
      451: goto B451;
      453: goto B453;
      456: goto B456;
      458: goto B458;
      464: goto B464;
      466: goto B466;
      468: goto B468;
      470: goto B470;
      472: goto B472;
      473: goto B473;
      474: goto B474;
      477: goto B477;
      478: goto B478;
      480: goto B480;
    else D.Trap('invalid continuation') end;
  B445:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(448); goto B448 end;
  B448:
    PC := 451;
    D.Invoke(D.Target(3),5);
    Exit;
  B451:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(456); goto B456 end end else begin D.Step(453); goto B453 end;
  B453:
    PC := 456;
    D.Invoke(D.Target(4),2);
    Exit;
  B456:
    v1 := D.Argument();
    if v1=0 then begin D.Step(448); goto B448 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 464;
    D.Enter(3,D.Frame^);
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 466;
    D.Enter(1,D.Frame^);
    Exit;
  B466:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(470); goto B470 end end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Argument();
    if v1=0 then begin D.Step(474); goto B474 end else begin D.Step(472); goto B472 end;
  B472:
    PC := 473;
    D.Enter(2,D.Frame^);
    Exit;
  B473:
    D.ReturnFrame();
    Exit;
  B474:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(478); goto B478 end end else begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Argument();
    if v1=0 then begin D.Step(448); goto B448 end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(448); goto B448 end;
  end;
  procedure Routine5;
  label B490, B515, B524, B527, B561, B576, B586, B599, B609, B613, B617, B621, B625, B629, B634, B637, B641, B643, B647, B649, B652, B657;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      490: goto B490;
      515: goto B515;
      524: goto B524;
      527: goto B527;
      561: goto B561;
      576: goto B576;
      586: goto B586;
      599: goto B599;
      609: goto B609;
      613: goto B613;
      617: goto B617;
      621: goto B621;
      625: goto B625;
      629: goto B629;
      634: goto B634;
      637: goto B637;
      641: goto B641;
      643: goto B643;
      647: goto B647;
      649: goto B649;
      652: goto B652;
      657: goto B657;
    else D.Trap('invalid continuation') end;
  B490:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+31;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v8 := D.ExternalWord(D.Target(10),18);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := -(1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(2147483520);
    D.ResultWord(v11);
    PC := 515;
    D.Invoke(D.Target(7),52);
    Exit;
  B515:
    v1 := D.Argument();
    v2 := D.Check(Int64(v1)+32);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 <= 45);
    if v3=0 then begin D.Step(527); goto B527 end else begin D.Step(524); goto B524 end;
  B524:
    D.Words[D.Check(D.Frame^+7)] := 45;
    begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Reserve(5);
    v2 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := LongInt(Int64(360) - (v4));
    D.Words[D.Check(Int64(v1)+1)] := v5;
    D.Words[D.Check(Int64(v1)+2)] := 30;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v6;
    D.Words[D.Check(Int64(v1)+4)] := 60;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := -(1);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 561;
    D.Invoke(D.Target(10),40);
    Exit;
  B561:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Pool()+27;
    v3 := -(1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 576;
    D.Invoke(D.Target(10),42);
    Exit;
  B576:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(121);
    D.ResultWord(1);
    PC := 586;
    D.Invoke(D.Target(10),44);
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    v2 := D.Pool()+29;
    v3 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 599;
    D.Invoke(D.Target(10),42);
    Exit;
  B599:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(110);
    D.ResultWord(1);
    PC := 609;
    D.Invoke(D.Target(10),44);
    Exit;
  B609:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 613;
    D.Invoke(D.Target(10),45);
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 617;
    D.Invoke(D.Target(10),47);
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 621;
    D.Invoke(D.Target(10),48);
    Exit;
  B621:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(652); goto B652 end else begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 629;
    D.Invoke(D.Target(10),50);
    Exit;
  B629:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(649); goto B649 end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B637:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 641;
    D.Invoke(D.Target(10),46);
    Exit;
  B641:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B643:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 647;
    D.Invoke(D.Target(10),46);
    Exit;
  B647:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B649:
    v1 := D.Argument();
    begin D.Step(613); goto B613 end;
  B652:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 657;
    D.Invoke(D.Target(10),41);
    Exit;
  B657:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B659, B714, B718, B760, B769, B803, B839, B875, B911, B947, B985, B1023, B1061, B1099, B1137;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      659: goto B659;
      714: goto B714;
      718: goto B718;
      760: goto B760;
      769: goto B769;
      803: goto B803;
      839: goto B839;
      875: goto B875;
      911: goto B911;
      947: goto B947;
      985: goto B985;
      1023: goto B1023;
      1061: goto B1061;
      1099: goto B1099;
      1137: goto B1137;
    else D.Trap('invalid continuation') end;
  B659:
    D.Reserve(5);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 310;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+1)] := 34;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+2)] := 150;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+3)] := 284;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v7;
    D.Words[D.Check(Int64(v7)+0)] := 314;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+1)] := 38;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+2)] := 142;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+3)] := 276;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 714;
    D.Invoke(D.Target(10),6);
    Exit;
  B714:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 8;
    begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>8) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 319;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(22) * (v6));
    v8 := LongInt(Int64(270) - (v7));
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+2)] := 132;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v10)+3)] := 18;
    v11 := D.Words[D.Global(15)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>8) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    D.ResultWord(v14);
    D.ResultWord(0);
    PC := 760;
    D.Invoke(D.Target(10),8);
    Exit;
  B760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(718); goto B718 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := D.Check(Int64(v8)+25);
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+33;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 803;
    D.Invoke(D.Target(7),47);
    Exit;
  B803:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+36;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 839;
    D.Invoke(D.Target(7),47);
    Exit;
  B839:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+39;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 875;
    D.Invoke(D.Target(7),47);
    Exit;
  B875:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+42;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 911;
    D.Invoke(D.Target(7),47);
    Exit;
  B911:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+12)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+13)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+45;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 947;
    D.Invoke(D.Target(7),47);
    Exit;
  B947:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+16)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+17)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+48;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 985;
    D.Invoke(D.Target(7),47);
    Exit;
  B985:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+21)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+51;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 1023;
    D.Invoke(D.Target(7),47);
    Exit;
  B1023:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+24)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+25)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+54;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 1061;
    D.Invoke(D.Target(7),47);
    Exit;
  B1061:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+28)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+29)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+57;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 1099;
    D.Invoke(D.Target(7),47);
    Exit;
  B1099:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+32)];
    v6 := D.Check(Int64(v5)+31);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+33)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Pool()+60;
    v12 := -(1);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 1137;
    D.Invoke(D.Target(7),47);
    Exit;
  B1137:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1140, B1211, B1220, B1277, B1301, B1313, B1324, B1350, B1361, B1365, B1394, B1405, B1410, B1444, B1455, B1456, B1496, B1525;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1140: goto B1140;
      1211: goto B1211;
      1220: goto B1220;
      1277: goto B1277;
      1301: goto B1301;
      1313: goto B1313;
      1324: goto B1324;
      1350: goto B1350;
      1361: goto B1361;
      1365: goto B1365;
      1394: goto B1394;
      1405: goto B1405;
      1410: goto B1410;
      1444: goto B1444;
      1455: goto B1455;
      1456: goto B1456;
      1496: goto B1496;
      1525: goto B1525;
    else D.Trap('invalid continuation') end;
  B1140:
    D.Reserve(9);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v5)+1)] := 20;
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v6)+2)] := 480;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v7)+3)] := 321;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v8;
    D.Words[D.Check(Int64(v8)+0)] := 4;
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v9)+1)] := 24;
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v10)+2)] := 476;
    v11 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v11)+3)] := 317;
    v12 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v12)+0)] := 0;
    v13 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v13)+2)] := 7;
    v14 := D.ExternalWord(D.Target(7),9);
    D.Store(v14);
    v15 := D.Words[D.Global(12)];
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(480);
    D.ResultWord(361);
    PC := 1211;
    D.Invoke(D.Target(7),38);
    Exit;
  B1211:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1220;
    D.Invoke(D.Target(10),6);
    Exit;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (2));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v5) - (290));
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v7)+2)] := 276;
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v8)+3)] := 276;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(Int64(v11) - (4));
    D.Words[D.Check(Int64(v9)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) - (4));
    D.Words[D.Check(Int64(v13)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+12)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := LongInt(Int64(v19) + (8));
    D.Words[D.Check(Int64(v17)+2)] := v20;
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(Int64(v22)+3)];
    v24 := LongInt(Int64(v23) + (8));
    D.Words[D.Check(Int64(v21)+3)] := v24;
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v25);
    D.ResultWord(v26);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1277;
    D.Invoke(D.Target(10),6);
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+1)] := 342;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+2)] := 477;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+3)] := 16;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1301;
    D.Invoke(D.Target(10),8);
    Exit;
  B1301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 16;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1313;
    D.Invoke(D.Target(10),8);
    Exit;
  B1313:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+3)] := 7;
    D.Words[D.Check(D.Frame^+9)] := 2;
    D.Words[D.Check(D.Frame^+12)] := 16;
    begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(7)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) * (17));
    v7 := LongInt(Int64(v4) - (v6));
    v8 := D.Words[D.Global(6)];
    v9 := LongInt(Int64(v8) + (271));
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) * (17));
    v13 := LongInt(Int64(v10) - (v12));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v13);
    PC := 1350;
    D.Invoke(D.Target(7),34);
    Exit;
  B1350:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1324); goto B1324 end else begin D.Step(1361); goto B1361 end;
  B1361:
    D.Words[D.Check(D.Frame^+9)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 15;
    begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) * (17));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Global(7)];
    v8 := LongInt(Int64(v7) - (17));
    v9 := D.Words[D.Global(6)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) * (17));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(7)];
    v14 := LongInt(Int64(v13) - (288));
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 1394;
    D.Invoke(D.Target(7),34);
    Exit;
  B1394:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1405); goto B1405 end;
  B1405:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := v4 and (15);
    v6 := LongInt(Int64(v5) * (17));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := LongInt(Int64(v7) + (5));
    v9 := D.Words[D.Global(7)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := SarLongInt(v10,4 and 31);
    v12 := LongInt(Int64(v11) + (2));
    v13 := LongInt(Int64(v12) * (17));
    v14 := LongInt(Int64(v9) - (v13));
    v15 := LongInt(Int64(v14) + (2));
    v16 := D.ExternalWord(D.Target(10),18);
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1444;
    D.Invoke(D.Target(7),51);
    Exit;
  B1444:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1410); goto B1410 end else begin D.Step(1455); goto B1455 end;
  B1455:
    PC := 1456;
    D.Enter(6,D.Frame^);
    Exit;
  B1456:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(4);
    v3 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.Words[D.Check(Int64(v2)+2)] := 24;
    D.Words[D.Check(Int64(v2)+3)] := 344;
    v5 := D.ExternalWord(D.Target(10),18);
    v6 := D.Pool()+63;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(44);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v7)+0)] := 176;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 1496;
    D.Invoke(D.Target(7),47);
    Exit;
  B1496:
    D.Release(5);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.Words[D.Check(Int64(v1)+2)] := 6;
    D.Words[D.Check(Int64(v1)+3)] := 4;
    v4 := D.ExternalWord(D.Target(10),18);
    v5 := D.Pool()+75;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(5);
    D.ResultWord(0);
    D.ResultWord(5);
    PC := 1525;
    D.Invoke(D.Target(7),49);
    Exit;
  B1525:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1528;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1528: goto B1528;
    else D.Trap('invalid continuation') end;
  B1528:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    v3 := 0 or (v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 and (255);
    v7 := v4 or (v6);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := v9 and (255);
    v11 := v8 or (v10);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := LongInt(RolDWord(Cardinal(v11),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := v13 and (255);
    v15 := v12 or (v14);
    D.Words[D.Check(D.Frame^+8)] := v15;
    D.ResultWord(v15);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1573;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1573: goto B1573;
    else D.Trap('invalid continuation') end;
  B1573:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (255);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(RorDWord(Cardinal(v4),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := v7 and (255);
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := v12 and (255);
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(RorDWord(Cardinal(v14),8 and 31));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := v17 and (255);
    D.Words[D.Check(Int64(v16)+0)] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1611, B1624, B1625, B1637, B1643, B1649, B1661, B1680;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1611: goto B1611;
      1624: goto B1624;
      1625: goto B1625;
      1637: goto B1637;
      1643: goto B1643;
      1649: goto B1649;
      1661: goto B1661;
      1680: goto B1680;
    else D.Trap('invalid continuation') end;
  B1611:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := Ord(v4 > v7);
    if v8=0 then begin D.Step(1625); goto B1625 end else begin D.Step(1624); goto B1624 end;
  B1624:
    D.ReturnFrame();
    Exit;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1637;
    D.Invoke(D.Target(14),3);
    Exit;
  B1637:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1643); goto B1643 end;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+(v2))] := v5;
    D.ReturnFrame();
    Exit;
  B1649:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(1680); goto B1680 end else begin D.Step(1661); goto B1661 end;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Check(v1);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(v6);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(Int64(v5)+(v3))] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) - (1));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := Ord(v12 < v13);
    if v14=0 then begin D.Step(1661); goto B1661 end else begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+(v2))] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1686, B1696, B1697, B1709, B1728, B1738;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1686: goto B1686;
      1696: goto B1696;
      1697: goto B1697;
      1709: goto B1709;
      1728: goto B1728;
      1738: goto B1738;
    else D.Trap('invalid continuation') end;
  B1686:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(1697); goto B1697 end else begin D.Step(1696); goto B1696 end;
  B1696:
    D.ReturnFrame();
    Exit;
  B1697:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1709); goto B1709 end;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Check(v5);
    if (v7<0) or (v7>D.Words[D.Check(v8+1)]) then D.Trap('dynamic array range');
    v9 := D.Words[v8];
    v10 := D.Words[D.Check(Int64(v9)+(v7))];
    D.Words[D.Check(Int64(v4)+(v2))] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+6)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(1709); goto B1709 end else begin D.Step(1728); goto B1728 end;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 1738;
    D.Invoke(D.Target(14),3);
    Exit;
  B1738:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1739, B1748, B1751, B1761, B1777, B1782, B1786, B1792, B1813, B1818, B1823, B1833, B1835, B1840, B1846, B1851, B1856, B1866, B1868, B1873, B1879, B1884, B1889, B1899, B1901, B1906, B1912, B1917, B1922, B1932, B1934, B1939, B1945, B1950, B1953;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1739: goto B1739;
      1748: goto B1748;
      1751: goto B1751;
      1761: goto B1761;
      1777: goto B1777;
      1782: goto B1782;
      1786: goto B1786;
      1792: goto B1792;
      1813: goto B1813;
      1818: goto B1818;
      1823: goto B1823;
      1833: goto B1833;
      1835: goto B1835;
      1840: goto B1840;
      1846: goto B1846;
      1851: goto B1851;
      1856: goto B1856;
      1866: goto B1866;
      1868: goto B1868;
      1873: goto B1873;
      1879: goto B1879;
      1884: goto B1884;
      1889: goto B1889;
      1899: goto B1899;
      1901: goto B1901;
      1906: goto B1906;
      1912: goto B1912;
      1917: goto B1917;
      1922: goto B1922;
      1932: goto B1932;
      1934: goto B1934;
      1939: goto B1939;
      1945: goto B1945;
      1950: goto B1950;
      1953: goto B1953;
    else D.Trap('invalid continuation') end;
  B1739:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(1751); goto B1751 end else begin D.Step(1748); goto B1748 end;
  B1748:
    D.Trap('TRAP 72');
    Exit;
  B1751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(0))];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 1761;
    D.Enter(10,D.Frame^);
    Exit;
  B1761:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(0))];
    v6 := D.Check(D.Frame^+5);
    v7 := D.Check(D.Frame^+6);
    v8 := D.Check(D.Frame^+7);
    v9 := D.Check(D.Frame^+8);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1777;
    D.Enter(9,D.Frame^);
    Exit;
  B1777:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1782;
    D.Enter(11,D.Frame^);
    Exit;
  B1782:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 1;
    begin D.Step(1786); goto B1786 end;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1950); goto B1950 end else begin D.Step(1792); goto B1792 end;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v6<0) or (v6>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v6))];
    v10 := D.Check(D.Frame^+9);
    v11 := D.Check(D.Frame^+10);
    v12 := D.Check(D.Frame^+11);
    v13 := D.Check(D.Frame^+12);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 1813;
    D.Enter(9,D.Frame^);
    Exit;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1846); goto B1846 end else begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1846); goto B1846 end else begin D.Step(1823); goto B1823 end;
  B1823:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1833;
    D.Enter(8,D.Frame^);
    Exit;
  B1833:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1835;
    D.Enter(10,D.Frame^);
    Exit;
  B1835:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1840;
    D.Enter(11,D.Frame^);
    Exit;
  B1840:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1786); goto B1786 end;
  B1846:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1879); goto B1879 end else begin D.Step(1851); goto B1851 end;
  B1851:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1879); goto B1879 end else begin D.Step(1856); goto B1856 end;
  B1856:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1866;
    D.Enter(8,D.Frame^);
    Exit;
  B1866:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1868;
    D.Enter(10,D.Frame^);
    Exit;
  B1868:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1873;
    D.Enter(11,D.Frame^);
    Exit;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1786); goto B1786 end;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1912); goto B1912 end else begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1912); goto B1912 end else begin D.Step(1889); goto B1889 end;
  B1889:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1899;
    D.Enter(8,D.Frame^);
    Exit;
  B1899:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1901;
    D.Enter(10,D.Frame^);
    Exit;
  B1901:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1906;
    D.Enter(11,D.Frame^);
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1786); goto B1786 end;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1945); goto B1945 end else begin D.Step(1917); goto B1917 end;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1945); goto B1945 end else begin D.Step(1922); goto B1922 end;
  B1922:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1932;
    D.Enter(8,D.Frame^);
    Exit;
  B1932:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1934;
    D.Enter(10,D.Frame^);
    Exit;
  B1934:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1939;
    D.Enter(11,D.Frame^);
    Exit;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1786); goto B1786 end;
  B1945:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1786); goto B1786 end;
  B1950:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1953); goto B1953 end;
  B1953:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1954, B1993, B1994, B1997, B2003, B2018, B2023, B2028, B2048, B2050, B2055, B2077, B2082, B2094, B2123, B2125, B2129, B2141, B2148, B2170, B2218, B2241, B2251, B2258, B2269, B2274, B2291, B2303, B2323, B2335, B2349, B2351, B2363, B2389, B2401, B2415, B2433, B2448, B2484, B2494, B2501;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      1954: goto B1954;
      1993: goto B1993;
      1994: goto B1994;
      1997: goto B1997;
      2003: goto B2003;
      2018: goto B2018;
      2023: goto B2023;
      2028: goto B2028;
      2048: goto B2048;
      2050: goto B2050;
      2055: goto B2055;
      2077: goto B2077;
      2082: goto B2082;
      2094: goto B2094;
      2123: goto B2123;
      2125: goto B2125;
      2129: goto B2129;
      2141: goto B2141;
      2148: goto B2148;
      2170: goto B2170;
      2218: goto B2218;
      2241: goto B2241;
      2251: goto B2251;
      2258: goto B2258;
      2269: goto B2269;
      2274: goto B2274;
      2291: goto B2291;
      2303: goto B2303;
      2323: goto B2323;
      2335: goto B2335;
      2349: goto B2349;
      2351: goto B2351;
      2363: goto B2363;
      2389: goto B2389;
      2401: goto B2401;
      2415: goto B2415;
      2433: goto B2433;
      2448: goto B2448;
      2484: goto B2484;
      2494: goto B2494;
      2501: goto B2501;
    else D.Trap('invalid continuation') end;
  B1954:
    D.Reserve(21);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+21)] := v4;
    v5 := D.Check(D.Frame^+5);
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v6) + (2));
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    D.ForwardWords(v5,v10,2);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(1994); goto B1994 end else begin D.Step(1993); goto B1993 end;
  B1993:
    D.ReturnFrame();
    Exit;
  B1994:
    D.Words[D.Check(D.Frame^+22)] := 0;
    begin D.Step(1997); goto B1997 end;
  B1997:
    v1 := D.Words[D.Check(D.Frame^+22)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2055); goto B2055 end else begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Check(D.Frame^+11);
    v6 := D.Check(D.Frame^+12);
    v7 := D.Check(D.Frame^+13);
    v8 := D.Check(D.Frame^+14);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2018;
    D.Enter(9,D.Frame^);
    Exit;
  B2018:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+22)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Check(D.Frame^+5);
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 2048;
    D.Invoke(D.Target(14),3);
    Exit;
  B2048:
    begin D.Step(1997); goto B1997 end;
  B2050:
    v1 := D.Check(D.Frame^+22);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1997); goto B1997 end;
  B2055:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Check(D.Frame^+20);
    v5 := D.Check(D.Frame^+21);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2125); goto B2125 end else begin D.Step(2082); goto B2082 end;
  B2082:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Check(D.Frame^+21);
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 2094;
    D.Invoke(D.Target(14),3);
    Exit;
  B2094:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(D.Frame^+21)];
    if (v8<0) or (v8>v8) then D.Trap('range');
    v9 := LongInt(Int64(v8) + (v8));
    v10 := LongInt(Int64(v7) + (v9));
    D.ResultWord(v10);
    PC := 2123;
    D.Enter(13,D.Frame^);
    Exit;
  B2123:
    begin D.Step(2077); goto B2077 end;
  B2125:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2129); goto B2129 end;
  B2129:
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+19)] := v2;
    begin D.Step(2141); goto B2141 end;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2274); goto B2274 end else begin D.Step(2148); goto B2148 end;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Check(v5);
    if (0<0) or (0>D.Words[D.Check(v6+1)]) then D.Trap('dynamic array range');
    v7 := D.Words[v6];
    v8 := D.Words[D.Check(Int64(v7)+(0))];
    v9 := D.Check(D.Frame^+11);
    v10 := D.Check(D.Frame^+12);
    v11 := D.Check(D.Frame^+13);
    v12 := D.Check(D.Frame^+14);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2170;
    D.Enter(9,D.Frame^);
    Exit;
  B2170:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(D.Frame^+15)] := v15;
    v16 := D.Words[D.Check(D.Frame^+20)];
    v17 := D.Words[D.Check(D.Frame^+17)];
    v18 := D.Words[D.Check(D.Frame^+21)];
    if (v17<0) or (v17>v18) then D.Trap('range');
    v19 := LongInt(Int64(v17) + (v17));
    v20 := LongInt(Int64(v16) + (v19));
    v21 := D.Words[D.Check(D.Frame^+20)];
    v22 := D.Words[D.Check(D.Frame^+17)];
    v23 := D.Words[D.Check(D.Frame^+21)];
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := LongInt(Int64(v22) + (v22));
    v25 := LongInt(Int64(v21) + (v24));
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := D.Check(v20);
    if (v26<0) or (v26>D.Words[D.Check(v27+1)]) then D.Trap('dynamic array range');
    v28 := D.Words[v27];
    v29 := D.Words[D.Check(Int64(v28)+(v26))];
    v30 := D.Check(D.Frame^+11);
    v31 := D.Check(D.Frame^+12);
    v32 := D.Check(D.Frame^+13);
    v33 := D.Check(D.Frame^+14);
    D.ResultWord(v29);
    D.ResultWord(v30);
    D.ResultWord(v31);
    D.ResultWord(v32);
    D.ResultWord(v33);
    PC := 2218;
    D.Enter(9,D.Frame^);
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(D.Frame^+16)] := v15;
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Words[D.Check(D.Frame^+19)];
    v18 := Ord(v16 < v17);
    if v18=0 then begin D.Step(2251); goto B2251 end else begin D.Step(2241); goto B2241 end;
  B2241:
    D.Words[D.Check(D.Frame^+23)] := 1;
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(2251); goto B2251 end;
  B2251:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2269); goto B2269 end else begin D.Step(2258); goto B2258 end;
  B2258:
    D.Words[D.Check(D.Frame^+23)] := 0;
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+18)] := v2;
    begin D.Step(2269); goto B2269 end;
  B2269:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2141); goto B2141 end;
  B2274:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+22)] := v6;
    v7 := D.Words[D.Check(D.Frame^+23)];
    if v7=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2291); goto B2291 end;
  B2291:
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2335); goto B2335 end else begin D.Step(2303); goto B2303 end;
  B2303:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+21)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v5));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v12);
    PC := 2323;
    D.Enter(10,D.Frame^);
    Exit;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2303); goto B2303 end else begin D.Step(2335); goto B2335 end;
  B2335:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+12);
    v6 := D.Check(D.Frame^+9);
    v7 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2349;
    D.Enter(9,D.Frame^);
    Exit;
  B2349:
    begin D.Step(2415); goto B2415 end;
  B2351:
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(D.Frame^+24)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2401); goto B2401 end else begin D.Step(2363); goto B2363 end;
  B2363:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+20)];
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+21)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v5));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^+22)];
    v10 := D.Words[D.Check(D.Frame^+17)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := D.Check(v8);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    v14 := D.Words[D.Check(Int64(v13)+(v11))];
    v15 := LongInt(RorDWord(Cardinal(v14),16 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v15);
    PC := 2389;
    D.Enter(10,D.Frame^);
    Exit;
  B2389:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2363); goto B2363 end else begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Check(D.Frame^+11);
    v5 := D.Check(D.Frame^+12);
    v6 := D.Check(D.Frame^+9);
    v7 := D.Check(D.Frame^+10);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2415;
    D.Enter(9,D.Frame^);
    Exit;
  B2415:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 2433;
    D.Invoke(D.Target(14),3);
    Exit;
  B2433:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+24)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(2484); goto B2484 end else begin D.Step(2448); goto B2448 end;
  B2448:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+21)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := D.Words[D.Check(D.Frame^+17)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+21)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := LongInt(Int64(v8) + (v8));
    v11 := LongInt(Int64(v6) + (v10));
    D.ForwardWords(v5,v11,2);
    v12 := D.Words[D.Check(D.Frame^+17)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+17)] := v13;
    v14 := D.Words[D.Check(D.Frame^+24)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(2448); goto B2448 end else begin D.Step(2484); goto B2484 end;
  B2484:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Check(D.Frame^+21);
    v3 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 2494;
    D.Invoke(D.Target(14),3);
    Exit;
  B2494:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2129); goto B2129 end else begin D.Step(2501); goto B2501 end;
  B2501:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Check(D.Frame^+7);
    D.ForwardWords(v5,v6,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2516, B2565, B2575, B2577, B2588, B2594, B2597, B2600, B2602;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2516: goto B2516;
      2565: goto B2565;
      2575: goto B2575;
      2577: goto B2577;
      2588: goto B2588;
      2594: goto B2594;
      2597: goto B2597;
      2600: goto B2600;
      2602: goto B2602;
    else D.Trap('invalid continuation') end;
  B2516:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v8;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Pool()+77;
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    D.Words[D.Check(D.Frame^+9)] := 1;
    v12 := D.Reserve(5);
    D.Words[D.Check(Int64(v12)+0)] := 245;
    D.Words[D.Check(Int64(v12)+1)] := 12;
    D.Words[D.Check(Int64(v12)+2)] := 70;
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+4)] := v13;
    D.Words[D.Check(Int64(v12)+3)] := 31;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := -(1);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(2147483520);
    D.ResultWord(v16);
    PC := 2565;
    D.Invoke(D.Target(10),21);
    Exit;
  B2565:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+78;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(2577); goto B2577 end else begin D.Step(2575); goto B2575 end;
  B2575:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2588;
    D.Invoke(D.Target(6),15);
    Exit;
  B2588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2594); goto B2594 end;
  B2594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(2597); goto B2597 end;
  B2597:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(2602); goto B2602 end else begin D.Step(2600); goto B2600 end;
  B2600:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2602:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2604, B2617, B2625, B2627, B2645;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2604: goto B2604;
      2617: goto B2617;
      2625: goto B2625;
      2627: goto B2627;
      2645: goto B2645;
    else D.Trap('invalid continuation') end;
  B2604:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2617;
    D.Invoke(D.Target(6),1);
    Exit;
  B2617:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (4));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2627); goto B2627 end else begin D.Step(2625); goto B2625 end;
  B2625:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2627:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+6);
    v5 := D.Pool()+79;
    v6 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    PC := 2645;
    D.Invoke(D.Target(6),14);
    Exit;
  B2645:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2649, B2692, B2702, B2706, B2709, B2733, B2737, B2761, B2763, B2765;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2649: goto B2649;
      2692: goto B2692;
      2702: goto B2702;
      2706: goto B2706;
      2709: goto B2709;
      2733: goto B2733;
      2737: goto B2737;
      2761: goto B2761;
      2763: goto B2763;
      2765: goto B2765;
    else D.Trap('invalid continuation') end;
  B2649:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+81;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Reserve(5);
    D.Words[D.Check(Int64(v6)+0)] := 245;
    D.Words[D.Check(Int64(v6)+1)] := 12;
    D.Words[D.Check(Int64(v6)+2)] := 150;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    D.Words[D.Check(Int64(v6)+3)] := 31;
    v8 := D.Pool()+82;
    v9 := -(1);
    D.ResultWord(v8);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v9);
    PC := 2692;
    D.Invoke(D.Target(10),21);
    Exit;
  B2692:
    D.Release(5);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+87;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(2765); goto B2765 end else begin D.Step(2702); goto B2702 end;
  B2702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2706;
    D.Enter(15,D.Frame^);
    Exit;
  B2706:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2737); goto B2737 end else begin D.Step(2709); goto B2709 end;
  B2709:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+88;
    D.ResultWord(v5);
    D.ResultWord(6);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2733;
    D.Invoke(D.Target(6),4);
    Exit;
  B2733:
    D.Release(3);
    begin D.Step(2763); goto B2763 end;
  B2737:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+90;
    D.ResultWord(v5);
    D.ResultWord(2);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 2761;
    D.Invoke(D.Target(6),4);
    Exit;
  B2761:
    D.Release(3);
    begin D.Step(2763); goto B2763 end;
  B2763:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2765:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B2767, B2788, B2837;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2767: goto B2767;
      2788: goto B2788;
      2837: goto B2837;
    else D.Trap('invalid continuation') end;
  B2767:
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := D.ExternalWord(D.Target(10),11);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.ExternalWord(D.Target(7),9);
    D.Store(v3);
    v4 := D.Words[D.Global(12)];
    D.ResultWord(v4);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(476);
    D.ResultWord(15);
    PC := 2788;
    D.Invoke(D.Target(7),38);
    Exit;
  B2788:
    D.Release(1);
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(4);
    v4 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.Words[D.Check(Int64(v3)+2)] := 6;
    D.Words[D.Check(Int64(v3)+3)] := 4;
    v6 := D.ExternalWord(D.Target(10),18);
    v7 := D.Pool()+91;
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(19);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v8)+1)] := v11;
    v12 := D.Words[D.Global(4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v8)+2)] := v13;
    D.RestoreValues(v8);
    D.ResultWord(2);
    PC := 2837;
    D.Invoke(D.Target(7),47);
    Exit;
  B2837:
    D.Release(7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2840, B2848, B2851, B2852, B2860, B2863, B2864, B2869, B2872, B2873, B2882, B2903, B2910, B2915, B2917, B2921, B2923, B2928, B2957, B2959;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2840: goto B2840;
      2848: goto B2848;
      2851: goto B2851;
      2852: goto B2852;
      2860: goto B2860;
      2863: goto B2863;
      2864: goto B2864;
      2869: goto B2869;
      2872: goto B2872;
      2873: goto B2873;
      2882: goto B2882;
      2903: goto B2903;
      2910: goto B2910;
      2915: goto B2915;
      2917: goto B2917;
      2921: goto B2921;
      2923: goto B2923;
      2928: goto B2928;
      2957: goto B2957;
      2959: goto B2959;
    else D.Trap('invalid continuation') end;
  B2840:
    D.Reserve(2);
    v1 := D.Pool()+96;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    PC := 2848;
    D.Enter(14,D.Frame^);
    Exit;
  B2848:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2852); goto B2852 end else begin D.Step(2851); goto B2851 end;
  B2851:
    D.ReturnFrame();
    Exit;
  B2852:
    v1 := D.Pool()+99;
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v3);
    PC := 2860;
    D.Enter(14,D.Frame^);
    Exit;
  B2860:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2864); goto B2864 end else begin D.Step(2863); goto B2863 end;
  B2863:
    D.ReturnFrame();
    Exit;
  B2864:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 2869;
    D.Enter(16,D.Frame^);
    Exit;
  B2869:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2873); goto B2873 end else begin D.Step(2872); goto B2872 end;
  B2872:
    D.ReturnFrame();
    Exit;
  B2873:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    D.ForwardWords(v1,v2,8);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(2882); goto B2882 end;
  B2882:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (514));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v2)+(v3))] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2882); goto B2882 end else begin D.Step(2903); goto B2903 end;
  B2903:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 72);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2915); goto B2915 end end else begin D.Step(2910); goto B2910 end;
  B2910:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 48);
    D.ResultWord(v3);
    begin D.Step(2915); goto B2915 end;
  B2915:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2921); goto B2921 end else begin D.Step(2917); goto B2917 end;
  B2917:
    D.Words[D.Global(13)] := 4;
    begin D.Step(2923); goto B2923 end;
  B2921:
    D.Words[D.Global(13)] := 6;
    begin D.Step(2923); goto B2923 end;
  B2923:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(2928); goto B2928 end;
  B2928:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(2928); goto B2928 end else begin D.Step(2957); goto B2957 end;
  B2957:
    PC := 2959;
    D.Enter(17,D.Frame^);
    Exit;
  B2959:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2960, B3000, B3006, B3010, B3012, B3020, B3026, B3031, B3034;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2960: goto B2960;
      3000: goto B3000;
      3006: goto B3006;
      3010: goto B3010;
      3012: goto B3012;
      3020: goto B3020;
      3026: goto B3026;
      3031: goto B3031;
      3034: goto B3034;
    else D.Trap('invalid continuation') end;
  B2960:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := D.Reserve(6);
    v2 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (120));
    D.Words[D.Check(Int64(v1)+2)] := v5;
    D.Words[D.Check(Int64(v1)+3)] := 100;
    D.Words[D.Check(Int64(v1)+4)] := 120;
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v6 := D.Pool()+102;
    v7 := D.Pool()+103;
    D.ResultWord(v6);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(10);
    D.ResultWord(3);
    PC := 3000;
    D.Invoke(D.Target(10),52);
    Exit;
  B3000:
    D.Release(6);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3006;
    D.Invoke(D.Target(10),57);
    Exit;
  B3006:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 3010;
    D.Invoke(D.Target(10),58);
    Exit;
  B3010:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3026); goto B3026 end else begin D.Step(3012); goto B3012 end;
  B3012:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3020;
    D.Invoke(D.Target(10),60);
    Exit;
  B3020:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3026;
    D.Invoke(D.Target(10),59);
    Exit;
  B3026:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 3031;
    D.Invoke(D.Target(10),53);
    Exit;
  B3031:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3034;
    D.Enter(15,D.Frame^);
    Exit;
  B3034:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3035, B3043, B3073, B3075;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3035: goto B3035;
      3043: goto B3043;
      3073: goto B3073;
      3075: goto B3075;
    else D.Trap('invalid continuation') end;
  B3035:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3075); goto B3075 end else begin D.Step(3043); goto B3043 end;
  B3043:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.ExternalWord(D.Target(5),9);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v2)+1)] := 240;
    v4 := D.Pool()+106;
    D.ResultWord(180);
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3073;
    D.Invoke(D.Target(10),14);
    Exit;
  B3073:
    D.Release(3);
    begin D.Step(3075); goto B3075 end;
  B3075:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3076, B3093, B3101, B3122, B3131, B3133, B3151, B3156, B3157, B3169, B3175, B3198, B3201, B3226, B3253, B3259, B3279, B3286, B3288, B3293, B3314, B3319, B3321, B3325, B3327, B3329, B3338, B3362, B3384, B3414, B3423, B3428, B3455;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3076: goto B3076;
      3093: goto B3093;
      3101: goto B3101;
      3122: goto B3122;
      3131: goto B3131;
      3133: goto B3133;
      3151: goto B3151;
      3156: goto B3156;
      3157: goto B3157;
      3169: goto B3169;
      3175: goto B3175;
      3198: goto B3198;
      3201: goto B3201;
      3226: goto B3226;
      3253: goto B3253;
      3259: goto B3259;
      3279: goto B3279;
      3286: goto B3286;
      3288: goto B3288;
      3293: goto B3293;
      3314: goto B3314;
      3319: goto B3319;
      3321: goto B3321;
      3325: goto B3325;
      3327: goto B3327;
      3329: goto B3329;
      3338: goto B3338;
      3362: goto B3362;
      3384: goto B3384;
      3414: goto B3414;
      3423: goto B3423;
      3428: goto B3428;
      3455: goto B3455;
    else D.Trap('invalid continuation') end;
  B3076:
    D.Reserve(11);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(3133); goto B3133 end else begin D.Step(3093); goto B3093 end;
  B3093:
    v1 := D.Words[D.Global(11)];
    v2 := D.Pool()+111;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(3133); goto B3133 end else begin D.Step(3101); goto B3101 end;
  B3101:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),2);
    v3 := D.ExternalWord(D.Target(1),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 3122;
    D.Invoke(D.Target(6),3);
    Exit;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 3131;
    D.Invoke(D.Target(6),3);
    Exit;
  B3131:
    begin D.Step(3157); goto B3157 end;
  B3133:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(286);
    D.ResultWord(198);
    PC := 3151;
    D.Enter(19,D.Frame^);
    Exit;
  B3151:
    D.Release(2);
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3157); goto B3157 end else begin D.Step(3156); goto B3156 end;
  B3156:
    D.ReturnFrame();
    Exit;
  B3157:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+112;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 3169;
    D.Invoke(D.Target(5),1);
    Exit;
  B3169:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3201); goto B3201 end else begin D.Step(3175); goto B3175 end;
  B3175:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Store(240);
    v2 := D.Pool()+113;
    D.ResultWord(180);
    D.ResultWord(v2);
    D.ResultWord(26);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 3198;
    D.Invoke(D.Target(10),13);
    Exit;
  B3198:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B3201:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(11)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+120;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3226;
    D.Invoke(D.Target(6),4);
    Exit;
  B3226:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+121;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3253;
    D.Invoke(D.Target(6),4);
    Exit;
  B3253:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3259;
    D.Invoke(D.Target(5),18);
    Exit;
  B3259:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Global(2);
    v3 := D.Global(3);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (3));
    v7 := SarLongInt(v6,2 and 31);
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 3279;
    D.Invoke(D.Target(14),3);
    Exit;
  B3279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3286;
    D.Invoke(D.Target(5),34);
    Exit;
  B3286:
    PC := 3288;
    D.Enter(20,D.Frame^);
    Exit;
  B3288:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3293;
    D.Invoke(D.Target(5),3);
    Exit;
  B3293:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Global(3)];
    if (1<0) or (1>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(1))];
    D.Words[D.Check(Int64(v5)+1)] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10 > 72);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(3319); goto B3319 end end else begin D.Step(3314); goto B3314 end;
  B3314:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 48);
    D.ResultWord(v3);
    begin D.Step(3319); goto B3319 end;
  B3319:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3325); goto B3325 end else begin D.Step(3321); goto B3321 end;
  B3321:
    D.Words[D.Global(13)] := 4;
    begin D.Step(3327); goto B3327 end;
  B3325:
    D.Words[D.Global(13)] := 6;
    begin D.Step(3327); goto B3327 end;
  B3327:
    PC := 3329;
    D.Enter(17,D.Frame^);
    Exit;
  B3329:
    D.Words[D.Check(D.Frame^+9)] := 2;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 255;
    begin D.Step(3338); goto B3338 end;
  B3338:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Global(3)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v8))];
    v11 := LongInt(Int64(v10) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(4);
    PC := 3362;
    D.Invoke(D.Target(14),3);
    Exit;
  B3362:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+10)] := 0;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(3414); goto B3414 end else begin D.Step(3384); goto B3384 end;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Check(v5);
    if (v6<0) or (v6>D.Words[D.Check(v7+1)]) then D.Trap('dynamic array range');
    v8 := D.Words[v7];
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Global(3)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v9)+(v10))];
    D.Words[D.Check(Int64(v8)+(v6))] := v12;
    v13 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+10)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(3384); goto B3384 end else begin D.Step(3414); goto B3414 end;
  B3414:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3338); goto B3338 end else begin D.Step(3423); goto B3423 end;
  B3423:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 255;
    begin D.Step(3428); goto B3428 end;
  B3428:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (514));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(3)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v5))];
    D.Words[D.Check(Int64(v2)+(v3))] := v7;
    v8 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(3428); goto B3428 end else begin D.Step(3455); goto B3455 end;
  B3455:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3456, B3467, B3492, B3505, B3530, B3568, B3598, B3607, B3612, B3639, B3651, B3657, B3671, B3673, B3675, B3682, B3684, B3689, B3691, B3696, B3698, B3710;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3456: goto B3456;
      3467: goto B3467;
      3492: goto B3492;
      3505: goto B3505;
      3530: goto B3530;
      3568: goto B3568;
      3598: goto B3598;
      3607: goto B3607;
      3612: goto B3612;
      3639: goto B3639;
      3651: goto B3651;
      3657: goto B3657;
      3671: goto B3671;
      3673: goto B3673;
      3675: goto B3675;
      3682: goto B3682;
      3684: goto B3684;
      3689: goto B3689;
      3691: goto B3691;
      3696: goto B3696;
      3698: goto B3698;
      3710: goto B3710;
    else D.Trap('invalid continuation') end;
  B3456:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 255;
    begin D.Step(3467); goto B3467 end;
  B3467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := LongInt(Int64(v4) + (v4));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v1) + (v7));
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(3467); goto B3467 end else begin D.Step(3492); goto B3492 end;
  B3492:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Global(2);
    v3 := D.Global(3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 3505;
    D.Invoke(D.Target(14),3);
    Exit;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    if (0<0) or (0>v4) then D.Trap('range');
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v3)+(0))] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Global(3)];
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v7)+(1))] := v10;
    D.Words[D.Check(D.Frame^+5)] := 2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 255;
    begin D.Step(3530); goto B3530 end;
  B3530:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v1)+(v2))] := v9;
    v10 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v10)],1);
    D.Words[D.Check(D.Frame^+6)] := 0;
    v11 := D.Words[D.Global(4)];
    v12 := LongInt(Int64(v11) + (2));
    v13 := D.Words[D.Check(D.Frame^+8)];
    if (v13<0) or (v13>255) then D.Trap('range');
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := Ord(v16 >= 0);
    if v17=0 then begin D.Step(3598); goto B3598 end else begin D.Step(3568); goto B3568 end;
  B3568:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Check(v8);
    if (v9<0) or (v9>D.Words[D.Check(v10+1)]) then D.Trap('dynamic array range');
    v11 := D.Words[v10];
    v12 := D.Words[D.Check(Int64(v11)+(v9))];
    D.Words[D.Check(Int64(v1)+(v2))] := v12;
    v13 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v13)],1);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+6)] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(3568); goto B3568 end else begin D.Step(3598); goto B3598 end;
  B3598:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3530); goto B3530 end else begin D.Step(3607); goto B3607 end;
  B3607:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 255;
    begin D.Step(3612); goto B3612 end;
  B3612:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v4) + (514));
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v1)+(v2))] := v7;
    v8 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(3612); goto B3612 end else begin D.Step(3639); goto B3639 end;
  B3639:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+122;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 3651;
    D.Invoke(D.Target(5),1);
    Exit;
  B3651:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3673); goto B3673 end else begin D.Step(3657); goto B3657 end;
  B3657:
    v1 := D.Check(D.Frame^+7);
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    v3 := D.Pool()+123;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 3671;
    D.Invoke(D.Target(5),2);
    Exit;
  B3671:
    D.Release(1);
    begin D.Step(3673); goto B3673 end;
  B3673:
    PC := 3675;
    D.Enter(20,D.Frame^);
    Exit;
  B3675:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3682;
    D.Invoke(D.Target(5),35);
    Exit;
  B3682:
    PC := 3684;
    D.Enter(20,D.Frame^);
    Exit;
  B3684:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3689;
    D.Invoke(D.Target(5),20);
    Exit;
  B3689:
    PC := 3691;
    D.Enter(20,D.Frame^);
    Exit;
  B3691:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3696;
    D.Invoke(D.Target(5),3);
    Exit;
  B3696:
    PC := 3698;
    D.Enter(20,D.Frame^);
    Exit;
  B3698:
    v1 := D.Pool()+124;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3710;
    D.Invoke(D.Target(2),5);
    Exit;
  B3710:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B3713, B3745;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3713: goto B3713;
      3745: goto B3745;
    else D.Trap('invalid continuation') end;
  B3713:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Global(12)];
    v3 := D.ExternalWord(D.Target(10),12);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.ExternalWord(D.Target(7),9);
    D.Store(v4);
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := LongInt(Int64(v13) + (15));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+8)];
    v17 := LongInt(Int64(v16) - (14));
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v14);
    D.ResultWord(v17);
    PC := 3745;
    D.Invoke(D.Target(7),38);
    Exit;
  B3745:
    D.Release(1);
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B3754, B3808;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3754: goto B3754;
      3808: goto B3808;
    else D.Trap('invalid continuation') end;
  B3754:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+3)] := 7;
    v5 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Reserve(4);
    v7 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.Words[D.Check(Int64(v6)+2)] := 20;
    D.Words[D.Check(Int64(v6)+3)] := 320;
    v9 := D.ExternalWord(D.Target(10),18);
    v10 := D.Pool()+128;
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(17);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    D.RestoreValues(v11);
    D.ResultWord(1);
    PC := 3808;
    D.Invoke(D.Target(7),47);
    Exit;
  B3808:
    D.Release(6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3811, B3847;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      3811: goto B3811;
      3847: goto B3847;
    else D.Trap('invalid continuation') end;
  B3811:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (2));
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := LongInt(Int64(v11) + (v11));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) + (1));
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v15);
    D.ResultWord(4);
    PC := 3847;
    D.Invoke(D.Target(14),3);
    Exit;
  B3847:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (2));
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(Int64(v12)+1)];
    D.Store(v14);
    v15 := D.Take();
    if (v7<v15) or (v7>v15) then D.Trap('range');
    v16 := LongInt(Int64(v7) + (1));
    D.ForwardWords(v6,v13,v16);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3884, B3898, B3903, B3927, B3931, B3934, B3936, B3946, B3949, B3963, B3977, B3992, B4006, B4032, B4057, B4083, B4108, B4113, B4118, B4123, B4125, B4127, B4132, B4135, B4142, B4147, B4149, B4151, B4154, B4161, B4164, B4171, B4176, B4178, B4185, B4188, B4195, B4198, B4201, B4204, B4214, B4243, B4280, B4288, B4295, B4297, B4326, B4335, B4339, B4341, B4346, B4352, B4359, B4361, B4368, B4373, B4375, B4377, B4384, B4386, B4393, B4395, B4402, B4404, B4411, B4419, B4434, B4438, B4443, B4446, B4453, B4455, B4462, B4467, B4469, B4471, B4473, B4511, B4518, B4520, B4521;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      3884: goto B3884;
      3898: goto B3898;
      3903: goto B3903;
      3927: goto B3927;
      3931: goto B3931;
      3934: goto B3934;
      3936: goto B3936;
      3946: goto B3946;
      3949: goto B3949;
      3963: goto B3963;
      3977: goto B3977;
      3992: goto B3992;
      4006: goto B4006;
      4032: goto B4032;
      4057: goto B4057;
      4083: goto B4083;
      4108: goto B4108;
      4113: goto B4113;
      4118: goto B4118;
      4123: goto B4123;
      4125: goto B4125;
      4127: goto B4127;
      4132: goto B4132;
      4135: goto B4135;
      4142: goto B4142;
      4147: goto B4147;
      4149: goto B4149;
      4151: goto B4151;
      4154: goto B4154;
      4161: goto B4161;
      4164: goto B4164;
      4171: goto B4171;
      4176: goto B4176;
      4178: goto B4178;
      4185: goto B4185;
      4188: goto B4188;
      4195: goto B4195;
      4198: goto B4198;
      4201: goto B4201;
      4204: goto B4204;
      4214: goto B4214;
      4243: goto B4243;
      4280: goto B4280;
      4288: goto B4288;
      4295: goto B4295;
      4297: goto B4297;
      4326: goto B4326;
      4335: goto B4335;
      4339: goto B4339;
      4341: goto B4341;
      4346: goto B4346;
      4352: goto B4352;
      4359: goto B4359;
      4361: goto B4361;
      4368: goto B4368;
      4373: goto B4373;
      4375: goto B4375;
      4377: goto B4377;
      4384: goto B4384;
      4386: goto B4386;
      4393: goto B4393;
      4395: goto B4395;
      4402: goto B4402;
      4404: goto B4404;
      4411: goto B4411;
      4419: goto B4419;
      4434: goto B4434;
      4438: goto B4438;
      4443: goto B4443;
      4446: goto B4446;
      4453: goto B4453;
      4455: goto B4455;
      4462: goto B4462;
      4467: goto B4467;
      4469: goto B4469;
      4471: goto B4471;
      4473: goto B4473;
      4511: goto B4511;
      4518: goto B4518;
      4520: goto B4520;
      4521: goto B4521;
    else D.Trap('invalid continuation') end;
  B3884:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+163;
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+10)] := v4;
    PC := 3898;
    D.Enter(2,D.Frame^);
    Exit;
  B3898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(3903); goto B3903 end;
  B3903:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := v2 and (15);
    v4 := LongInt(Int64(v3) * (17));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := SarLongInt(v8,4 and 31);
    v10 := LongInt(Int64(v9) + (1));
    v11 := LongInt(Int64(17) * (v10));
    v12 := LongInt(Int64(v7) - (v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    PC := 3927;
    D.Enter(24,D.Frame^);
    Exit;
  B3927:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 3931;
    D.Enter(25,D.Frame^);
    Exit;
  B3931:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 3934;
    D.Enter(4,D.Frame^);
    Exit;
  B3934:
    PC := 3936;
    D.Enter(24,D.Frame^);
    Exit;
  B3936:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=134));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4520); goto B4520 end else begin D.Step(3946); goto B3946 end;
  B3946:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3949:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (256));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(4521); goto B4521 end;
  B3963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := LongInt(Int64(v2) + (256));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(4521); goto B4521 end;
  B3977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (16));
    v3 := LongInt(Int64(v2) + (256));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(4521); goto B4521 end;
  B3992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    v3 := LongInt(Int64(v2) + (256));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(4521); goto B4521 end;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := LongInt(Int64(v2) + (256));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := LongInt(Int64(v4) - (16));
    v6 := LongInt(Int64(v5) + (256));
    v7 := v6 and (255);
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(4521); goto B4521 end;
  B4032:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    v3 := LongInt(Int64(v2) + (256));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := LongInt(Int64(v4) - (1));
    v6 := LongInt(Int64(v5) + (256));
    v7 := v6 and (255);
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(4521); goto B4521 end;
  B4057:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (256));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := LongInt(Int64(v4) - (16));
    v6 := LongInt(Int64(v5) + (256));
    v7 := v6 and (255);
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(4521); goto B4521 end;
  B4083:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) + (256));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Check(Int64(v4)+16);
    v6 := LongInt(Int64(v5) + (256));
    v7 := v6 and (255);
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(4521); goto B4521 end;
  B4108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B4113:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4118;
    D.Invoke(D.Target(10),8);
    Exit;
  B4118:
    v1 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 4123;
    D.Enter(5,D.Frame^);
    Exit;
  B4123:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4127); goto B4127 end else begin D.Step(4125); goto B4125 end;
  B4125:
    PC := 4127;
    D.Enter(22,D.Frame^);
    Exit;
  B4127:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 4132;
    D.Invoke(D.Target(10),8);
    Exit;
  B4132:
    begin D.Step(4521); goto B4521 end;
  B4135:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4142;
    D.Invoke(D.Target(10),8);
    Exit;
  B4142:
    v1 := D.Pool()+135;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4147;
    D.Enter(5,D.Frame^);
    Exit;
  B4147:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4154); goto B4154 end else begin D.Step(4149); goto B4149 end;
  B4149:
    PC := 4151;
    D.Enter(22,D.Frame^);
    Exit;
  B4151:
    D.Finished^ := True;
    Exit;
  B4154:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4161;
    D.Invoke(D.Target(10),8);
    Exit;
  B4161:
    begin D.Step(4521); goto B4521 end;
  B4164:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4171;
    D.Invoke(D.Target(10),8);
    Exit;
  B4171:
    v1 := D.Pool()+137;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 4176;
    D.Enter(5,D.Frame^);
    Exit;
  B4176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4188); goto B4188 end else begin D.Step(4178); goto B4178 end;
  B4178:
    D.ResultWord(500);
    D.ResultWord(2);
    PC := 4185;
    D.Invoke(D.Target(12),7);
    Exit;
  B4185:
    D.Finished^ := True;
    Exit;
  B4188:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4195;
    D.Invoke(D.Target(10),8);
    Exit;
  B4195:
    begin D.Step(4521); goto B4521 end;
  B4198:
    PC := 4201;
    D.Invoke(D.Target(10),64);
    Exit;
  B4201:
    begin D.Step(4521); goto B4521 end;
  B4204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(16)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Check(Int64(v2)+20);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 4214;
    D.Invoke(D.Target(10),8);
    Exit;
  B4214:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 23;
    v4 := D.Pool()+139;
    D.ResultWord(v4);
    D.ResultWord(19);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 4243;
    D.Invoke(D.Target(6),4);
    Exit;
  B4243:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := D.Check(Int64(v5)+24);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(Int64(v7)+21)];
    v9 := LongInt(Int64(v8) + (3));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(23);
    D.ResultWord(0);
    D.ResultWord(17);
    PC := 4280;
    D.Invoke(D.Target(7),49);
    Exit;
  B4280:
    D.Release(4);
    D.ResultWord(100);
    D.ResultWord(2);
    PC := 4288;
    D.Invoke(D.Target(12),7);
    Exit;
  B4288:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(Int64(v1)+20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4295;
    D.Invoke(D.Target(10),8);
    Exit;
  B4295:
    begin D.Step(4521); goto B4521 end;
  B4297:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 23;
    v4 := D.Pool()+144;
    D.ResultWord(v4);
    D.ResultWord(25);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 4326;
    D.Invoke(D.Target(6),4);
    Exit;
  B4326:
    D.Release(4);
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(Int64(v1)+24);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4335;
    D.Invoke(D.Target(10),8);
    Exit;
  B4335:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 4339;
    D.Enter(5,D.Frame^);
    Exit;
  B4339:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4346); goto B4346 end else begin D.Step(4341); goto B4341 end;
  B4341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4346;
    D.Enter(26,D.Frame^);
    Exit;
  B4346:
    D.ResultWord(100);
    D.ResultWord(2);
    PC := 4352;
    D.Invoke(D.Target(12),7);
    Exit;
  B4352:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(Int64(v1)+24);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4359;
    D.Invoke(D.Target(10),8);
    Exit;
  B4359:
    begin D.Step(4521); goto B4521 end;
  B4361:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(Int64(v1)+32);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4368;
    D.Invoke(D.Target(10),8);
    Exit;
  B4368:
    v1 := D.Pool()+151;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 4373;
    D.Enter(5,D.Frame^);
    Exit;
  B4373:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4377); goto B4377 end else begin D.Step(4375); goto B4375 end;
  B4375:
    PC := 4377;
    D.Enter(18,D.Frame^);
    Exit;
  B4377:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(Int64(v1)+32);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4384;
    D.Invoke(D.Target(10),8);
    Exit;
  B4384:
    begin D.Step(4521); goto B4521 end;
  B4386:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4393;
    D.Invoke(D.Target(10),8);
    Exit;
  B4393:
    PC := 4395;
    D.Enter(21,D.Frame^);
    Exit;
  B4395:
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4402;
    D.Invoke(D.Target(10),8);
    Exit;
  B4402:
    begin D.Step(4521); goto B4521 end;
  B4404:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4411;
    D.Invoke(D.Target(10),8);
    Exit;
  B4411:
    v1 := D.Words[D.Global(11)];
    v2 := D.Pool()+155;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(4438); goto B4438 end else begin D.Step(4419); goto B4419 end;
  B4419:
    D.Store(240);
    v1 := D.Pool()+156;
    v2 := -(1);
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4434;
    D.Invoke(D.Target(10),13);
    Exit;
  B4434:
    D.Release(1);
    begin D.Step(4446); goto B4446 end;
  B4438:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 4443;
    D.Enter(16,D.Frame^);
    Exit;
  B4443:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    PC := 4446;
    D.Enter(17,D.Frame^);
    Exit;
  B4446:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4453;
    D.Invoke(D.Target(10),8);
    Exit;
  B4453:
    begin D.Step(4521); goto B4521 end;
  B4455:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(Int64(v1)+28);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4462;
    D.Invoke(D.Target(10),8);
    Exit;
  B4462:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 255;
    begin D.Step(4467); goto B4467 end;
  B4467:
    PC := 4469;
    D.Enter(24,D.Frame^);
    Exit;
  B4469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4471;
    D.Enter(12,D.Frame^);
    Exit;
  B4471:
    PC := 4473;
    D.Enter(24,D.Frame^);
    Exit;
  B4473:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (255);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := v5 and (15);
    v7 := LongInt(Int64(v6) * (17));
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Global(7)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := SarLongInt(v11,4 and 31);
    v13 := LongInt(Int64(v12) + (1));
    v14 := LongInt(Int64(17) * (v13));
    v15 := LongInt(Int64(v10) - (v14));
    D.Words[D.Check(D.Frame^+8)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(D.Frame^+6)] := v17;
    v18 := D.Words[D.Check(D.Frame^+14)];
    v19 := Ord(v17 > v18);
    if v19=0 then begin D.Step(4467); goto B4467 end else begin D.Step(4511); goto B4511 end;
  B4511:
    v1 := D.Words[D.Global(15)];
    v2 := D.Check(Int64(v1)+28);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4518;
    D.Invoke(D.Target(10),8);
    Exit;
  B4518:
    begin D.Step(4521); goto B4521 end;
  B4520:
    v1 := D.Argument();
    begin D.Step(4521); goto B4521 end;
  B4521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(3903); goto B3903 end;
  end;
  procedure Routine28;
  label B4527, B4560;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      4527: goto B4527;
      4560: goto B4560;
    else D.Trap('invalid continuation') end;
  B4527:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.ExternalWord(D.Target(7),9);
    D.Store(v2);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Global(13)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Global(13)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Global(13)];
    v17 := LongInt(Int64(v15) * (v16));
    v18 := LongInt(Int64(v13) + (v17));
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+8)];
    v21 := D.Words[D.Global(4)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := D.Words[D.Global(13)];
    v24 := LongInt(Int64(v22) * (v23));
    v25 := LongInt(Int64(v20) + (v24));
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v18);
    D.ResultWord(v25);
    PC := 4560;
    D.Invoke(D.Target(7),38);
    Exit;
  B4560:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B4563, B4606, B4635, B4667, B4701;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      4563: goto B4563;
      4606: goto B4606;
      4635: goto B4635;
      4667: goto B4667;
      4701: goto B4701;
    else D.Trap('invalid continuation') end;
  B4563:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    v7 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 5;
    v10 := D.Pool()+298;
    D.ResultWord(v10);
    D.ResultWord(12);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    D.RestoreValues(v11);
    D.ResultWord(1);
    PC := 4606;
    D.Invoke(D.Target(6),4);
    Exit;
  B4606:
    D.Release(4);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 5;
    v4 := D.Pool()+302;
    D.ResultWord(v4);
    D.ResultWord(12);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 4635;
    D.Invoke(D.Target(6),4);
    Exit;
  B4635:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v7) - (24));
    D.Words[D.Check(Int64(v1)+3)] := v8;
    v9 := D.ExternalWord(D.Target(10),18);
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(5);
    D.ResultWord(0);
    D.ResultWord(5);
    PC := 4667;
    D.Invoke(D.Target(7),49);
    Exit;
  B4667:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Check(Int64(v5)+35);
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := LongInt(Int64(v8) - (24));
    D.Words[D.Check(Int64(v1)+3)] := v9;
    v10 := D.ExternalWord(D.Target(10),18);
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(5);
    D.ResultWord(0);
    D.ResultWord(5);
    PC := 4701;
    D.Invoke(D.Target(7),49);
    Exit;
  B4701:
    D.Release(4);
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := 7;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+0)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B4710, B4733, B4763, B4798, B4832, B4869, B4874, B4879, B4915, B4986, B5018, B5050, B5090, B5162, B5186, B5200, B5233, B5244, B5256, B5289, B5300;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44: LongInt;
  begin
    case PC of
      4710: goto B4710;
      4733: goto B4733;
      4763: goto B4763;
      4798: goto B4798;
      4832: goto B4832;
      4869: goto B4869;
      4874: goto B4874;
      4879: goto B4879;
      4915: goto B4915;
      4986: goto B4986;
      5018: goto B5018;
      5050: goto B5050;
      5090: goto B5090;
      5162: goto B5162;
      5186: goto B5186;
      5200: goto B5200;
      5233: goto B5233;
      5244: goto B5244;
      5256: goto B5256;
      5289: goto B5289;
      5300: goto B5300;
    else D.Trap('invalid continuation') end;
  B4710:
    D.Reserve(8);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 < 12);
    if v8=0 then begin D.Step(4798); goto B4798 end else begin D.Step(4733); goto B4733 end;
  B4733:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(13)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (16));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Global(13)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) - (39));
    v13 := D.Words[D.Global(4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.Words[D.Global(13)];
    v17 := LongInt(Int64(v15) * (v16));
    v18 := D.Check(Int64(v17)+73);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v12);
    D.ResultWord(120);
    D.ResultWord(v18);
    PC := 4763;
    D.Invoke(D.Target(10),15);
    Exit;
  B4763:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(13)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (14));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Global(13)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) - (34));
    D.Words[D.Check(Int64(v7)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v13)+2)] := 106;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Global(4)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.Words[D.Global(13)];
    v19 := LongInt(Int64(v17) * (v18));
    v20 := D.Check(Int64(v19)+61);
    D.Words[D.Check(Int64(v14)+3)] := v20;
    begin D.Step(4869); goto B4869 end;
  B4798:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (10));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Global(13)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (16));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Global(13)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) - (39));
    v13 := D.Words[D.Global(4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Global(13)];
    v16 := LongInt(Int64(v14) * (v15));
    v17 := D.Check(Int64(v16)+38);
    v18 := D.Words[D.Global(4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := LongInt(Int64(v19) + (1));
    v21 := D.Words[D.Global(13)];
    v22 := LongInt(Int64(v20) * (v21));
    v23 := D.Check(Int64(v22)+73);
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v12);
    D.ResultWord(v17);
    D.ResultWord(v23);
    PC := 4832;
    D.Invoke(D.Target(10),15);
    Exit;
  B4832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(13)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (14));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Global(13)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) - (34));
    D.Words[D.Check(Int64(v7)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Global(13)];
    v17 := LongInt(Int64(v15) * (v16));
    v18 := D.Check(Int64(v17)+36);
    D.Words[D.Check(Int64(v13)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Global(4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := LongInt(Int64(v21) + (1));
    v23 := D.Words[D.Global(13)];
    v24 := LongInt(Int64(v22) * (v23));
    v25 := D.Check(Int64(v24)+61);
    D.Words[D.Check(Int64(v19)+3)] := v25;
    begin D.Step(4869); goto B4869 end;
  B4869:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 4874;
    D.Invoke(D.Target(10),18);
    Exit;
  B4874:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.ResultWord(v2);
    PC := 4879;
    D.Invoke(D.Target(10),17);
    Exit;
  B4879:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (4));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) + (4));
    D.Words[D.Check(Int64(v6)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v12) - (8));
    D.Words[D.Check(Int64(v10)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v16) - (8));
    D.Words[D.Check(Int64(v14)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 4915;
    D.Invoke(D.Target(10),6);
    Exit;
  B4915:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Global(13)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) - (2));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Global(13)];
    v11 := LongInt(Int64(v9) - (v10));
    v12 := LongInt(Int64(v11) - (2));
    D.Words[D.Check(Int64(v7)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := LongInt(Int64(v15) + (1));
    v17 := D.Words[D.Global(13)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := LongInt(Int64(v18) + (5));
    D.Words[D.Check(Int64(v13)+2)] := v19;
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Words[D.Global(4)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := LongInt(Int64(v22) + (1));
    v24 := D.Words[D.Global(13)];
    v25 := LongInt(Int64(v23) * (v24));
    v26 := LongInt(Int64(v25) + (4));
    D.Words[D.Check(Int64(v20)+3)] := v26;
    v27 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v27;
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    v30 := LongInt(Int64(v29) - (4));
    D.Words[D.Check(Int64(v27)+0)] := v30;
    v31 := D.Words[D.Check(D.Frame^+11)];
    v32 := D.Words[D.Check(D.Frame^+5)];
    v33 := D.Words[D.Check(Int64(v32)+1)];
    v34 := LongInt(Int64(v33) - (4));
    D.Words[D.Check(Int64(v31)+1)] := v34;
    v35 := D.Words[D.Check(D.Frame^+11)];
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(Int64(v36)+2)];
    v38 := LongInt(Int64(v37) + (8));
    D.Words[D.Check(Int64(v35)+2)] := v38;
    v39 := D.Words[D.Check(D.Frame^+11)];
    v40 := D.Words[D.Check(D.Frame^+5)];
    v41 := D.Words[D.Check(Int64(v40)+3)];
    v42 := LongInt(Int64(v41) + (8));
    D.Words[D.Check(Int64(v39)+3)] := v42;
    v43 := D.Words[D.Check(D.Frame^+4)];
    v44 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v43);
    D.ResultWord(v44);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 4986;
    D.Invoke(D.Target(10),6);
    Exit;
  B4986:
    v1 := D.Words[D.Global(12)];
    v2 := D.ExternalWord(D.Target(10),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.ExternalWord(D.Target(7),9);
    D.Store(v4);
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := LongInt(Int64(v17) + (v19));
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v15);
    D.ResultWord(v20);
    PC := 5018;
    D.Invoke(D.Target(7),38);
    Exit;
  B5018:
    D.Release(1);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 13;
    v4 := D.Pool()+306;
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v5)+1)] := v9;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 5050;
    D.Invoke(D.Target(6),4);
    Exit;
  B5050:
    D.Release(4);
    v1 := D.Reserve(4);
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := LongInt(Int64(v5) - (5));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Global(13)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v8) + (v13));
    v15 := LongInt(Int64(v14) + (2));
    D.Words[D.Check(Int64(v1)+3)] := v15;
    v16 := D.ExternalWord(D.Target(10),18);
    v17 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(13);
    D.ResultWord(0);
    D.ResultWord(13);
    PC := 5090;
    D.Invoke(D.Target(7),49);
    Exit;
  B5090:
    D.Release(4);
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(12)];
    D.ForwardWords(v2,v3,10);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(12)];
    D.ForwardWords(v4,v5,10);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (4));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    D.Words[D.Check(Int64(v10)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Global(13)];
    v17 := LongInt(Int64(v15) * (v16));
    D.Words[D.Check(Int64(v13)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Global(4)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := D.Words[D.Global(13)];
    v22 := LongInt(Int64(v20) * (v21));
    D.Words[D.Check(Int64(v18)+3)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    v24 := LongInt(Int64(v23) + (4));
    D.Words[D.Check(D.Frame^+11)] := v24;
    v25 := D.Words[D.Check(D.Frame^)];
    v26 := D.Words[D.Check(Int64(v25)+7)];
    D.Words[D.Check(Int64(v24)+0)] := v26;
    v27 := D.Words[D.Check(D.Frame^+11)];
    v28 := D.Words[D.Check(D.Frame^)];
    v29 := D.Words[D.Check(Int64(v28)+8)];
    v30 := D.Words[D.Global(13)];
    v31 := LongInt(Int64(v29) + (v30));
    D.Words[D.Check(Int64(v27)+1)] := v31;
    v32 := D.Words[D.Check(D.Frame^+11)];
    v33 := D.Words[D.Global(4)];
    v34 := D.Words[D.Check(Int64(v33)+0)];
    v35 := D.Words[D.Global(13)];
    v36 := LongInt(Int64(v34) * (v35));
    D.Words[D.Check(Int64(v32)+2)] := v36;
    v37 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v37)+3)] := 1;
    v38 := D.ExternalWord(D.Target(7),9);
    v39 := D.Words[D.Global(12)];
    v40 := D.Words[D.Check(D.Frame^+6)];
    v41 := LongInt(Int64(v40) + (4));
    v42 := D.Words[D.Global(13)];
    D.ResultWord(v38);
    D.ResultWord(v39);
    D.ResultWord(v41);
    D.ResultWord(v42);
    D.ResultWord(v42);
    PC := 5162;
    D.Invoke(D.Target(7),32);
    Exit;
  B5162:
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v14) + (v16));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v12);
    D.ResultWord(v17);
    PC := 5186;
    D.Invoke(D.Target(7),39);
    Exit;
  B5186:
    D.Release(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5244); goto B5244 end else begin D.Step(5200); goto B5200 end;
  B5200:
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(13)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) + (v7));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := LongInt(Int64(v10) - (5));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Global(13)];
    v16 := LongInt(Int64(v14) * (v15));
    v17 := LongInt(Int64(v13) + (v16));
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+8)];
    v20 := D.Words[D.Global(4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    v22 := D.Words[D.Global(13)];
    v23 := LongInt(Int64(v21) * (v22));
    v24 := LongInt(Int64(v19) + (v23));
    v25 := LongInt(Int64(v24) - (1));
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(v25);
    PC := 5233;
    D.Invoke(D.Target(7),34);
    Exit;
  B5233:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5200); goto B5200 end else begin D.Step(5244); goto B5244 end;
  B5244:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5300); goto B5300 end else begin D.Step(5256); goto B5256 end;
  B5256:
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Global(13)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Global(13)];
    v17 := LongInt(Int64(v15) * (v16));
    v18 := LongInt(Int64(v13) + (v17));
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := D.Words[D.Check(Int64(v20)+8)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := D.Words[D.Global(13)];
    v24 := LongInt(Int64(v22) * (v23));
    v25 := LongInt(Int64(v21) + (v24));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v11);
    D.ResultWord(v19);
    D.ResultWord(v25);
    PC := 5289;
    D.Invoke(D.Target(7),34);
    Exit;
  B5289:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (5));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5256); goto B5256 end else begin D.Step(5300); goto B5300 end;
  B5300:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B5301, B5308, B5313, B5318, B5321, B5323, B5328, B5331, B5332, B5337, B5342, B5348, B5351, B5353, B5358, B5362, B5363, B5391, B5399, B5404;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      5301: goto B5301;
      5308: goto B5308;
      5313: goto B5313;
      5318: goto B5318;
      5321: goto B5321;
      5323: goto B5323;
      5328: goto B5328;
      5331: goto B5331;
      5332: goto B5332;
      5337: goto B5337;
      5342: goto B5342;
      5348: goto B5348;
      5351: goto B5351;
      5353: goto B5353;
      5358: goto B5358;
      5362: goto B5362;
      5363: goto B5363;
      5391: goto B5391;
      5399: goto B5399;
      5404: goto B5404;
    else D.Trap('invalid continuation') end;
  B5301:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5332); goto B5332 end else begin D.Step(5308); goto B5308 end;
  B5308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5331); goto B5331 end end else begin D.Step(5313); goto B5313 end;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5321); goto B5321 end end else begin D.Step(5318); goto B5318 end;
  B5318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(5321); goto B5321 end;
  B5321:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5331); goto B5331 end end else begin D.Step(5323); goto B5323 end;
  B5323:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5331); goto B5331 end end else begin D.Step(5328); goto B5328 end;
  B5328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(5331); goto B5331 end;
  B5331:
    D.ReturnFrame();
    Exit;
  B5332:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5363); goto B5363 end else begin D.Step(5337); goto B5337 end;
  B5337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5362); goto B5362 end end else begin D.Step(5342); goto B5342 end;
  B5342:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5351); goto B5351 end end else begin D.Step(5348); goto B5348 end;
  B5348:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(5351); goto B5351 end;
  B5351:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5362); goto B5362 end end else begin D.Step(5353); goto B5353 end;
  B5353:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(5362); goto B5362 end end else begin D.Step(5358); goto B5358 end;
  B5358:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(5362); goto B5362 end;
  B5362:
    D.ReturnFrame();
    Exit;
  B5363:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^-1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) - (v11));
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(Int64(v13) * (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^-1)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := Ord(v15 = v18);
    if v19=0 then begin D.ResultWord(0); begin D.Step(5404); goto B5404 end end else begin D.Step(5391); goto B5391 end;
  B5391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Abs(v3);
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(5404); goto B5404 end end else begin D.Step(5399); goto B5399 end;
  B5399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Abs(v1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Abs(v3);
    v5 := Ord(v2 <= v4);
    D.ResultWord(v5);
    begin D.Step(5404); goto B5404 end;
  B5404:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B5405, B5412, B5417, B5431, B5435, B5442, B5452, B5454, B5456, B5472, B5484;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      5405: goto B5405;
      5412: goto B5412;
      5417: goto B5417;
      5431: goto B5431;
      5435: goto B5435;
      5442: goto B5442;
      5452: goto B5452;
      5454: goto B5454;
      5456: goto B5456;
      5472: goto B5472;
      5484: goto B5484;
    else D.Trap('invalid continuation') end;
  B5405:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5456); goto B5456 end else begin D.Step(5412); goto B5412 end;
  B5412:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(5456); goto B5456 end else begin D.Step(5417); goto B5417 end;
  B5417:
    v1 := D.Words[D.Check(D.Frame^-3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5431;
    D.Enter(31,v8);
    Exit;
  B5431:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5454); goto B5454 end else begin D.Step(5435); goto B5435 end;
  B5435:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := LongInt(Int64(v2) + (5));
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 5442;
    D.Enter(11,D.Frame^);
    Exit;
  B5442:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(v5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5452;
    D.Enter(32,v6);
    Exit;
  B5452:
    begin D.Step(5484); goto B5484 end;
  B5454:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B5456:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(v1)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(v6)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    if (v5<0) or (v5>v8) then D.Trap('range');
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 5472;
    D.Enter(8,D.Frame^);
    Exit;
  B5472:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^-3)];
    v6 := D.Words[D.Check(D.Frame^-2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 5484;
    D.Enter(32,v10);
    Exit;
  B5484:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B5486, B5491, B5498, B5514, B5524, B5538, B5552, B5566, B5574, B5578, B5588, B5592, B5604, B5608, B5612, B5617, B5618, B5622, B5634, B5637, B5641, B5653, B5656, B5668, B5683, B5685, B5686, B5690, B5694, B5699, B5709, B5713, B5725, B5729, B5733, B5736, B5740, B5747, B5748, B5752, B5759, B5760, B5767, B5774, B5775, B5779, B5783, B5800, B5804, B5805, B5809, B5813, B5830, B5834, B5835, B5839, B5843, B5860, B5864, B5865, B5869, B5873, B5890, B5894, B5895, B5901, B5914, B5916;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      5486: goto B5486;
      5491: goto B5491;
      5498: goto B5498;
      5514: goto B5514;
      5524: goto B5524;
      5538: goto B5538;
      5552: goto B5552;
      5566: goto B5566;
      5574: goto B5574;
      5578: goto B5578;
      5588: goto B5588;
      5592: goto B5592;
      5604: goto B5604;
      5608: goto B5608;
      5612: goto B5612;
      5617: goto B5617;
      5618: goto B5618;
      5622: goto B5622;
      5634: goto B5634;
      5637: goto B5637;
      5641: goto B5641;
      5653: goto B5653;
      5656: goto B5656;
      5668: goto B5668;
      5683: goto B5683;
      5685: goto B5685;
      5686: goto B5686;
      5690: goto B5690;
      5694: goto B5694;
      5699: goto B5699;
      5709: goto B5709;
      5713: goto B5713;
      5725: goto B5725;
      5729: goto B5729;
      5733: goto B5733;
      5736: goto B5736;
      5740: goto B5740;
      5747: goto B5747;
      5748: goto B5748;
      5752: goto B5752;
      5759: goto B5759;
      5760: goto B5760;
      5767: goto B5767;
      5774: goto B5774;
      5775: goto B5775;
      5779: goto B5779;
      5783: goto B5783;
      5800: goto B5800;
      5804: goto B5804;
      5805: goto B5805;
      5809: goto B5809;
      5813: goto B5813;
      5830: goto B5830;
      5834: goto B5834;
      5835: goto B5835;
      5839: goto B5839;
      5843: goto B5843;
      5860: goto B5860;
      5864: goto B5864;
      5865: goto B5865;
      5869: goto B5869;
      5873: goto B5873;
      5890: goto B5890;
      5894: goto B5894;
      5895: goto B5895;
      5901: goto B5901;
      5914: goto B5914;
      5916: goto B5916;
    else D.Trap('invalid continuation') end;
  B5486:
    D.SaveValues();
    D.Reserve(11);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(5491); goto B5491 end;
  B5491:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(5901); goto B5901 end else begin D.Step(5498); goto B5498 end;
  B5498:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := D.Check(D.Frame^+9);
    v8 := D.Check(D.Frame^+10);
    v9 := D.Check(D.Frame^+11);
    v10 := D.Check(D.Frame^+12);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 5514;
    D.Enter(9,D.Frame^);
    Exit;
  B5514:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5524;
    D.Enter(31,v7);
    Exit;
  B5524:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5538;
    D.Enter(31,v8);
    Exit;
  B5538:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5552;
    D.Enter(31,v8);
    Exit;
  B5552:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 5566;
    D.Enter(31,v8);
    Exit;
  B5566:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    if v2=0 then begin D.Step(5686); goto B5686 end else begin D.Step(5574); goto B5574 end;
  B5574:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(5686); goto B5686 end else begin D.Step(5578); goto B5578 end;
  B5578:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5588;
    D.Enter(31,v7);
    Exit;
  B5588:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5604); goto B5604 end else begin D.Step(5592); goto B5592 end;
  B5592:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(5604); goto B5604 end;
  B5604:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(5618); goto B5618 end else begin D.Step(5608); goto B5608 end;
  B5608:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(5618); goto B5618 end else begin D.Step(5612); goto B5612 end;
  B5612:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5617;
    D.Enter(11,D.Frame^);
    Exit;
  B5617:
    D.ReturnFrame();
    Exit;
  B5618:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(5637); goto B5637 end else begin D.Step(5622); goto B5622 end;
  B5622:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5634;
    D.Enter(8,D.Frame^);
    Exit;
  B5634:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    D.ReturnFrame();
    Exit;
  B5637:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(5656); goto B5656 end else begin D.Step(5641); goto B5641 end;
  B5641:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5653;
    D.Enter(8,D.Frame^);
    Exit;
  B5653:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    D.ReturnFrame();
    Exit;
  B5656:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5668;
    D.Enter(8,D.Frame^);
    Exit;
  B5668:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (5));
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 5683;
    D.Enter(8,D.Frame^);
    Exit;
  B5683:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5685;
    D.Enter(10,D.Frame^);
    Exit;
  B5685:
    D.ReturnFrame();
    Exit;
  B5686:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(5775); goto B5775 end else begin D.Step(5690); goto B5690 end;
  B5690:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(5775); goto B5775 end else begin D.Step(5694); goto B5694 end;
  B5694:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5699;
    D.Enter(11,D.Frame^);
    Exit;
  B5699:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 5709;
    D.Enter(31,v7);
    Exit;
  B5709:
    D.Release(1);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5725); goto B5725 end else begin D.Step(5713); goto B5713 end;
  B5713:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    begin D.Step(5725); goto B5725 end;
  B5725:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(5736); goto B5736 end else begin D.Step(5729); goto B5729 end;
  B5729:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(5736); goto B5736 end else begin D.Step(5733); goto B5733 end;
  B5733:
    D.Trap('TRAP 72');
    Exit;
  B5736:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(5748); goto B5748 end else begin D.Step(5740); goto B5740 end;
  B5740:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5747;
    D.Enter(32,v5);
    Exit;
  B5747:
    D.ReturnFrame();
    Exit;
  B5748:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(5760); goto B5760 end else begin D.Step(5752); goto B5752 end;
  B5752:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5759;
    D.Enter(32,v5);
    Exit;
  B5759:
    D.ReturnFrame();
    Exit;
  B5760:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5767;
    D.Enter(32,v5);
    Exit;
  B5767:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5774;
    D.Enter(32,v5);
    Exit;
  B5774:
    D.ReturnFrame();
    Exit;
  B5775:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(5805); goto B5805 end else begin D.Step(5779); goto B5779 end;
  B5779:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(5805); goto B5805 end else begin D.Step(5783); goto B5783 end;
  B5783:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5800;
    D.Enter(33,D.Frame^);
    Exit;
  B5800:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5805); goto B5805 end else begin D.Step(5804); goto B5804 end;
  B5804:
    D.ReturnFrame();
    Exit;
  B5805:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(5835); goto B5835 end else begin D.Step(5809); goto B5809 end;
  B5809:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(5835); goto B5835 end else begin D.Step(5813); goto B5813 end;
  B5813:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5830;
    D.Enter(33,D.Frame^);
    Exit;
  B5830:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5835); goto B5835 end else begin D.Step(5834); goto B5834 end;
  B5834:
    D.ReturnFrame();
    Exit;
  B5835:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.Step(5865); goto B5865 end else begin D.Step(5839); goto B5839 end;
  B5839:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(5865); goto B5865 end else begin D.Step(5843); goto B5843 end;
  B5843:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5860;
    D.Enter(33,D.Frame^);
    Exit;
  B5860:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5865); goto B5865 end else begin D.Step(5864); goto B5864 end;
  B5864:
    D.ReturnFrame();
    Exit;
  B5865:
    v1 := D.Words[D.Check(D.Frame^+17)];
    if v1=0 then begin D.Step(5895); goto B5895 end else begin D.Step(5869); goto B5869 end;
  B5869:
    v1 := D.Words[D.Check(D.Frame^+18)];
    if v1=0 then begin D.Step(5895); goto B5895 end else begin D.Step(5873); goto B5873 end;
  B5873:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5890;
    D.Enter(33,D.Frame^);
    Exit;
  B5890:
    D.Release(3);
    v1 := D.Argument();
    if v1=0 then begin D.Step(5895); goto B5895 end else begin D.Step(5894); goto B5894 end;
  B5894:
    D.ReturnFrame();
    Exit;
  B5895:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5491); goto B5491 end;
  B5901:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 5914;
    D.Enter(8,D.Frame^);
    Exit;
  B5914:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 5916;
    D.Enter(10,D.Frame^);
    Exit;
  B5916:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B5917, B5953;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      5917: goto B5917;
      5953: goto B5953;
    else D.Trap('invalid continuation') end;
  B5917:
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := D.Words[D.Global(13)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+14)];
    v14 := D.Words[D.Global(13)];
    v15 := LongInt(Int64(v13) * (v14));
    v16 := LongInt(Int64(v11) + (v15));
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+11)];
    v21 := D.Words[D.Global(13)];
    v22 := LongInt(Int64(v20) * (v21));
    v23 := LongInt(Int64(v18) + (v22));
    v24 := D.Words[D.Check(D.Frame^)];
    v25 := D.Words[D.Check(Int64(v24)+8)];
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+12)];
    v28 := D.Words[D.Global(13)];
    v29 := LongInt(Int64(v27) * (v28));
    v30 := LongInt(Int64(v25) + (v29));
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(v16);
    D.ResultWord(v23);
    D.ResultWord(v30);
    PC := 5953;
    D.Invoke(D.Target(7),34);
    Exit;
  B5953:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B5956, B5974, B5994, B5997, B6006;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      5956: goto B5956;
      5974: goto B5974;
      5994: goto B5994;
      5997: goto B5997;
      6006: goto B6006;
    else D.Trap('invalid continuation') end;
  B5956:
    D.Reserve(2);
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+2)] := 7;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(6006); goto B6006 end else begin D.Step(5974); goto B5974 end;
  B5974:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (13));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := LongInt(Int64(v9) + (14));
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := LongInt(Int64(v11) + (11));
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) + (12));
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 5994;
    D.Enter(9,D.Frame^);
    Exit;
  B5994:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 5997;
    D.Enter(34,v1);
    Exit;
  B5997:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5974); goto B5974 end else begin D.Step(6006); goto B6006 end;
  B6006:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B6010, B6016, B6019, B6021, B6029, B6065, B6087, B6109, B6131;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      6010: goto B6010;
      6016: goto B6016;
      6019: goto B6019;
      6021: goto B6021;
      6029: goto B6029;
      6065: goto B6065;
      6087: goto B6087;
      6109: goto B6109;
      6131: goto B6131;
    else D.Trap('invalid continuation') end;
  B6010:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+15)];
    if v2=0 then begin D.Step(6021); goto B6021 end else begin D.Step(6016); goto B6016 end;
  B6016:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 6019;
    D.Enter(34,v1);
    Exit;
  B6019:
    begin D.Step(6029); goto B6029 end;
  B6021:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+14)];
    D.Words[D.Check(Int64(v4)+12)] := v6;
    begin D.Step(6029); goto B6029 end;
  B6029:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Global(13)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+13)];
    v12 := D.Words[D.Global(13)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := LongInt(Int64(v9) + (v13));
    D.Words[D.Check(D.Frame^+5)] := v14;
    v15 := D.ExternalWord(D.Target(7),9);
    D.Store(v15);
    v16 := D.Words[D.Global(12)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := LongInt(Int64(v17) + (2));
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (2));
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := LongInt(Int64(v21) + (2));
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := LongInt(Int64(v23) - (2));
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v20);
    D.ResultWord(v22);
    D.ResultWord(v24);
    PC := 6065;
    D.Invoke(D.Target(7),34);
    Exit;
  B6065:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) - (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 6087;
    D.Invoke(D.Target(7),34);
    Exit;
  B6087:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) - (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 6109;
    D.Invoke(D.Target(7),34);
    Exit;
  B6109:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),9);
    D.Store(v1);
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (2));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 6131;
    D.Invoke(D.Target(7),34);
    Exit;
  B6131:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B6134, B6138, B6144, B6160, B6165;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      6134: goto B6134;
      6138: goto B6138;
      6144: goto B6144;
      6160: goto B6160;
      6165: goto B6165;
    else D.Trap('invalid continuation') end;
  B6134:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(6138); goto B6138 end;
  B6138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(6165); goto B6165 end else begin D.Step(6144); goto B6144 end;
  B6144:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    if (v3<0) or (v3>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v3))];
    v7 := D.Check(D.Frame^+5);
    v8 := D.Check(D.Frame^+6);
    v9 := D.Check(D.Frame^+7);
    v10 := D.Check(D.Frame^+8);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 6160;
    D.Enter(9,D.Frame^);
    Exit;
  B6160:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(6138); goto B6138 end;
  B6165:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B6166;
  begin
    case PC of
      6166: goto B6166;
    else D.Trap('invalid continuation') end;
  B6166:
    D.Reserve(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B6169;
  begin
    case PC of
      6169: goto B6169;
    else D.Trap('invalid continuation') end;
  B6169:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B6170, B6210, B6258, B6260, B6264, B6274, B6278, B6280, B6283, B6285, B6296, B6300, B6312, B6324, B6336, B6348, B6370, B6392, B6414, B6436, B6440, B6444, B6447, B6449, B6452, B6456, B6460, B6463, B6465, B6471, B6477, B6479, B6481, B6483, B6485, B6487, B6489, B6509, B6541, B6543, B6546, B6550, B6555, B6564, B6565, B6569, B6589, B6617, B6622, B6631;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      6170: goto B6170;
      6210: goto B6210;
      6258: goto B6258;
      6260: goto B6260;
      6264: goto B6264;
      6274: goto B6274;
      6278: goto B6278;
      6280: goto B6280;
      6283: goto B6283;
      6285: goto B6285;
      6296: goto B6296;
      6300: goto B6300;
      6312: goto B6312;
      6324: goto B6324;
      6336: goto B6336;
      6348: goto B6348;
      6370: goto B6370;
      6392: goto B6392;
      6414: goto B6414;
      6436: goto B6436;
      6440: goto B6440;
      6444: goto B6444;
      6447: goto B6447;
      6449: goto B6449;
      6452: goto B6452;
      6456: goto B6456;
      6460: goto B6460;
      6463: goto B6463;
      6465: goto B6465;
      6471: goto B6471;
      6477: goto B6477;
      6479: goto B6479;
      6481: goto B6481;
      6483: goto B6483;
      6485: goto B6485;
      6487: goto B6487;
      6489: goto B6489;
      6509: goto B6509;
      6541: goto B6541;
      6543: goto B6543;
      6546: goto B6546;
      6550: goto B6550;
      6555: goto B6555;
      6564: goto B6564;
      6565: goto B6565;
      6569: goto B6569;
      6589: goto B6589;
      6617: goto B6617;
      6622: goto B6622;
      6631: goto B6631;
    else D.Trap('invalid continuation') end;
  B6170:
    D.Reserve(15);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+311;
    D.Words[D.Check(D.Frame^+18)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+6);
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>255) then D.Trap('range');
    v10 := LongInt(Int64(v9) + (v9));
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) + (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v13);
    D.ResultWord(4);
    PC := 6210;
    D.Invoke(D.Target(14),3);
    Exit;
  B6210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.Store(v9);
    v10 := D.Take();
    if (v2<v10) or (v2>v10) then D.Trap('range');
    v11 := LongInt(Int64(v2) + (1));
    D.ForwardWords(v1,v8,v11);
    v12 := D.Words[D.Global(4)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Global(13)];
    v15 := LongInt(Int64(v13) * (v14));
    v16 := LongInt(Int64(480) - (v15));
    v17 := SarLongInt(v16,1 and 31);
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Words[D.Global(4)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    v20 := D.Words[D.Global(13)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(360) - (v21));
    v23 := SarLongInt(v22,1 and 31);
    D.Words[D.Check(D.Frame^+8)] := v23;
    PC := 6258;
    D.Enter(30,D.Frame^);
    Exit;
  B6258:
    PC := 6260;
    D.Enter(35,D.Frame^);
    Exit;
  B6260:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6264;
    D.Invoke(D.Target(10),17);
    Exit;
  B6264:
    D.Words[D.Check(D.Frame^+13)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(6274); goto B6274 end;
  B6274:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6278;
    D.Enter(29,D.Frame^);
    Exit;
  B6278:
    PC := 6280;
    D.Enter(36,D.Frame^);
    Exit;
  B6280:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 6283;
    D.Enter(4,D.Frame^);
    Exit;
  B6283:
    PC := 6285;
    D.Enter(36,D.Frame^);
    Exit;
  B6285:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=136));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(6565); goto B6565 end else begin D.Step(6296); goto B6296 end;
  B6296:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B6300:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+13)] := v8;
    begin D.Step(6274); goto B6274 end;
  B6312:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+13)] := v8;
    begin D.Step(6274); goto B6274 end;
  B6324:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v8;
    begin D.Step(6274); goto B6274 end;
  B6336:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v8;
    begin D.Step(6274); goto B6274 end;
  B6348:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v16;
    begin D.Step(6274); goto B6274 end;
  B6370:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+13)] := v16;
    begin D.Step(6274); goto B6274 end;
  B6392:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := LongInt(Int64(v9) + (1));
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v16;
    begin D.Step(6274); goto B6274 end;
  B6414:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if v7=0 then D.Trap('division by zero');
    v8 := KronosDivide(v5,v7,kdMod);
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    if v15=0 then D.Trap('division by zero');
    v16 := KronosDivide(v13,v15,kdMod);
    D.Words[D.Check(D.Frame^+14)] := v16;
    begin D.Step(6274); goto B6274 end;
  B6436:
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(6274); goto B6274 end;
  B6440:
    D.Words[D.Check(D.Frame^+15)] := 1;
    begin D.Step(6274); goto B6274 end;
  B6444:
    PC := 6447;
    D.Invoke(D.Target(10),64);
    Exit;
  B6447:
    begin D.Step(6274); goto B6274 end;
  B6449:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(6456); goto B6456 end else begin D.Step(6452); goto B6452 end;
  B6452:
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(6274); goto B6274 end;
  B6456:
    D.Words[D.Check(D.Frame^+15)] := 1;
    begin D.Step(6274); goto B6274 end;
  B6460:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(6471); goto B6471 end else begin D.Step(6463); goto B6463 end;
  B6463:
    PC := 6465;
    D.Enter(34,D.Frame^);
    Exit;
  B6465:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6471;
    D.Enter(32,D.Frame^);
    Exit;
  B6471:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(6274); goto B6274 end;
  B6477:
    PC := 6479;
    D.Enter(35,D.Frame^);
    Exit;
  B6479:
    begin D.Step(6274); goto B6274 end;
  B6481:
    PC := 6483;
    D.Enter(38,D.Frame^);
    Exit;
  B6483:
    begin D.Step(6274); goto B6274 end;
  B6485:
    PC := 6487;
    D.Enter(39,D.Frame^);
    Exit;
  B6487:
    begin D.Step(6274); goto B6274 end;
  B6489:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 6509;
    D.Invoke(D.Target(14),3);
    Exit;
  B6509:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v9);
    v10 := D.Take();
    if (v7<v10) or (v7>v10) then D.Trap('range');
    v11 := LongInt(Int64(v7) + (1));
    D.ForwardWords(v6,v8,v11);
    v12 := D.ExternalWord(D.Target(1),3);
    v13 := Ord(v12 >= 0);
    if v13=0 then begin D.Step(6274); goto B6274 end else begin D.Step(6541); goto B6541 end;
  B6541:
    PC := 6543;
    D.Enter(22,D.Frame^);
    Exit;
  B6543:
    begin D.Step(6274); goto B6274 end;
  B6546:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6550;
    D.Invoke(D.Target(10),18);
    Exit;
  B6550:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 6555;
    D.Invoke(D.Target(10),16);
    Exit;
  B6555:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 6564;
    D.Invoke(D.Target(14),3);
    Exit;
  B6564:
    D.ReturnFrame();
    Exit;
  B6565:
    v1 := D.Argument();
    begin D.Step(6274); goto B6274 end;
  B6569:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(4);
    PC := 6589;
    D.Invoke(D.Target(14),3);
    Exit;
  B6589:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v9);
    v10 := D.Take();
    if (v7<v10) or (v7>v10) then D.Trap('range');
    v11 := LongInt(Int64(v7) + (1));
    D.ForwardWords(v6,v8,v11);
    v12 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v12);
    PC := 6617;
    D.Invoke(D.Target(10),18);
    Exit;
  B6617:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 6622;
    D.Invoke(D.Target(10),16);
    Exit;
  B6622:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 6631;
    D.Invoke(D.Target(14),3);
    Exit;
  B6631:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B6632, B6649, B6662, B6671;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      6632: goto B6632;
      6649: goto B6649;
      6662: goto B6662;
      6671: goto B6671;
    else D.Trap('invalid continuation') end;
  B6632:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 1+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(6671); goto B6671 end else begin D.Step(6649); goto B6649 end;
  B6649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(v1);
    if (v2<0) or (v2>D.Words[D.Check(v3+1)]) then D.Trap('dynamic array range');
    v4 := D.Words[v3];
    v5 := D.Words[D.Check(Int64(v4)+(v2))];
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+7);
    v8 := D.Check(D.Frame^+8);
    v9 := D.Check(D.Frame^+9);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 6662;
    D.Enter(9,D.Frame^);
    Exit;
  B6662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6649); goto B6649 end else begin D.Step(6671); goto B6671 end;
  B6671:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B6672, B6685, B6689, B6692, B6693, B6696, B6698;
  var v1, v2: LongInt;
  begin
    case PC of
      6672: goto B6672;
      6685: goto B6685;
      6689: goto B6689;
      6692: goto B6692;
      6693: goto B6693;
      6696: goto B6696;
      6698: goto B6698;
    else D.Trap('invalid continuation') end;
  B6672:
    D.Reserve(1);
    D.Words[D.Global(6)] := 24;
    D.Words[D.Global(7)] := 328;
    D.Words[D.Check(D.Frame^+4)] := 64;
    PC := 6685;
    D.Enter(7,D.Frame^);
    Exit;
  B6685:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 6689;
    D.Enter(23,D.Frame^);
    Exit;
  B6689:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(6693); goto B6693 end else begin D.Step(6692); goto B6692 end;
  B6692:
    D.ReturnFrame();
    Exit;
  B6693:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6696;
    D.Enter(27,D.Frame^);
    Exit;
  B6696:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 6698;
    D.Enter(12,D.Frame^);
    Exit;
  B6698:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(6685); goto B6685 end;
  end;
  procedure Routine0;
  label B6705, B6783, B6790, B6835, B6848, B6855, B6857, B6865, B6869, B6871;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      6705: goto B6705;
      6783: goto B6783;
      6790: goto B6790;
      6835: goto B6835;
      6848: goto B6848;
      6855: goto B6855;
      6857: goto B6857;
      6865: goto B6865;
      6869: goto B6869;
      6871: goto B6871;
    else D.Trap('invalid continuation') end;
  B6705:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Global(19)] := v2;
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v3)+9)] := 0;
    v4 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v5)+1)] := 15;
    v6 := D.Words[D.Global(19)];
    v7 := D.ExternalWord(D.Target(10),9);
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Global(19)];
    v9 := D.ExternalWord(D.Target(10),11);
    D.Words[D.Check(Int64(v8)+3)] := v9;
    v10 := D.Words[D.Global(19)];
    v11 := LongInt(Int64(v10) + (4));
    D.Words[D.Global(20)] := v11;
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v12)+1)] := 0;
    v13 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v13)+2)] := 479;
    v14 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v14)+3)] := 359;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    v15 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v15)+0)] := 1;
    v16 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v16)+1)] := 1;
    D.Words[D.Global(13)] := 6;
    v17 := D.ExternalWord(D.Target(10),18);
    D.ResultWord(v17);
    PC := 6783;
    D.Invoke(D.Target(11),6);
    Exit;
  B6783:
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(19)] := 255;
    begin D.Step(6790); goto B6790 end;
  B6790:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(17)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(Int64(v8) + (514));
    v10 := D.Words[D.Global(17)];
    if (v10<0) or (v10>255) then D.Trap('range');
    D.Words[D.Check(Int64(v9)+(v10))] := 0;
    v11 := D.Words[D.Global(17)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Global(17)] := v12;
    v13 := D.Words[D.Global(19)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(6790); goto B6790 end else begin D.Step(6835); goto B6835 end;
  B6835:
    v1 := D.Words[D.Global(11)];
    v2 := D.Pool()+448;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Pool()+449;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    PC := 6848;
    D.Enter(2,D.Frame^);
    Exit;
  B6848:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(6869); goto B6869 end else begin D.Step(6855); goto B6855 end;
  B6855:
    PC := 6857;
    D.Enter(21,D.Frame^);
    Exit;
  B6857:
    v1 := D.Words[D.Global(11)];
    v2 := D.Pool()+450;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(6869); goto B6869 end else begin D.Step(6865); goto B6865 end;
  B6865:
    D.ResultWord(65);
    PC := 6869;
    D.Enter(27,D.Frame^);
    Exit;
  B6869:
    PC := 6871;
    D.Enter(41,D.Frame^);
    Exit;
  B6871:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    168..325: Routine1;
    326..359: Routine2;
    360..441: Routine3;
    445..480: Routine4;
    490..657: Routine5;
    659..1137: Routine6;
    1140..1525: Routine7;
    1528..1528: Routine8;
    1573..1573: Routine9;
    1611..1680: Routine10;
    1686..1738: Routine11;
    1739..1953: Routine13;
    1954..2501: Routine12;
    2516..2602: Routine14;
    2604..2645: Routine15;
    2649..2765: Routine16;
    2767..2837: Routine17;
    2840..2959: Routine18;
    2960..3034: Routine19;
    3035..3075: Routine20;
    3076..3455: Routine21;
    3456..3710: Routine22;
    3713..3745: Routine24;
    3754..3808: Routine25;
    3811..3847: Routine26;
    3884..4521: Routine23;
    4527..4560: Routine28;
    4563..4701: Routine29;
    4710..5300: Routine30;
    5301..5404: Routine31;
    5405..5484: Routine33;
    5486..5916: Routine32;
    5917..5953: Routine34;
    5956..6006: Routine35;
    6010..6131: Routine36;
    6134..6165: Routine37;
    6166..6166: Routine38;
    6169..6169: Routine39;
    6170..6631: Routine27;
    6632..6671: Routine40;
    6672..6698: Routine41;
    6705..6871: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
