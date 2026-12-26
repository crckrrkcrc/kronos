unit ExAot447_prom;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from soft/prom.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init447(var Image: TCodeModule);
procedure Run447(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init447(var Image: TCodeModule);
  const DataBytes: array[0..2195] of Byte = (
    112,114,111,109,0,0,0,0,86,105,114,116,117,97,108,32,69,80,82,79,77,44,32,37,100,32,98,121,116,101,115,92,
    110,0,0,0,102,0,0,0,102,0,0,0,108,0,0,0,102,0,0,0,129,0,0,0,129,0,0,0,129,0,0,0,
    120,0,0,0,114,0,0,0,102,0,0,0,129,0,0,0,129,0,0,0,129,0,0,0,129,0,0,0,129,0,0,0,
    129,0,0,0,129,0,0,0,84,0,0,0,90,0,0,0,96,0,0,0,96,0,0,0,102,0,0,0,108,0,0,0,
    84,0,0,0,90,0,0,0,96,0,0,0,102,0,0,0,102,0,0,0,90,0,0,0,96,0,0,0,90,0,0,0,
    102,0,0,0,84,0,0,0,90,0,0,0,84,0,0,0,90,0,0,0,84,0,0,0,90,0,0,0,96,0,0,0,
    90,0,0,0,90,0,0,0,90,0,0,0,114,0,0,0,69,80,82,79,77,32,105,115,32,110,111,116,32,101,114,97,
    115,101,100,0,69,114,97,115,101,100,92,110,0,0,0,0,79,117,116,115,105,100,101,32,69,80,82,79,77,0,0,0,
    79,117,116,115,105,100,101,32,69,80,82,79,77,0,0,0,69,114,97,115,101,32,114,101,113,117,105,114,101,100,0,0,
    80,114,111,103,114,97,109,109,101,100,32,37,100,32,98,121,116,101,115,92,110,0,0,0,92,110,0,0,0,0,0,0,
    67,97,110,34,116,32,119,114,105,116,101,32,37,52,36,104,45,37,52,36,104,92,110,0,79,117,116,112,117,116,32,102,
    105,108,101,32,110,97,109,101,58,32,0,0,92,110,0,0,119,0,0,0,97,100,114,61,0,0,0,0,104,0,0,0,
    73,108,108,101,103,97,108,32,110,117,109,98,101,114,92,110,0,0,0,0,92,114,97,100,114,61,37,52,36,104,32,37,
    50,36,104,32,0,0,0,0,37,51,36,104,0,0,0,0,92,110,0,0,104,0,0,0,73,108,108,101,103,97,108,32,
    110,117,109,98,101,114,92,110,0,0,0,0,42,42,42,42,42,42,42,32,32,37,115,92,110,0,0,0,92,114,37,52,
    36,104,92,114,0,0,0,0,92,114,37,52,36,104,92,114,0,0,0,0,92,114,37,52,36,104,92,114,0,0,0,0,
    97,100,100,114,101,115,115,32,37,52,36,104,44,32,114,111,109,32,37,50,36,104,44,32,109,101,109,111,114,121,32,37,
    50,36,104,92,110,0,0,0,92,114,37,52,36,104,92,114,0,0,0,0,97,100,100,114,101,115,115,32,37,52,36,104,
    44,32,114,111,109,32,37,50,36,104,44,32,109,101,109,111,114,121,32,37,50,36,104,92,110,0,0,0,73,108,108,101,
    103,97,108,32,110,117,109,98,101,114,46,92,110,0,0,0,78,111,32,109,101,109,111,114,121,46,92,110,0,0,0,0,
    0,0,0,0,114,0,0,0,84,111,111,32,108,97,114,103,101,32,102,105,108,101,32,34,37,115,34,44,32,110,111,32,
    109,101,109,111,114,121,46,92,110,0,0,0,70,105,108,101,32,34,37,115,34,32,108,111,97,100,101,100,46,92,110,0,
    69,80,82,79,77,32,83,69,76,69,67,84,73,79,78,32,77,69,78,85,92,110,0,0,32,32,32,32,78,77,79,83,
    32,32,32,32,32,32,32,32,78,77,79,83,32,32,32,32,32,32,32,67,77,79,83,32,32,32,32,32,32,32,32,69,
    69,80,82,79,77,32,32,32,32,32,87,47,65,68,65,80,84,32,92,110,0,0,0,0,65,32,45,32,50,55,53,56,
    32,32,32,32,71,32,45,32,50,53,48,56,32,32,32,76,32,45,32,50,55,67,49,54,32,32,32,80,32,45,32,53,
    50,49,51,32,32,32,82,32,45,32,56,55,52,120,45,49,75,32,92,110,0,0,0,0,66,32,45,32,50,55,49,54,
    32,32,32,32,72,32,45,32,50,53,49,54,32,32,32,77,32,45,32,50,55,67,51,50,32,32,32,81,32,45,32,88,
    50,56,49,54,65,32,83,32,45,32,56,55,52,120,45,50,75,32,92,110,0,0,0,0,67,32,45,32,50,55,51,50,
    32,32,32,32,73,32,45,32,50,53,51,50,32,32,32,78,32,45,32,77,67,54,55,49,54,32,32,88,32,45,32,52,
    56,48,49,54,32,32,84,32,45,32,56,55,52,120,72,45,49,75,92,110,0,0,0,0,68,32,45,32,50,55,51,50,
    65,32,32,32,74,32,45,32,50,53,54,52,32,32,32,79,32,45,32,70,50,55,67,54,52,32,32,89,32,45,32,73,
    50,56,49,54,65,32,85,32,45,32,56,55,52,120,72,45,50,75,92,110,0,0,0,0,69,32,45,32,50,55,54,52,
    32,32,32,32,75,32,45,32,105,54,56,55,54,54,32,48,32,45,32,73,50,55,67,54,52,32,32,51,32,45,32,73,
    50,56,49,55,65,32,86,32,45,32,56,55,53,49,32,32,32,32,92,110,0,0,0,0,49,32,45,32,105,50,55,54,
    52,65,32,32,32,32,32,32,32,32,32,32,32,32,32,56,32,45,32,70,50,55,67,50,53,54,32,57,32,45,32,88,
    50,56,54,52,65,32,87,32,45,32,56,55,53,53,32,32,32,32,92,110,0,0,0,0,70,32,45,32,50,55,49,50,
    56,92,110,0,50,32,45,32,105,50,55,49,50,56,65,92,110,0,0,0,90,32,45,32,105,50,55,50,53,54,92,110,
    0,0,0,0,55,32,45,32,105,50,55,53,49,50,92,110,0,0,0,0,69,78,84,69,82,32,83,69,76,69,67,84,
    73,79,78,32,45,62,0,0,37,99,92,110,0,0,0,0,82,97,110,103,101,32,108,105,109,105,116,101,100,32,116,111,
    32,98,117,102,102,101,114,32,115,105,122,101,0,0,0,0,40,115,107,101,119,32,37,100,41,32,0,0,37,100,32,101,
    114,114,111,114,115,46,92,110,0,0,0,0,37,49,100,32,91,37,52,36,104,46,46,37,52,36,104,93,0,0,0,0,
    32,63,0,0,92,110,0,0,79,117,116,32,111,102,32,114,97,110,103,101,92,110,0,0,79,117,116,32,111,102,32,114,
    97,110,103,101,92,110,0,0,79,117,116,32,111,102,32,114,97,110,103,101,92,110,0,0,77,117,115,116,32,98,101,32,
    105,110,32,48,46,46,55,92,110,0,0,0,32,80,32,32,112,114,111,103,114,97,109,109,92,110,0,0,32,82,32,32,
    114,101,97,100,32,102,114,111,109,32,114,111,109,32,116,111,32,109,101,109,111,114,121,92,110,0,0,0,32,78,32,32,
    115,101,116,32,114,111,109,32,110,117,109,98,101,114,92,110,0,0,0,0,32,69,32,32,118,101,114,105,102,121,32,114,
    111,109,32,101,114,97,115,117,114,101,92,110,0,0,0,0,32,67,32,32,99,111,109,112,97,114,101,32,114,111,109,32,
    119,105,116,104,32,109,101,109,111,114,121,92,110,0,0,0,32,87,32,32,119,114,105,116,101,32,109,101,109,111,114,121,
    32,116,111,32,102,105,108,101,92,110,0,0,32,83,32,32,99,104,97,110,103,101,32,100,97,116,97,32,105,110,32,109,
    101,109,111,114,121,92,110,0,32,86,32,32,118,101,114,105,102,121,32,114,111,109,92,110,0,0,0,0,32,70,32,32,
    115,101,116,32,102,105,114,115,116,32,97,100,114,92,110,0,32,76,32,32,115,101,116,32,108,97,115,116,32,97,100,114,
    92,110,0,0,32,68,32,32,115,101,116,32,115,107,101,119,32,102,97,99,116,111,114,92,110,0,0,0,32,65,32,32,
    118,101,114,105,102,121,32,101,114,97,115,117,114,101,44,32,112,114,111,103,114,97,109,109,32,97,110,100,32,99,111,109,
    112,97,114,101,92,110,0,0,32,66,32,32,98,121,101,92,110,0,0,0,151,8,0,0,10,8,0,0,10,8,0,0,
    10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,
    10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,
    10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,
    10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,
    10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,
    10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,
    10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,
    10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,223,7,0,0,185,8,0,0,
    38,7,0,0,73,7,0,0,62,7,0,0,114,7,0,0,10,8,0,0,10,8,0,0,10,8,0,0,10,8,0,0,
    10,8,0,0,154,7,0,0,10,8,0,0,192,7,0,0,10,8,0,0,10,7,0,0,10,8,0,0,22,7,0,0,
    69,7,0,0,10,8,0,0,10,8,0,0,50,7,0,0,34,7,0,0,2,5,0,0,64,0,0,0,177,0,0,0,
    232,0,0,0,22,1,0,0,110,1,0,0,226,1,0,0,236,1,0,0,97,2,0,0,172,3,0,0,198,3,0,0,
    234,3,0,0,18,4,0,0,95,4,0,0,186,4,0,0,217,4,0,0,14,0,0,0,0,64,0,0,12,0,0,0,
    64,0,0,0,5,0,0,0,64,0,0,0,2,0,0,0,0,128,0,0);

  begin with Image do begin
    Name := 'prom'; Path := Name+'.pas';
    Pool := 525; Procs := 16; Code := Procs;
    Multi := 4; Extra := 49280;
    Globals := 29; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 34;
    Imports[2].Target := 8;
    Imports[3].Target := 45;
    Imports[4].Target := 36;
    Imports[5].Target := 6;
    Imports[6].Target := 7;
  end end;

procedure Run447(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B64, B81, B84, B90, B96, B102, B108, B114, B120, B128, B129, B131, B142, B160, B173;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      64: goto B64;
      81: goto B81;
      84: goto B84;
      90: goto B90;
      96: goto B96;
      102: goto B102;
      108: goto B108;
      114: goto B114;
      120: goto B120;
      128: goto B128;
      129: goto B129;
      131: goto B131;
      142: goto B142;
      160: goto B160;
      173: goto B173;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := Ord((v4>=0) and (v4<=42));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(128); goto B128 end else begin D.Step(81); goto B81 end;
  B81:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B84:
    D.Words[D.Global(15)] := 1024;
    begin D.Step(131); goto B131 end;
  B90:
    D.Words[D.Global(15)] := 2048;
    begin D.Step(131); goto B131 end;
  B96:
    D.Words[D.Global(15)] := 4096;
    begin D.Step(131); goto B131 end;
  B102:
    D.Words[D.Global(15)] := 8192;
    begin D.Step(131); goto B131 end;
  B108:
    D.Words[D.Global(15)] := 16384;
    begin D.Step(131); goto B131 end;
  B114:
    D.Words[D.Global(15)] := 32768;
    begin D.Step(131); goto B131 end;
  B120:
    D.Words[D.Global(15)] := 65536;
    begin D.Step(131); goto B131 end;
  B128:
    v1 := D.Argument();
    begin D.Step(129); goto B129 end;
  B129:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B131:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(160); goto B160 end else begin D.Step(142); goto B142 end;
  B142:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(255);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(142); goto B142 end else begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 173;
    D.Invoke(D.Target(1),5);
    Exit;
  B173:
    D.Release(1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B177, B191, B203, B211, B212, B221, B231;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      177: goto B177;
      191: goto B191;
      203: goto B203;
      211: goto B211;
      212: goto B212;
      221: goto B221;
      231: goto B231;
    else D.Trap('invalid continuation') end;
  B177:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Global(15)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(221); goto B221 end else begin D.Step(191); goto B191 end;
  B191:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 255);
    if v4=0 then begin D.Step(212); goto B212 end else begin D.Step(203); goto B203 end;
  B203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+52;
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 211;
    D.IndirectCall();
    Exit;
  B211:
    D.ReturnFrame();
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(191); goto B191 end else begin D.Step(221); goto B221 end;
  B221:
    v1 := D.Pool()+57;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 231;
    D.Invoke(D.Target(1),5);
    Exit;
  B231:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B232, B240, B247, B248, B257, B268, B277;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      232: goto B232;
      240: goto B240;
      247: goto B247;
      248: goto B248;
      257: goto B257;
      268: goto B268;
      277: goto B277;
    else D.Trap('invalid continuation') end;
  B232:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(248); goto B248 end else begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+60;
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 247;
    D.IndirectCall();
    Exit;
  B247:
    D.ReturnFrame();
    Exit;
  B248:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(277); goto B277 end else begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 268;
    D.IndirectCall();
    Exit;
  B268:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(257); goto B257 end else begin D.Step(277); goto B277 end;
  B277:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B278, B286, B293, B294, B303, B307, B321, B328, B329, B346, B363;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      278: goto B278;
      286: goto B286;
      293: goto B293;
      294: goto B294;
      303: goto B303;
      307: goto B307;
      321: goto B321;
      328: goto B328;
      329: goto B329;
      346: goto B346;
      363: goto B363;
    else D.Trap('invalid continuation') end;
  B278:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(294); goto B294 end else begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+64;
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 293;
    D.IndirectCall();
    Exit;
  B293:
    D.ReturnFrame();
    Exit;
  B294:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(346); goto B346 end else begin D.Step(303); goto B303 end;
  B303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 307;
    D.IndirectCall();
    Exit;
  B307:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := v1 and (v4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(329); goto B329 end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+68;
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 328;
    D.IndirectCall();
    Exit;
  B328:
    D.ReturnFrame();
    Exit;
  B329:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(303); goto B303 end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Pool()+72;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 363;
    D.Invoke(D.Target(1),5);
    Exit;
  B363:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B366, B405, B417, B425, B427, B432, B443, B454, B475;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      366: goto B366;
      405: goto B405;
      417: goto B417;
      425: goto B425;
      427: goto B427;
      432: goto B432;
      443: goto B443;
      454: goto B454;
      475: goto B475;
    else D.Trap('invalid continuation') end;
  B366:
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
    v8 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Reserve(2);
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Global(11)];
    D.ResultWord(v13);
    D.ResultWord(79);
    D.ResultWord(v14);
    D.SaveValues();
    v15 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v15,0)] := Byte(13);
    D.RestoreValues(v15);
    D.ResultWord(0);
    PC := 405;
    D.Invoke(D.Target(5),1);
    Exit;
  B405:
    D.Release(3);
    v1 := D.Pool()+78;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 417;
    D.Invoke(D.Target(1),5);
    Exit;
  B417:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+79;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(427); goto B427 end else begin D.Step(425); goto B425 end;
  B425:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 48);
    if v4=0 then begin D.Step(475); goto B475 end else begin D.Step(443); goto B443 end;
  B443:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(475); goto B475 end else begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) * (10));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>79) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := LongInt(Int64(v7) - (48));
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(432); goto B432 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B482, B488, B491;
  var v1, v2: LongInt;
  begin
    case PC of
      482: goto B482;
      488: goto B488;
      491: goto B491;
    else D.Trap('invalid continuation') end;
  B482:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(491); goto B491 end else begin D.Step(488); goto B488 end;
  B488:
    D.Trap('TRAP 72');
    Exit;
  B491:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B492, B501, B516, B519, B548, B560, B580, B583, B601, B602, B607, B608;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      492: goto B492;
      501: goto B501;
      516: goto B516;
      519: goto B519;
      548: goto B548;
      560: goto B560;
      580: goto B580;
      583: goto B583;
      601: goto B601;
      602: goto B602;
      607: goto B607;
      608: goto B608;
    else D.Trap('invalid continuation') end;
  B492:
    D.Reserve(1);
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := v3 and (3);
    if v4=0 then begin D.Step(519); goto B519 end else begin D.Step(501); goto B501 end;
  B501:
    v1 := D.Pool()+80;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    v4 := D.Words[D.Global(9)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 516;
    D.Invoke(D.Target(1),5);
    Exit;
  B516:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B519:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Pool()+86;
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 18;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(11)];
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v6,0)] := Byte(13);
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 548;
    D.Invoke(D.Target(5),1);
    Exit;
  B548:
    D.Release(3);
    v1 := D.Pool()+91;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 560;
    D.Invoke(D.Target(1),5);
    Exit;
  B560:
    v1 := D.Global(6);
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Pool()+92;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Global(8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(Int64(v7) * (v8));
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v9);
    PC := 580;
    D.Invoke(D.Target(3),2);
    Exit;
  B580:
    D.Release(1);
    PC := 583;
    D.Enter(6,D.Frame^);
    Exit;
  B583:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Global(9)];
    v9 := D.Words[D.Global(8)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Global(4)];
    v13 := LongInt(Int64(v11) * (v12));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v13);
    PC := 601;
    D.Invoke(D.Target(3),31);
    Exit;
  B601:
    PC := 602;
    D.Enter(6,D.Frame^);
    Exit;
  B602:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 607;
    D.Invoke(D.Target(3),3);
    Exit;
  B607:
    PC := 608;
    D.Enter(6,D.Frame^);
    Exit;
  B608:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B609, B651, B671, B687, B691, B697, B699, B710, B711, B716, B725, B727, B728, B769, B808, B837, B849, B857, B858, B863, B881, B897, B901, B907, B909, B920, B921, B935;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      609: goto B609;
      651: goto B651;
      671: goto B671;
      687: goto B687;
      691: goto B691;
      697: goto B697;
      699: goto B699;
      710: goto B710;
      711: goto B711;
      716: goto B716;
      725: goto B725;
      727: goto B727;
      728: goto B728;
      769: goto B769;
      808: goto B808;
      837: goto B837;
      849: goto B849;
      857: goto B857;
      858: goto B858;
      863: goto B863;
      881: goto B881;
      897: goto B897;
      901: goto B901;
      907: goto B907;
      909: goto B909;
      920: goto B920;
      921: goto B921;
      935: goto B935;
    else D.Trap('invalid continuation') end;
  B609:
    D.Reserve(7);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 48;
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Pool()+93;
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 4;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(11)];
    D.ResultWord(v7);
    D.ResultWord(79);
    D.ResultWord(v8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v9,0)] := Byte(13);
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 651;
    D.Invoke(D.Target(5),1);
    Exit;
  B651:
    D.Release(3);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+95;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 671;
    D.Invoke(D.Target(6),5);
    Exit;
  B671:
    D.Release(2);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 687;
    D.Invoke(D.Target(6),15);
    Exit;
  B687:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(697); goto B697 end end else begin D.Step(691); goto B691 end;
  B691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Argument();
    if v1=0 then begin D.Step(711); goto B711 end else begin D.Step(699); goto B699 end;
  B699:
    v1 := D.Pool()+96;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 710;
    D.Invoke(D.Target(1),5);
    Exit;
  B710:
    D.ReturnFrame();
    Exit;
  B711:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(725); goto B725 end end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(131072,v2,kdDiv);
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Argument();
    if v1=0 then begin D.Step(728); goto B728 end else begin D.Step(727); goto B727 end;
  B727:
    D.ReturnFrame();
    Exit;
  B728:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+101;
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(4)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := D.Words[D.Global(7)];
    v12 := LongInt(Int64(v10) + (v11));
    if (v12<0) or (v12>131071) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v7,v12)];
    D.Words[D.Check(Int64(v5)+1)] := v13;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 769;
    D.Invoke(D.Target(6),4);
    Exit;
  B769:
    D.Release(4);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+106;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(4)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Global(7)];
    v11 := LongInt(Int64(v9) + (v10));
    if (v11<0) or (v11>131071) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v6,v11)];
    D.Words[D.Check(Int64(v5)+0)] := v12;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 808;
    D.Invoke(D.Target(6),4);
    Exit;
  B808:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(11)];
    D.ResultWord(v4);
    D.ResultWord(79);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v6,0)] := Byte(13);
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 837;
    D.Invoke(D.Target(5),1);
    Exit;
  B837:
    D.Release(3);
    v1 := D.Pool()+108;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 849;
    D.Invoke(D.Target(1),5);
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 46);
    if v3=0 then begin D.Step(858); goto B858 end else begin D.Step(857); goto B857 end;
  B857:
    D.ReturnFrame();
    Exit;
  B858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(935); goto B935 end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 79;
    v3 := D.Pool()+109;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 881;
    D.Invoke(D.Target(6),5);
    Exit;
  B881:
    D.Release(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 897;
    D.Invoke(D.Target(6),15);
    Exit;
  B897:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(907); goto B907 end end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Argument();
    if v1=0 then begin D.Step(921); goto B921 end else begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Pool()+110;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 920;
    D.Invoke(D.Target(1),5);
    Exit;
  B920:
    D.ReturnFrame();
    Exit;
  B921:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v4) + (v5));
    if (v6<0) or (v6>131071) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v6)] := Byte(v7);
    begin D.Step(935); goto B935 end;
  B935:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(711); goto B711 end;
  end;
  procedure Routine9;
  label B940, B960;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      940: goto B940;
      960: goto B960;
    else D.Trap('invalid continuation') end;
  B940:
    D.Reserve(2);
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
    v7 := D.Pool()+115;
    v8 := D.Reserve(0);
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v9);
    D.ResultWord(v7);
    D.ResultWord(13);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 960;
    D.Invoke(D.Target(1),5);
    Exit;
  B960:
    D.Release(1);
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B966, B974, B986, B988;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      966: goto B966;
      974: goto B974;
      986: goto B986;
      988: goto B988;
    else D.Trap('invalid continuation') end;
  B966:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(988); goto B988 end else begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Pool()+119;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 986;
    D.Invoke(D.Target(1),5);
    Exit;
  B986:
    D.Release(1);
    begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v4) + (v5));
    if (v6<0) or (v6>131071) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v1,v6)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1002, B1027, B1039, B1041;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1002: goto B1002;
      1027: goto B1027;
      1039: goto B1039;
      1041: goto B1041;
    else D.Trap('invalid continuation') end;
  B1002:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := D.Words[D.Global(7)];
    v8 := LongInt(Int64(v6) + (v7));
    if (v8<0) or (v8>131071) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v8)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := v10 and (127);
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(1041); goto B1041 end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Pool()+122;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1039;
    D.Invoke(D.Target(1),5);
    Exit;
  B1039:
    D.Release(1);
    begin D.Step(1041); goto B1041 end;
  B1041:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1042, B1053, B1065, B1067, B1084, B1113, B1118;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1042: goto B1042;
      1053: goto B1053;
      1065: goto B1065;
      1067: goto B1067;
      1084: goto B1084;
      1113: goto B1113;
      1118: goto B1118;
    else D.Trap('invalid continuation') end;
  B1042:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (127);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1067); goto B1067 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Pool()+125;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1065;
    D.Invoke(D.Target(1),5);
    Exit;
  B1065:
    D.Release(1);
    begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Words[D.Global(7)];
    v6 := LongInt(Int64(v4) + (v5));
    if (v6<0) or (v6>131071) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v1,v6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1084); goto B1084 end;
  B1084:
    v1 := D.Pool()+128;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Global(7)];
    v10 := LongInt(Int64(v8) + (v9));
    if (v10<0) or (v10>131071) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v5,v10)];
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1113;
    D.Invoke(D.Target(1),5);
    Exit;
  B1113:
    D.Release(3);
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1118); goto B1118 end;
  B1118:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1119, B1130, B1142, B1144, B1175, B1204, B1209;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1119: goto B1119;
      1130: goto B1130;
      1142: goto B1142;
      1144: goto B1144;
      1175: goto B1175;
      1204: goto B1204;
      1209: goto B1209;
    else D.Trap('invalid continuation') end;
  B1119:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (127);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Pool()+138;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1142;
    D.Invoke(D.Target(1),5);
    Exit;
  B1142:
    D.Release(1);
    begin D.Step(1144); goto B1144 end;
  B1144:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(v5) + (v6));
    if (v7<0) or (v7>131071) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v2,v7)];
    v9 := v1 and (v8);
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(4)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := D.Words[D.Global(7)];
    v15 := LongInt(Int64(v13) + (v14));
    if (v15<0) or (v15>131071) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v10,v15)];
    v17 := Ord(v9 <> v16);
    if v17=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Pool()+141;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Global(7)];
    v10 := LongInt(Int64(v8) + (v9));
    if (v10<0) or (v10>131071) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v5,v10)];
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1204;
    D.Invoke(D.Target(1),5);
    Exit;
  B1204:
    D.Release(3);
    v1 := D.Global(10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1209); goto B1209 end;
  B1209:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1210, B1224, B1228, B1239;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1210: goto B1210;
      1224: goto B1224;
      1228: goto B1228;
      1239: goto B1239;
    else D.Trap('invalid continuation') end;
  B1210:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Global(13);
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1224;
    D.Invoke(D.Target(6),15);
    Exit;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1239); goto B1239 end else begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Pool()+151;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1239;
    D.Invoke(D.Target(1),5);
    Exit;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1241, B1253, B1265, B1270, B1272;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1241: goto B1241;
      1253: goto B1253;
      1265: goto B1265;
      1270: goto B1270;
      1272: goto B1272;
    else D.Trap('invalid continuation') end;
  B1241:
    D.Reserve(1);
    v1 := D.Words[D.Global(12)];
    v2 := D.Global(13);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(32);
    PC := 1253;
    D.Invoke(D.Target(6),12);
    Exit;
  B1253:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    v3 := D.Global(13);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 1265;
    D.Invoke(D.Target(6),13);
    Exit;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(13)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1270); goto B1270 end;
  B1270:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1272:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := v3 and not (32);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1282, B1297, B1302, B1312, B1315, B1358, B1368, B1389, B1401, B1402, B1406, B1416, B1429, B1434, B1440, B1441, B1452, B1454, B1459, B1460, B1473, B1475, B1486, B1497, B1508, B1519, B1530, B1541, B1552, B1563, B1573, B1583, B1593, B1603, B1614, B1619, B1639, B1644, B1646, B1648, B1659, B1674, B1676, B1687, B1692, B1704, B1706, B1711, B1723, B1727, B1744, B1776, B1788, B1791, B1798, B1802, B1811, B1814, B1823, B1826, B1827, B1830, B1839, B1842, B1851, B1854, B1858, B1861, B1862, B1865, B1868, B1871, B1877, B1885, B1887, B1897, B1900, B1906, B1909, B1912, B1918, B1926, B1928, B1938, B1941, B1946, B1949, B1951, B1957, B1965, B1967, B1977, B1979, B1984, B1987, B1989;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1282: goto B1282;
      1297: goto B1297;
      1302: goto B1302;
      1312: goto B1312;
      1315: goto B1315;
      1358: goto B1358;
      1368: goto B1368;
      1389: goto B1389;
      1401: goto B1401;
      1402: goto B1402;
      1406: goto B1406;
      1416: goto B1416;
      1429: goto B1429;
      1434: goto B1434;
      1440: goto B1440;
      1441: goto B1441;
      1452: goto B1452;
      1454: goto B1454;
      1459: goto B1459;
      1460: goto B1460;
      1473: goto B1473;
      1475: goto B1475;
      1486: goto B1486;
      1497: goto B1497;
      1508: goto B1508;
      1519: goto B1519;
      1530: goto B1530;
      1541: goto B1541;
      1552: goto B1552;
      1563: goto B1563;
      1573: goto B1573;
      1583: goto B1583;
      1593: goto B1593;
      1603: goto B1603;
      1614: goto B1614;
      1619: goto B1619;
      1639: goto B1639;
      1644: goto B1644;
      1646: goto B1646;
      1648: goto B1648;
      1659: goto B1659;
      1674: goto B1674;
      1676: goto B1676;
      1687: goto B1687;
      1692: goto B1692;
      1704: goto B1704;
      1706: goto B1706;
      1711: goto B1711;
      1723: goto B1723;
      1727: goto B1727;
      1744: goto B1744;
      1776: goto B1776;
      1788: goto B1788;
      1791: goto B1791;
      1798: goto B1798;
      1802: goto B1802;
      1811: goto B1811;
      1814: goto B1814;
      1823: goto B1823;
      1826: goto B1826;
      1827: goto B1827;
      1830: goto B1830;
      1839: goto B1839;
      1842: goto B1842;
      1851: goto B1851;
      1854: goto B1854;
      1858: goto B1858;
      1861: goto B1861;
      1862: goto B1862;
      1865: goto B1865;
      1868: goto B1868;
      1871: goto B1871;
      1877: goto B1877;
      1885: goto B1885;
      1887: goto B1887;
      1897: goto B1897;
      1900: goto B1900;
      1906: goto B1906;
      1909: goto B1909;
      1912: goto B1912;
      1918: goto B1918;
      1926: goto B1926;
      1928: goto B1928;
      1938: goto B1938;
      1941: goto B1941;
      1946: goto B1946;
      1949: goto B1949;
      1951: goto B1951;
      1957: goto B1957;
      1965: goto B1965;
      1967: goto B1967;
      1977: goto B1977;
      1979: goto B1979;
      1984: goto B1984;
      1987: goto B1987;
      1989: goto B1989;
    else D.Trap('invalid continuation') end;
  B1282:
    v1 := D.Pool()+437;
    D.Words[D.Global(20)] := v1;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(11)] := 2147483520;
    v2 := D.Global(11);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 1297;
    D.Invoke(D.Target(5),3);
    Exit;
  B1297:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1302); goto B1302 end;
  B1302:
    v1 := D.Pool()+156;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1312;
    D.Invoke(D.Target(1),5);
    Exit;
  B1312:
    D.Finished^ := True;
    Exit;
  B1315:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(255);
    v2 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(255);
    v3 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v3,2)] := Byte(255);
    v4 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v4,3)] := Byte(255);
    v5 := D.Words[D.Global(2)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Global(2)];
    D.ForwardWords(v6,v7,32767);
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(4)] := 8;
    v8 := D.ExternalWord(D.Target(4),3);
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(1368); goto B1368 end else begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+160;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Global(3)] := 0;
    begin D.Step(1475); goto B1475 end;
  B1368:
    v1 := D.Words[D.Global(5)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1389;
    D.Invoke(D.Target(6),3);
    Exit;
  B1389:
    v1 := D.Global(6);
    v2 := D.Words[D.Global(5)];
    v3 := D.Pool()+161;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1401;
    D.Invoke(D.Target(3),1);
    Exit;
  B1401:
    PC := 1402;
    D.Enter(6,D.Frame^);
    Exit;
  B1402:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1406;
    D.Invoke(D.Target(3),18);
    Exit;
  B1406:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := Ord(v1 > 131072);
    if v2=0 then begin D.Step(1434); goto B1434 end else begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.Pool()+162;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1429;
    D.Invoke(D.Target(1),5);
    Exit;
  B1429:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1434:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1440;
    D.Invoke(D.Target(3),30);
    Exit;
  B1440:
    PC := 1441;
    D.Enter(6,D.Frame^);
    Exit;
  B1441:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(v1,v2,kdDiv);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Global(9)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(1454); goto B1454 end else begin D.Step(1452); goto B1452 end;
  B1452:
    D.Words[D.Global(9)] := 0;
    begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 1459;
    D.Invoke(D.Target(3),3);
    Exit;
  B1459:
    PC := 1460;
    D.Enter(6,D.Frame^);
    Exit;
  B1460:
    v1 := D.Pool()+171;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1473;
    D.Invoke(D.Target(1),5);
    Exit;
  B1473:
    D.Release(1);
    begin D.Step(1475); goto B1475 end;
  B1475:
    v1 := D.Pool()+176;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1486;
    D.Invoke(D.Target(1),5);
    Exit;
  B1486:
    v1 := D.Pool()+182;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(60);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1497;
    D.Invoke(D.Target(1),5);
    Exit;
  B1497:
    v1 := D.Pool()+198;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(60);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1508;
    D.Invoke(D.Target(1),5);
    Exit;
  B1508:
    v1 := D.Pool()+214;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(60);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1519;
    D.Invoke(D.Target(1),5);
    Exit;
  B1519:
    v1 := D.Pool()+230;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(60);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1530;
    D.Invoke(D.Target(1),5);
    Exit;
  B1530:
    v1 := D.Pool()+246;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(60);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1541;
    D.Invoke(D.Target(1),5);
    Exit;
  B1541:
    v1 := D.Pool()+262;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(60);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1552;
    D.Invoke(D.Target(1),5);
    Exit;
  B1552:
    v1 := D.Pool()+278;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(60);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1563;
    D.Invoke(D.Target(1),5);
    Exit;
  B1563:
    v1 := D.Pool()+294;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1573;
    D.Invoke(D.Target(1),5);
    Exit;
  B1573:
    v1 := D.Pool()+297;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1583;
    D.Invoke(D.Target(1),5);
    Exit;
  B1583:
    v1 := D.Pool()+301;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1593;
    D.Invoke(D.Target(1),5);
    Exit;
  B1593:
    v1 := D.Pool()+305;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1603;
    D.Invoke(D.Target(1),5);
    Exit;
  B1603:
    v1 := D.Pool()+309;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1614;
    D.Invoke(D.Target(1),5);
    Exit;
  B1614:
    v1 := D.Global(18);
    D.ResultWord(v1);
    PC := 1619;
    D.Invoke(D.Target(2),1);
    Exit;
  B1619:
    v1 := D.Words[D.Global(18)];
    v2 := v1 and not (32);
    D.Words[D.Global(18)] := v2;
    v3 := D.Pool()+314;
    v4 := D.Reserve(0);
    v5 := D.Words[D.Global(18)];
    D.Store(v5);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1639;
    D.Invoke(D.Target(1),5);
    Exit;
  B1639:
    D.Release(1);
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 1644;
    D.Enter(1,D.Frame^);
    Exit;
  B1644:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1646); goto B1646 end;
  B1646:
    D.Words[D.Global(10)] := 0;
    begin D.Step(1648); goto B1648 end;
  B1648:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(4)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(131072,v2,kdDiv);
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1687); goto B1687 end else begin D.Step(1659); goto B1659 end;
  B1659:
    v1 := D.Words[D.Global(4)];
    if v1=0 then D.Trap('division by zero');
    v2 := KronosDivide(131072,v1,kdDiv);
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(8)];
    v5 := D.Words[D.Global(9)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1674); goto B1674 end;
  B1674:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(1676); goto B1676 end;
  B1676:
    v1 := D.Pool()+316;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1687;
    D.Invoke(D.Target(1),5);
    Exit;
  B1687:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <> 8);
    if v2=0 then begin D.Step(1706); goto B1706 end else begin D.Step(1692); goto B1692 end;
  B1692:
    v1 := D.Pool()+324;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1704;
    D.Invoke(D.Target(1),5);
    Exit;
  B1704:
    D.Release(1);
    begin D.Step(1706); goto B1706 end;
  B1706:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1711); goto B1711 end;
  B1711:
    v1 := D.Pool()+327;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1723;
    D.Invoke(D.Target(1),5);
    Exit;
  B1723:
    D.Release(1);
    D.Words[D.Global(10)] := 0;
    begin D.Step(1727); goto B1727 end;
  B1727:
    v1 := D.Pool()+331;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    v4 := D.Words[D.Global(8)];
    D.Store(v4);
    v5 := D.Words[D.Global(9)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1744;
    D.Invoke(D.Target(1),5);
    Exit;
  B1744:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Global(19)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Pool()+336;
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 2;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Global(11)];
    D.ResultWord(v4);
    D.ResultWord(255);
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Global(19)];
    D.Bytes[D.ByteIndex(v6,0)] := Byte(13);
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 1776;
    D.Invoke(D.Target(5),1);
    Exit;
  B1776:
    D.Release(3);
    v1 := D.Pool()+337;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1788;
    D.Invoke(D.Target(1),5);
    Exit;
  B1788:
    D.Words[D.Global(13)] := 0;
    PC := 1791;
    D.Enter(15,D.Frame^);
    Exit;
  B1791:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=87));
    D.ResultWord(v1);
    if v2=0 then begin PC := 2057; Exit end else begin D.Step(1798); goto B1798 end;
  B1798:
    v1 := D.Words[D.Global(20)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1802:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Token(0,10);
    v4 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1811;
    D.Enter(4,D.Frame^);
    Exit;
  B1811:
    begin PC := 2199; Exit end;
  B1814:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Token(0,11);
    v4 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1823;
    D.Enter(3,D.Frame^);
    Exit;
  B1823:
    begin PC := 2199; Exit end;
  B1826:
    PC := 1827;
    D.Enter(7,D.Frame^);
    Exit;
  B1827:
    begin PC := 2199; Exit end;
  B1830:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Token(0,12);
    v4 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1839;
    D.Enter(3,D.Frame^);
    Exit;
  B1839:
    begin PC := 2199; Exit end;
  B1842:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Token(0,13);
    v4 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1851;
    D.Enter(3,D.Frame^);
    Exit;
  B1851:
    begin PC := 2199; Exit end;
  B1854:
    v1 := D.Token(0,9);
    D.ResultWord(v1);
    PC := 1858;
    D.Enter(2,D.Frame^);
    Exit;
  B1858:
    begin PC := 2199; Exit end;
  B1861:
    PC := 1862;
    D.Enter(8,D.Frame^);
    Exit;
  B1862:
    begin PC := 2199; Exit end;
  B1865:
    v1 := D.Global(16);
    D.ResultWord(v1);
    PC := 1868;
    D.Enter(14,D.Frame^);
    Exit;
  B1868:
    v1 := D.Argument();
    if v1=0 then begin PC := 2199; Exit end else begin D.Step(1871); goto B1871 end;
  B1871:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1885); goto B1885 end end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 > 131071);
    D.ResultWord(v2);
    begin D.Step(1885); goto B1885 end;
  B1885:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1900); goto B1900 end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Pool()+338;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1897;
    D.Invoke(D.Target(1),5);
    Exit;
  B1897:
    begin PC := 2199; Exit end;
  B1900:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(4)] := v1;
    begin PC := 2199; Exit end;
  B1906:
    v1 := D.Global(16);
    D.ResultWord(v1);
    PC := 1909;
    D.Enter(14,D.Frame^);
    Exit;
  B1909:
    v1 := D.Argument();
    if v1=0 then begin PC := 2199; Exit end else begin D.Step(1912); goto B1912 end;
  B1912:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1926); goto B1926 end end else begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 > 131071);
    D.ResultWord(v2);
    begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1941); goto B1941 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Pool()+342;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1938;
    D.Invoke(D.Target(1),5);
    Exit;
  B1938:
    begin PC := 2199; Exit end;
  B1941:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(8)] := v1;
    begin PC := 2199; Exit end;
  B1946:
    v1 := D.Global(16);
    D.ResultWord(v1);
    PC := 1949;
    D.Enter(14,D.Frame^);
    Exit;
  B1949:
    v1 := D.Argument();
    if v1=0 then begin PC := 2199; Exit end else begin D.Step(1951); goto B1951 end;
  B1951:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1965); goto B1965 end end else begin D.Step(1957); goto B1957 end;
  B1957:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 > 131071);
    D.ResultWord(v2);
    begin D.Step(1965); goto B1965 end;
  B1965:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1979); goto B1979 end else begin D.Step(1967); goto B1967 end;
  B1967:
    v1 := D.Pool()+346;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1977;
    D.Invoke(D.Target(1),5);
    Exit;
  B1977:
    begin PC := 2199; Exit end;
  B1979:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(9)] := v1;
    begin PC := 2199; Exit end;
  B1984:
    v1 := D.Global(16);
    D.ResultWord(v1);
    PC := 1987;
    D.Enter(14,D.Frame^);
    Exit;
  B1987:
    v1 := D.Argument();
    if v1=0 then begin PC := 2199; Exit end else begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.Words[D.Global(16)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(255) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin PC := 2010; Exit end else begin PC := 1997; Exit end;
  end;
  procedure Routine0_1;
  label B1997, B2008, B2010, B2015, B2019, B2023, B2032, B2036, B2045, B2049, B2057, B2058, B2068, B2079, B2090, B2101, B2112, B2123, B2134, B2145, B2156, B2167, B2178, B2189, B2199, B2204, B2206, B2211, B2215, B2220, B2222, B2228, B2233;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1997: goto B1997;
      2008: goto B2008;
      2010: goto B2010;
      2015: goto B2015;
      2019: goto B2019;
      2023: goto B2023;
      2032: goto B2032;
      2036: goto B2036;
      2045: goto B2045;
      2049: goto B2049;
      2057: goto B2057;
      2058: goto B2058;
      2068: goto B2068;
      2079: goto B2079;
      2090: goto B2090;
      2101: goto B2101;
      2112: goto B2112;
      2123: goto B2123;
      2134: goto B2134;
      2145: goto B2145;
      2156: goto B2156;
      2167: goto B2167;
      2178: goto B2178;
      2189: goto B2189;
      2199: goto B2199;
      2204: goto B2204;
      2206: goto B2206;
      2211: goto B2211;
      2215: goto B2215;
      2220: goto B2220;
      2222: goto B2222;
      2228: goto B2228;
      2233: goto B2233;
    else D.Trap('invalid continuation') end;
  B1997:
    v1 := D.Pool()+350;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2008;
    D.Invoke(D.Target(1),5);
    Exit;
  B2008:
    begin D.Step(2199); goto B2199 end;
  B2010:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(2199); goto B2199 end;
  B2015:
    v1 := D.Token(0,9);
    D.ResultWord(v1);
    PC := 2019;
    D.Enter(2,D.Frame^);
    Exit;
  B2019:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2032); goto B2032 end else begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Token(0,10);
    v4 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2032;
    D.Enter(4,D.Frame^);
    Exit;
  B2032:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2045); goto B2045 end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Token(0,12);
    v4 := D.Token(0,9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2045;
    D.Enter(3,D.Frame^);
    Exit;
  B2045:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2199); goto B2199 end else begin D.Step(2049); goto B2049 end;
  B2049:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (7);
    D.Words[D.Global(7)] := v3;
    begin D.Step(2199); goto B2199 end;
  B2057:
    v1 := D.Argument();
    begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.Pool()+355;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2068;
    D.Invoke(D.Target(1),5);
    Exit;
  B2068:
    v1 := D.Pool()+359;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2079;
    D.Invoke(D.Target(1),5);
    Exit;
  B2079:
    v1 := D.Pool()+367;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2090;
    D.Invoke(D.Target(1),5);
    Exit;
  B2090:
    v1 := D.Pool()+373;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2101;
    D.Invoke(D.Target(1),5);
    Exit;
  B2101:
    v1 := D.Pool()+380;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2112;
    D.Invoke(D.Target(1),5);
    Exit;
  B2112:
    v1 := D.Pool()+388;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2123;
    D.Invoke(D.Target(1),5);
    Exit;
  B2123:
    v1 := D.Pool()+395;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2134;
    D.Invoke(D.Target(1),5);
    Exit;
  B2134:
    v1 := D.Pool()+402;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2145;
    D.Invoke(D.Target(1),5);
    Exit;
  B2145:
    v1 := D.Pool()+407;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2156;
    D.Invoke(D.Target(1),5);
    Exit;
  B2156:
    v1 := D.Pool()+412;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2167;
    D.Invoke(D.Target(1),5);
    Exit;
  B2167:
    v1 := D.Pool()+417;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2178;
    D.Invoke(D.Target(1),5);
    Exit;
  B2178:
    v1 := D.Pool()+423;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2189;
    D.Invoke(D.Target(1),5);
    Exit;
  B2189:
    v1 := D.Pool()+434;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2199;
    D.Invoke(D.Target(1),5);
    Exit;
  B2199:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2206); goto B2206 end else begin D.Step(2204); goto B2204 end;
  B2204:
    D.Words[D.Global(7)] := 0;
    begin D.Step(2206); goto B2206 end;
  B2206:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2215); goto B2215 end else begin D.Step(2211); goto B2211 end;
  B2211:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(7)] := v2;
    begin D.Step(2215); goto B2215 end;
  B2215:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2222); goto B2222 end else begin D.Step(2220); goto B2220 end;
  B2220:
    D.Words[D.Global(8)] := 0;
    begin D.Step(2222); goto B2222 end;
  B2222:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin PC := 1648; Exit end else begin D.Step(2228); goto B2228 end;
  B2228:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(9)] := v1;
    begin PC := 1648; Exit end;
  B2233:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..173: Routine1;
    177..231: Routine2;
    232..277: Routine3;
    278..363: Routine4;
    366..475: Routine5;
    482..491: Routine6;
    492..608: Routine7;
    609..935: Routine8;
    940..960: Routine9;
    966..988: Routine10;
    1002..1041: Routine11;
    1042..1118: Routine12;
    1119..1209: Routine13;
    1210..1239: Routine14;
    1241..1272: Routine15;
    1282..1989: Routine0;
    1997..2233: Routine0_1;
  else D.Trap('invalid procedure') end;
end;
end.
