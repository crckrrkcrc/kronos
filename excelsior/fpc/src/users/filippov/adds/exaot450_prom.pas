unit ExAot450_prom;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from adds/prom.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init450(var Image: TCodeModule);
procedure Run450(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init450(var Image: TCodeModule);
  const DataBytes: array[0..2199] of Byte = (
    112,114,111,109,0,0,0,0,86,105,114,116,117,97,108,32,69,80,82,79,77,44,32,37,100,32,98,121,116,101,115,92,
    110,0,0,0,94,0,0,0,94,0,0,0,100,0,0,0,94,0,0,0,121,0,0,0,121,0,0,0,121,0,0,0,
    112,0,0,0,106,0,0,0,94,0,0,0,121,0,0,0,121,0,0,0,121,0,0,0,121,0,0,0,121,0,0,0,
    121,0,0,0,121,0,0,0,76,0,0,0,82,0,0,0,88,0,0,0,88,0,0,0,94,0,0,0,100,0,0,0,
    76,0,0,0,82,0,0,0,88,0,0,0,94,0,0,0,94,0,0,0,82,0,0,0,88,0,0,0,82,0,0,0,
    94,0,0,0,76,0,0,0,82,0,0,0,76,0,0,0,82,0,0,0,76,0,0,0,82,0,0,0,88,0,0,0,
    82,0,0,0,82,0,0,0,82,0,0,0,106,0,0,0,69,80,82,79,77,32,105,115,32,110,111,116,32,101,114,97,
    115,101,100,0,69,114,97,115,101,100,92,110,0,0,0,0,79,117,116,115,105,100,101,32,69,80,82,79,77,0,0,0,
    79,117,116,115,105,100,101,32,69,80,82,79,77,0,0,0,69,114,97,115,101,32,114,101,113,117,105,114,101,100,0,0,
    80,114,111,103,114,97,109,109,101,100,32,37,100,32,98,121,116,101,115,92,110,0,0,0,0,0,0,0,92,110,0,0,
    67,97,110,34,116,32,119,114,105,116,101,32,37,52,36,104,45,37,52,36,104,92,110,0,0,0,0,0,70,105,108,101,
    32,110,97,109,101,58,32,0,92,110,0,0,119,0,0,0,48,0,0,0,0,0,0,0,97,100,114,61,0,0,0,0,
    104,0,0,0,73,108,108,101,103,97,108,32,110,117,109,98,101,114,92,110,0,0,0,0,92,114,97,100,114,61,37,52,
    36,104,32,37,50,36,104,32,0,0,0,0,37,51,36,104,0,0,0,0,0,0,0,0,92,110,0,0,104,0,0,0,
    42,42,42,42,42,42,42,32,32,37,115,92,110,0,0,0,92,114,37,52,36,104,92,114,0,0,0,0,92,114,37,52,
    36,104,92,114,0,0,0,0,92,114,37,52,36,104,92,114,0,0,0,0,97,100,100,114,101,115,115,32,37,52,36,104,
    44,32,114,111,109,32,37,50,36,104,44,32,109,101,109,111,114,121,32,37,50,36,104,92,110,0,0,0,92,114,37,52,
    36,104,92,114,0,0,0,0,97,100,100,114,101,115,115,32,37,52,36,104,44,32,114,111,109,32,37,50,36,104,44,32,
    109,101,109,111,114,121,32,37,50,36,104,92,110,0,0,0,114,0,0,0,70,105,108,101,32,116,111,111,32,108,97,114,
    103,101,0,0,70,105,108,101,32,37,115,32,108,111,97,100,101,100,46,92,110,0,0,0,69,80,82,79,77,32,83,69,
    76,69,67,84,73,79,78,32,77,69,78,85,92,110,0,0,32,32,32,32,78,77,79,83,32,32,32,32,32,32,32,32,
    32,78,77,79,83,32,32,32,32,32,32,32,32,67,77,79,83,32,32,32,32,32,32,32,32,69,69,80,82,79,77,32,
    32,32,32,32,32,87,47,65,68,65,80,84,32,92,110,0,65,32,45,32,50,55,53,56,32,32,32,32,32,71,32,45,
    32,50,53,48,56,32,32,32,32,76,32,45,32,50,55,67,49,54,32,32,32,80,32,45,32,53,50,49,51,32,32,32,
    32,82,32,45,32,56,55,52,120,45,49,75,32,92,110,0,66,32,45,32,50,55,49,54,32,32,32,32,32,72,32,45,
    32,50,53,49,54,32,32,32,32,77,32,45,32,50,55,67,51,50,32,32,32,81,32,45,32,88,50,56,49,54,65,32,
    32,83,32,45,32,56,55,52,120,45,50,75,32,92,110,0,67,32,45,32,50,55,51,50,32,32,32,32,32,73,32,45,
    32,50,53,51,50,32,32,32,32,78,32,45,32,77,67,54,55,49,54,32,32,88,32,45,32,52,56,48,49,54,32,32,
    32,84,32,45,32,56,55,52,120,72,45,49,75,92,110,0,68,32,45,32,50,55,51,50,65,32,32,32,32,74,32,45,
    32,50,53,54,52,32,32,32,32,79,32,45,32,70,50,55,67,54,52,32,32,89,32,45,32,73,50,56,49,54,65,32,
    32,85,32,45,32,56,55,52,120,72,45,50,75,92,110,0,69,32,45,32,50,55,54,52,32,32,32,32,32,75,32,45,
    32,105,54,56,55,54,54,32,32,48,32,45,32,73,50,55,67,54,52,32,32,51,32,45,32,73,50,56,49,55,65,32,
    32,86,32,45,32,56,55,53,49,32,32,32,32,92,110,0,49,32,45,32,105,50,55,54,52,65,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,56,32,45,32,70,50,55,67,50,53,54,32,57,32,45,32,88,50,56,54,52,65,32,
    32,87,32,45,32,56,55,53,53,32,32,32,32,92,110,0,70,32,45,32,50,55,49,50,56,92,110,0,50,32,45,32,
    105,50,55,49,50,56,65,92,110,0,0,0,90,32,45,32,105,50,55,50,53,54,92,110,0,0,0,0,55,32,45,32,
    105,50,55,53,49,50,92,110,0,0,0,0,69,78,84,69,82,32,83,69,76,69,67,84,73,79,78,32,45,62,0,0,
    37,99,92,110,0,0,0,0,82,97,110,103,101,32,108,105,109,105,116,101,100,32,116,111,32,98,117,102,102,101,114,32,
    115,105,122,101,0,0,0,0,40,115,107,101,119,32,37,100,41,32,0,0,37,100,32,101,114,114,111,114,115,46,92,110,
    0,0,0,0,37,49,100,32,91,37,52,36,104,46,46,37,52,36,104,93,0,0,0,0,0,0,0,0,32,63,0,0,
    92,110,0,0,73,108,108,101,103,97,108,32,110,117,109,98,101,114,92,110,0,0,0,0,79,117,116,32,111,102,32,114,
    97,110,103,101,92,110,0,0,73,108,108,101,103,97,108,32,110,117,109,98,101,114,92,110,0,0,0,0,79,117,116,32,
    111,102,32,114,97,110,103,101,92,110,0,0,73,108,108,101,103,97,108,32,110,117,109,98,101,114,92,110,0,0,0,0,
    79,117,116,32,111,102,32,114,97,110,103,101,92,110,0,0,73,108,108,101,103,97,108,32,110,117,109,98,101,114,92,110,
    0,0,0,0,77,117,115,116,32,98,101,32,105,110,32,48,46,46,55,92,110,0,0,0,32,80,32,32,112,114,111,103,
    114,97,109,109,92,110,0,0,32,82,32,32,114,101,97,100,32,102,114,111,109,32,114,111,109,32,116,111,32,109,101,109,
    111,114,121,92,110,0,0,0,32,78,32,32,115,101,116,32,114,111,109,32,110,117,109,98,101,114,92,110,0,0,0,0,
    32,69,32,32,118,101,114,105,102,121,32,114,111,109,32,101,114,97,115,117,114,101,92,110,0,0,0,0,32,67,32,32,
    99,111,109,112,97,114,101,32,114,111,109,32,119,105,116,104,32,109,101,109,111,114,121,92,110,0,0,0,32,87,32,32,
    119,114,105,116,101,32,109,101,109,111,114,121,32,116,111,32,102,105,108,101,92,110,0,0,32,83,32,32,99,104,97,110,
    103,101,32,100,97,116,97,32,105,110,32,109,101,109,111,114,121,92,110,0,32,86,32,32,118,101,114,105,102,121,32,114,
    111,109,92,110,0,0,0,0,32,70,32,32,115,101,116,32,102,105,114,115,116,32,97,100,114,92,110,0,32,76,32,32,
    115,101,116,32,108,97,115,116,32,97,100,114,92,110,0,0,32,68,32,32,115,101,116,32,115,107,101,119,32,102,97,99,
    116,111,114,92,110,0,0,0,32,65,32,32,118,101,114,105,102,121,32,101,114,97,115,117,114,101,44,32,112,114,111,103,
    114,97,109,109,32,97,110,100,32,99,111,109,112,97,114,101,92,110,0,0,32,66,32,32,98,121,101,92,110,0,0,0,
    208,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,
    67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,
    67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,
    67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,
    67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,
    67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,
    67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,
    67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,
    67,8,0,0,24,8,0,0,242,8,0,0,11,7,0,0,46,7,0,0,35,7,0,0,107,7,0,0,67,8,0,0,
    67,8,0,0,67,8,0,0,67,8,0,0,67,8,0,0,168,7,0,0,67,8,0,0,227,7,0,0,67,8,0,0,
    239,6,0,0,67,8,0,0,251,6,0,0,42,7,0,0,67,8,0,0,67,8,0,0,23,7,0,0,7,7,0,0,
    218,4,0,0,56,0,0,0,169,0,0,0,224,0,0,0,14,1,0,0,102,1,0,0,213,1,0,0,100,2,0,0,
    133,3,0,0,159,3,0,0,195,3,0,0,235,3,0,0,56,4,0,0,147,4,0,0,13,0,0,0,0,64,0,0,
    8,0,0,0,20,0,0,0,5,0,0,0,20,0,0,0,2,0,0,0,0,128,0,0);

  begin with Image do begin
    Name := 'prom'; Path := Name+'.pas';
    Pool := 528; Procs := 14; Code := Procs;
    Multi := 4; Extra := 49192;
    Globals := 29; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 34;
    Imports[2].Target := 8;
    Imports[3].Target := 45;
    Imports[4].Target := 36;
    Imports[5].Target := 7;
    Imports[6].Target := 6;
  end end;

procedure Run450(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B56, B73, B76, B82, B88, B94, B100, B104, B106, B110, B112, B120, B121, B123, B134, B152, B165;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      56: goto B56;
      73: goto B73;
      76: goto B76;
      82: goto B82;
      88: goto B88;
      94: goto B94;
      100: goto B100;
      104: goto B104;
      106: goto B106;
      110: goto B110;
      112: goto B112;
      120: goto B120;
      121: goto B121;
      123: goto B123;
      134: goto B134;
      152: goto B152;
      165: goto B165;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := Ord((v4>=0) and (v4<=42));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(120); goto B120 end else begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B76:
    D.Words[D.Global(14)] := 1024;
    begin D.Step(123); goto B123 end;
  B82:
    D.Words[D.Global(14)] := 2048;
    begin D.Step(123); goto B123 end;
  B88:
    D.Words[D.Global(14)] := 4096;
    begin D.Step(123); goto B123 end;
  B94:
    D.Words[D.Global(14)] := 8192;
    begin D.Step(123); goto B123 end;
  B100:
    D.Words[D.Global(14)] := 16384;
    begin D.Step(104); goto B104 end;
  B104:
    begin D.Step(123); goto B123 end;
  B106:
    D.Words[D.Global(14)] := 32768;
    begin D.Step(110); goto B110 end;
  B110:
    begin D.Step(123); goto B123 end;
  B112:
    D.Words[D.Global(14)] := 65536;
    begin D.Step(123); goto B123 end;
  B120:
    v1 := D.Argument();
    begin D.Step(121); goto B121 end;
  B121:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B123:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(152); goto B152 end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(255);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(134); goto B134 end else begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(14)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 165;
    D.Invoke(D.Target(2),5);
    Exit;
  B165:
    D.Release(1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B169, B183, B195, B203, B204, B213, B223;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      169: goto B169;
      183: goto B183;
      195: goto B195;
      203: goto B203;
      204: goto B204;
      213: goto B213;
      223: goto B223;
    else D.Trap('invalid continuation') end;
  B169:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Global(14)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(213); goto B213 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 255);
    if v4=0 then begin D.Step(204); goto B204 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+52;
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 203;
    D.IndirectCall();
    Exit;
  B203:
    D.ReturnFrame();
    Exit;
  B204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(183); goto B183 end else begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Pool()+57;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 223;
    D.Invoke(D.Target(2),5);
    Exit;
  B223:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B224, B232, B239, B240, B249, B260, B269;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      224: goto B224;
      232: goto B232;
      239: goto B239;
      240: goto B240;
      249: goto B249;
      260: goto B260;
      269: goto B269;
    else D.Trap('invalid continuation') end;
  B224:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(240); goto B240 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+60;
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 239;
    D.IndirectCall();
    Exit;
  B239:
    D.ReturnFrame();
    Exit;
  B240:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(269); goto B269 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 260;
    D.IndirectCall();
    Exit;
  B260:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(249); goto B249 end else begin D.Step(269); goto B269 end;
  B269:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B270, B278, B285, B286, B295, B299, B313, B320, B321, B338, B355;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      270: goto B270;
      278: goto B278;
      285: goto B285;
      286: goto B286;
      295: goto B295;
      299: goto B299;
      313: goto B313;
      320: goto B320;
      321: goto B321;
      338: goto B338;
      355: goto B355;
    else D.Trap('invalid continuation') end;
  B270:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(286); goto B286 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+64;
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 285;
    D.IndirectCall();
    Exit;
  B285:
    D.ReturnFrame();
    Exit;
  B286:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(338); goto B338 end else begin D.Step(295); goto B295 end;
  B295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 299;
    D.IndirectCall();
    Exit;
  B299:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := v1 and (v4);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(321); goto B321 end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Pool()+68;
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 320;
    D.IndirectCall();
    Exit;
  B320:
    D.ReturnFrame();
    Exit;
  B321:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(295); goto B295 end else begin D.Step(338); goto B338 end;
  B338:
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
    PC := 355;
    D.Invoke(D.Target(2),5);
    Exit;
  B355:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B358, B394, B406, B412, B414, B419, B430, B441, B462;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      358: goto B358;
      394: goto B394;
      406: goto B406;
      412: goto B412;
      414: goto B414;
      419: goto B419;
      430: goto B430;
      441: goto B441;
      462: goto B462;
    else D.Trap('invalid continuation') end;
  B358:
    D.Reserve(5);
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
    v9 := D.Pool()+78;
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    v11 := D.Reserve(2);
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := -(1);
    D.ResultWord(v14);
    D.ResultWord(79);
    D.ResultWord(2147483520);
    D.ResultWord(2147483520);
    D.ResultWord(v15);
    PC := 394;
    D.Invoke(D.Target(5),1);
    Exit;
  B394:
    D.Release(2);
    v1 := D.Pool()+79;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 406;
    D.Invoke(D.Target(2),5);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(414); goto B414 end else begin D.Step(412); goto B412 end;
  B412:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B414:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 >= 48);
    if v4=0 then begin D.Step(462); goto B462 end else begin D.Step(430); goto B430 end;
  B430:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 57);
    if v4=0 then begin D.Step(462); goto B462 end else begin D.Step(441); goto B441 end;
  B441:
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
    begin D.Step(419); goto B419 end;
  B462:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B469, B476, B491, B494, B519, B531, B545, B553, B559, B577, B583, B589, B594, B600, B605, B611;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      469: goto B469;
      476: goto B476;
      491: goto B491;
      494: goto B494;
      519: goto B519;
      531: goto B531;
      545: goto B545;
      553: goto B553;
      559: goto B559;
      577: goto B577;
      583: goto B583;
      589: goto B589;
      594: goto B594;
      600: goto B600;
      605: goto B605;
      611: goto B611;
    else D.Trap('invalid continuation') end;
  B469:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := v3 and (3);
    if v4=0 then begin D.Step(494); goto B494 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Pool()+80;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    D.Store(v3);
    v4 := D.Words[D.Global(11)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 491;
    D.Invoke(D.Target(2),5);
    Exit;
  B491:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  B494:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+86;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+87;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 11;
    v6 := D.Words[D.Global(5)];
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(79);
    D.ResultWord(2147483520);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 519;
    D.Invoke(D.Target(5),1);
    Exit;
  B519:
    D.Release(2);
    v1 := D.Pool()+90;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 531;
    D.Invoke(D.Target(2),5);
    Exit;
  B531:
    v1 := D.Global(7);
    D.Store(v1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Pool()+91;
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 545;
    D.Invoke(D.Target(3),2);
    Exit;
  B545:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(559); goto B559 end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B559:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v2) + (v6));
    v8 := D.Words[D.Global(11)];
    v9 := D.Words[D.Global(10)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    v12 := D.Words[D.Global(3)];
    v13 := LongInt(Int64(v11) * (v12));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v13);
    PC := 577;
    D.Invoke(D.Target(3),31);
    Exit;
  B577:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(589); goto B589 end else begin D.Step(583); goto B583 end;
  B583:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B589:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 594;
    D.Invoke(D.Target(3),3);
    Exit;
  B594:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(611); goto B611 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Global(7);
    D.ResultWord(v1);
    PC := 605;
    D.Invoke(D.Target(3),4);
    Exit;
  B605:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B611:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B612, B640, B667, B679, B693, B697, B708, B709, B714, B723, B725, B726, B767, B806, B832, B844, B852, B853, B858, B868, B882, B896;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      612: goto B612;
      640: goto B640;
      667: goto B667;
      679: goto B679;
      693: goto B693;
      697: goto B697;
      708: goto B708;
      709: goto B709;
      714: goto B714;
      723: goto B723;
      725: goto B725;
      726: goto B726;
      767: goto B767;
      806: goto B806;
      832: goto B832;
      844: goto B844;
      852: goto B852;
      853: goto B853;
      858: goto B858;
      868: goto B868;
      882: goto B882;
      896: goto B896;
    else D.Trap('invalid continuation') end;
  B612:
    D.Reserve(8);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.Words[D.Check(Int64(v3)+0)] := 79;
    v5 := D.Pool()+92;
    v6 := -(1);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 640;
    D.Invoke(D.Target(6),4);
    Exit;
  B640:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+93;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+94;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(79);
    D.ResultWord(2147483520);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 667;
    D.Invoke(D.Target(5),1);
    Exit;
  B667:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+96;
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 679;
    D.Invoke(D.Target(6),2);
    Exit;
  B679:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 693;
    D.Invoke(D.Target(6),15);
    Exit;
  B693:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(709); goto B709 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Pool()+97;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 708;
    D.Invoke(D.Target(2),5);
    Exit;
  B708:
    D.ReturnFrame();
    Exit;
  B709:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(723); goto B723 end end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(3)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(131072,v2,kdDiv);
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Argument();
    if v1=0 then begin D.Step(726); goto B726 end else begin D.Step(725); goto B725 end;
  B725:
    D.ReturnFrame();
    Exit;
  B726:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+102;
    D.ResultWord(v4);
    D.ResultWord(16);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Global(3)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := D.Words[D.Global(9)];
    v12 := LongInt(Int64(v10) + (v11));
    if (v12<0) or (v12>131071) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v7,v12)];
    D.Words[D.Check(Int64(v5)+1)] := v13;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 767;
    D.Invoke(D.Target(6),4);
    Exit;
  B767:
    D.Release(4);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+107;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(3)];
    v9 := LongInt(Int64(v7) * (v8));
    v10 := D.Words[D.Global(9)];
    v11 := LongInt(Int64(v9) + (v10));
    if (v11<0) or (v11>131071) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v6,v11)];
    D.Words[D.Check(Int64(v5)+0)] := v12;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 806;
    D.Invoke(D.Target(6),4);
    Exit;
  B806:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+109;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(79);
    D.ResultWord(2147483520);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 832;
    D.Invoke(D.Target(5),1);
    Exit;
  B832:
    D.Release(2);
    v1 := D.Pool()+110;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 844;
    D.Invoke(D.Target(2),5);
    Exit;
  B844:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 46);
    if v3=0 then begin D.Step(853); goto B853 end else begin D.Step(852); goto B852 end;
  B852:
    D.ReturnFrame();
    Exit;
  B853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(896); goto B896 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+111;
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 868;
    D.Invoke(D.Target(6),2);
    Exit;
  B868:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 882;
    D.Invoke(D.Target(6),15);
    Exit;
  B882:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v4) + (v5));
    if (v6<0) or (v6>131071) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,v6)] := Byte(v7);
    begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(709); goto B709 end;
  end;
  procedure Routine8;
  label B901, B921;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      901: goto B901;
      921: goto B921;
    else D.Trap('invalid continuation') end;
  B901:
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
    v7 := D.Pool()+112;
    v8 := D.Reserve(0);
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v9);
    D.ResultWord(v7);
    D.ResultWord(13);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 921;
    D.Invoke(D.Target(2),5);
    Exit;
  B921:
    D.Release(1);
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B927, B935, B947, B949;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      927: goto B927;
      935: goto B935;
      947: goto B947;
      949: goto B949;
    else D.Trap('invalid continuation') end;
  B927:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (127);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(949); goto B949 end else begin D.Step(935); goto B935 end;
  B935:
    v1 := D.Pool()+116;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 947;
    D.Invoke(D.Target(2),5);
    Exit;
  B947:
    D.Release(1);
    begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v4) + (v5));
    if (v6<0) or (v6>131071) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v1,v6)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B963, B988, B1000, B1002;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      963: goto B963;
      988: goto B988;
      1000: goto B1000;
      1002: goto B1002;
    else D.Trap('invalid continuation') end;
  B963:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v6) + (v7));
    if (v8<0) or (v8>131071) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v8)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := v10 and (127);
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(1002); goto B1002 end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Pool()+119;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1000;
    D.Invoke(D.Target(2),5);
    Exit;
  B1000:
    D.Release(1);
    begin D.Step(1002); goto B1002 end;
  B1002:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1003, B1014, B1026, B1028, B1045, B1074, B1079;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1003: goto B1003;
      1014: goto B1014;
      1026: goto B1026;
      1028: goto B1028;
      1045: goto B1045;
      1074: goto B1074;
      1079: goto B1079;
    else D.Trap('invalid continuation') end;
  B1003:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (127);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1028); goto B1028 end else begin D.Step(1014); goto B1014 end;
  B1014:
    v1 := D.Pool()+122;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1026;
    D.Invoke(D.Target(2),5);
    Exit;
  B1026:
    D.Release(1);
    begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v4) + (v5));
    if (v6<0) or (v6>131071) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v1,v6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(1079); goto B1079 end else begin D.Step(1045); goto B1045 end;
  B1045:
    v1 := D.Pool()+125;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(3)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Global(9)];
    v10 := LongInt(Int64(v8) + (v9));
    if (v10<0) or (v10>131071) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v5,v10)];
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1074;
    D.Invoke(D.Target(2),5);
    Exit;
  B1074:
    D.Release(3);
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1079); goto B1079 end;
  B1079:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1080, B1091, B1103, B1105, B1136, B1165, B1170;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1080: goto B1080;
      1091: goto B1091;
      1103: goto B1103;
      1105: goto B1105;
      1136: goto B1136;
      1165: goto B1165;
      1170: goto B1170;
    else D.Trap('invalid continuation') end;
  B1080:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (127);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Pool()+135;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1103;
    D.Invoke(D.Target(2),5);
    Exit;
  B1103:
    D.Release(1);
    begin D.Step(1105); goto B1105 end;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v5) + (v6));
    if (v7<0) or (v7>131071) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v2,v7)];
    v9 := v1 and (v8);
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(3)];
    v13 := LongInt(Int64(v11) * (v12));
    v14 := D.Words[D.Global(9)];
    v15 := LongInt(Int64(v13) + (v14));
    if (v15<0) or (v15>131071) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v10,v15)];
    v17 := Ord(v9 <> v16);
    if v17=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Pool()+138;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(3)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := D.Words[D.Global(9)];
    v10 := LongInt(Int64(v8) + (v9));
    if (v10<0) or (v10>131071) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v5,v10)];
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(37);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1165;
    D.Invoke(D.Target(2),5);
    Exit;
  B1165:
    D.Release(3);
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1170); goto B1170 end;
  B1170:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1171, B1181, B1186, B1196, B1201, B1206, B1212, B1221, B1237;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1171: goto B1171;
      1181: goto B1181;
      1186: goto B1186;
      1196: goto B1196;
      1201: goto B1201;
      1206: goto B1206;
      1212: goto B1212;
      1221: goto B1221;
      1237: goto B1237;
    else D.Trap('invalid continuation') end;
  B1171:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1181); goto B1181 end;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1186); goto B1186 end;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1181); goto B1181 end;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1212); goto B1212 end else begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(1212); goto B1212 end;
  B1212:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1237); goto B1237 end else begin D.Step(1221); goto B1221 end;
  B1221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1221); goto B1221 end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and not (32);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1242, B1290, B1326, B1332, B1338, B1342, B1350, B1360, B1364, B1374, B1378, B1384, B1390, B1394, B1404, B1406, B1411, B1417, B1423, B1436, B1438, B1449, B1460, B1471, B1482, B1493, B1504, B1515, B1526, B1536, B1546, B1556, B1566, B1577, B1582, B1589, B1596, B1603, B1616, B1621, B1623, B1625, B1636, B1651, B1653, B1664, B1669, B1681, B1683, B1688, B1700, B1704, B1721, B1748, B1760, B1764, B1771, B1775, B1784, B1787, B1796, B1799, B1800, B1803, B1812, B1815, B1824, B1827, B1831, B1834, B1835, B1838, B1853, B1858, B1869, B1874, B1881, B1884, B1894, B1899, B1914, B1919, B1930, B1935, B1942, B1945, B1955, B1960, B1975, B1980, B1991, B1996, B2003, B2005, B2015, B2019;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1242: goto B1242;
      1290: goto B1290;
      1326: goto B1326;
      1332: goto B1332;
      1338: goto B1338;
      1342: goto B1342;
      1350: goto B1350;
      1360: goto B1360;
      1364: goto B1364;
      1374: goto B1374;
      1378: goto B1378;
      1384: goto B1384;
      1390: goto B1390;
      1394: goto B1394;
      1404: goto B1404;
      1406: goto B1406;
      1411: goto B1411;
      1417: goto B1417;
      1423: goto B1423;
      1436: goto B1436;
      1438: goto B1438;
      1449: goto B1449;
      1460: goto B1460;
      1471: goto B1471;
      1482: goto B1482;
      1493: goto B1493;
      1504: goto B1504;
      1515: goto B1515;
      1526: goto B1526;
      1536: goto B1536;
      1546: goto B1546;
      1556: goto B1556;
      1566: goto B1566;
      1577: goto B1577;
      1582: goto B1582;
      1589: goto B1589;
      1596: goto B1596;
      1603: goto B1603;
      1616: goto B1616;
      1621: goto B1621;
      1623: goto B1623;
      1625: goto B1625;
      1636: goto B1636;
      1651: goto B1651;
      1653: goto B1653;
      1664: goto B1664;
      1669: goto B1669;
      1681: goto B1681;
      1683: goto B1683;
      1688: goto B1688;
      1700: goto B1700;
      1704: goto B1704;
      1721: goto B1721;
      1748: goto B1748;
      1760: goto B1760;
      1764: goto B1764;
      1771: goto B1771;
      1775: goto B1775;
      1784: goto B1784;
      1787: goto B1787;
      1796: goto B1796;
      1799: goto B1799;
      1800: goto B1800;
      1803: goto B1803;
      1812: goto B1812;
      1815: goto B1815;
      1824: goto B1824;
      1827: goto B1827;
      1831: goto B1831;
      1834: goto B1834;
      1835: goto B1835;
      1838: goto B1838;
      1853: goto B1853;
      1858: goto B1858;
      1869: goto B1869;
      1874: goto B1874;
      1881: goto B1881;
      1884: goto B1884;
      1894: goto B1894;
      1899: goto B1899;
      1914: goto B1914;
      1919: goto B1919;
      1930: goto B1930;
      1935: goto B1935;
      1942: goto B1942;
      1945: goto B1945;
      1955: goto B1955;
      1960: goto B1960;
      1975: goto B1975;
      1980: goto B1980;
      1991: goto B1991;
      1996: goto B1996;
      2003: goto B2003;
      2005: goto B2005;
      2015: goto B2015;
      2019: goto B2019;
    else D.Trap('invalid continuation') end;
  B1242:
    v1 := D.Pool()+440;
    D.Words[D.Global(20)] := v1;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    v2 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    v3 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v3,1)] := Byte(0);
    v4 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v4,2)] := Byte(0);
    v5 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v5,3)] := Byte(0);
    v6 := D.Words[D.Global(2)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Global(2)];
    D.ForwardWords(v7,v8,32767);
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(3)] := 8;
    v9 := D.ExternalWord(D.Target(4),3);
    v10 := Ord(v9 >= 0);
    if v10=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Global(5)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    if (v7<0) or (v7>79) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (4));
    v9 := SarLongInt(v8,2 and 31);
    D.ForwardWords(v1,v6,v9);
    v10 := D.Global(6);
    v11 := D.Words[D.Global(5)];
    v12 := D.Pool()+148;
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(79);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 1326;
    D.Invoke(D.Target(3),1);
    Exit;
  B1326:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1338); goto B1338 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1338:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1342;
    D.Invoke(D.Target(3),18);
    Exit;
  B1342:
    v1 := D.Argument();
    v2 := Ord(v1 > 131072);
    if v2=0 then begin D.Step(1364); goto B1364 end else begin D.Step(1350); goto B1350 end;
  B1350:
    v1 := D.Pool()+149;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1360;
    D.Invoke(D.Target(2),5);
    Exit;
  B1360:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1364:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(32767);
    D.SaveValues();
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v3);
    PC := 1374;
    D.Invoke(D.Target(3),18);
    Exit;
  B1374:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1378;
    D.Invoke(D.Target(3),34);
    Exit;
  B1378:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1390:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1394;
    D.Invoke(D.Target(3),18);
    Exit;
  B1394:
    v1 := D.Words[D.Global(3)];
    v2 := D.Argument();
    if v1=0 then D.Trap('division by zero');
    v3 := KronosDivide(v2,v1,kdDiv);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Global(11)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1404); goto B1404 end;
  B1404:
    D.Words[D.Global(11)] := 0;
    begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 1411;
    D.Invoke(D.Target(3),3);
    Exit;
  B1411:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1417); goto B1417 end;
  B1417:
    v1 := D.ExternalWord(D.Target(3),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1423:
    v1 := D.Pool()+153;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1436;
    D.Invoke(D.Target(2),5);
    Exit;
  B1436:
    D.Release(1);
    begin D.Step(1438); goto B1438 end;
  B1438:
    v1 := D.Pool()+158;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1449;
    D.Invoke(D.Target(2),5);
    Exit;
  B1449:
    v1 := D.Pool()+164;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1460;
    D.Invoke(D.Target(2),5);
    Exit;
  B1460:
    v1 := D.Pool()+180;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1471;
    D.Invoke(D.Target(2),5);
    Exit;
  B1471:
    v1 := D.Pool()+196;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1482;
    D.Invoke(D.Target(2),5);
    Exit;
  B1482:
    v1 := D.Pool()+212;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1493;
    D.Invoke(D.Target(2),5);
    Exit;
  B1493:
    v1 := D.Pool()+228;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1504;
    D.Invoke(D.Target(2),5);
    Exit;
  B1504:
    v1 := D.Pool()+244;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1515;
    D.Invoke(D.Target(2),5);
    Exit;
  B1515:
    v1 := D.Pool()+260;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1526;
    D.Invoke(D.Target(2),5);
    Exit;
  B1526:
    v1 := D.Pool()+276;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1536;
    D.Invoke(D.Target(2),5);
    Exit;
  B1536:
    v1 := D.Pool()+279;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1546;
    D.Invoke(D.Target(2),5);
    Exit;
  B1546:
    v1 := D.Pool()+283;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1556;
    D.Invoke(D.Target(2),5);
    Exit;
  B1556:
    v1 := D.Pool()+287;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1566;
    D.Invoke(D.Target(2),5);
    Exit;
  B1566:
    v1 := D.Pool()+291;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1577;
    D.Invoke(D.Target(2),5);
    Exit;
  B1577:
    v1 := D.Global(18);
    D.ResultWord(v1);
    PC := 1582;
    D.Invoke(D.Target(1),1);
    Exit;
  B1582:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 > 64);
    if v2=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1589); goto B1589 end;
  B1589:
    v1 := D.Words[D.Global(18)];
    v2 := Ord(v1 <= 127);
    if v2=0 then begin D.Step(1603); goto B1603 end else begin D.Step(1596); goto B1596 end;
  B1596:
    v1 := D.Words[D.Global(18)];
    v2 := v1 and not (32);
    D.Words[D.Global(18)] := v2;
    begin D.Step(1603); goto B1603 end;
  B1603:
    v1 := D.Pool()+296;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(18)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1616;
    D.Invoke(D.Target(2),5);
    Exit;
  B1616:
    D.Release(1);
    v1 := D.Words[D.Global(18)];
    D.ResultWord(v1);
    PC := 1621;
    D.Enter(1,D.Frame^);
    Exit;
  B1621:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1438); goto B1438 end else begin D.Step(1623); goto B1623 end;
  B1623:
    D.Words[D.Global(12)] := 0;
    begin D.Step(1625); goto B1625 end;
  B1625:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(3)];
    if v2=0 then D.Trap('division by zero');
    v3 := KronosDivide(131072,v2,kdDiv);
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1664); goto B1664 end else begin D.Step(1636); goto B1636 end;
  B1636:
    v1 := D.Words[D.Global(3)];
    if v1=0 then D.Trap('division by zero');
    v2 := KronosDivide(131072,v1,kdDiv);
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(11)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Global(11)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1651); goto B1651 end;
  B1651:
    v1 := D.Words[D.Global(11)];
    D.Words[D.Global(10)] := v1;
    begin D.Step(1653); goto B1653 end;
  B1653:
    v1 := D.Pool()+298;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(28);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1664;
    D.Invoke(D.Target(2),5);
    Exit;
  B1664:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <> 8);
    if v2=0 then begin D.Step(1683); goto B1683 end else begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Pool()+306;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1681;
    D.Invoke(D.Target(2),5);
    Exit;
  B1681:
    D.Release(1);
    begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1704); goto B1704 end else begin D.Step(1688); goto B1688 end;
  B1688:
    v1 := D.Pool()+309;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(12)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1700;
    D.Invoke(D.Target(2),5);
    Exit;
  B1700:
    D.Release(1);
    D.Words[D.Global(12)] := 0;
    begin D.Step(1704); goto B1704 end;
  B1704:
    v1 := D.Pool()+313;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    v4 := D.Words[D.Global(10)];
    D.Store(v4);
    v5 := D.Words[D.Global(11)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1721;
    D.Invoke(D.Target(2),5);
    Exit;
  B1721:
    D.Release(3);
    v1 := D.Words[D.Global(8)];
    v2 := D.Pool()+318;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Pool()+319;
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 2;
    v6 := D.Words[D.Global(8)];
    v7 := -(1);
    D.ResultWord(v6);
    D.ResultWord(79);
    D.ResultWord(2147483520);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 1748;
    D.Invoke(D.Target(5),1);
    Exit;
  B1748:
    D.Release(2);
    v1 := D.Pool()+320;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1760;
    D.Invoke(D.Target(2),5);
    Exit;
  B1760:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 1764;
    D.Enter(13,D.Frame^);
    Exit;
  B1764:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=87));
    D.ResultWord(v1);
    if v2=0 then begin PC := 2114; Exit end else begin D.Step(1771); goto B1771 end;
  B1771:
    v1 := D.Words[D.Global(20)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1775:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Token(0,9);
    v4 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1784;
    D.Enter(4,D.Frame^);
    Exit;
  B1784:
    begin PC := 2256; Exit end;
  B1787:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Token(0,10);
    v4 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1796;
    D.Enter(3,D.Frame^);
    Exit;
  B1796:
    begin PC := 2256; Exit end;
  B1799:
    PC := 1800;
    D.Enter(6,D.Frame^);
    Exit;
  B1800:
    begin PC := 2256; Exit end;
  B1803:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Token(0,11);
    v4 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1812;
    D.Enter(3,D.Frame^);
    Exit;
  B1812:
    begin PC := 2256; Exit end;
  B1815:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Token(0,12);
    v4 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1824;
    D.Enter(3,D.Frame^);
    Exit;
  B1824:
    begin PC := 2256; Exit end;
  B1827:
    v1 := D.Token(0,8);
    D.ResultWord(v1);
    PC := 1831;
    D.Enter(2,D.Frame^);
    Exit;
  B1831:
    begin PC := 2256; Exit end;
  B1834:
    PC := 1835;
    D.Enter(7,D.Frame^);
    Exit;
  B1835:
    begin PC := 2256; Exit end;
  B1838:
    D.Words[D.Global(17)] := 0;
    v1 := D.Global(3);
    v2 := D.Words[D.Global(8)];
    v3 := D.Global(17);
    v4 := D.Global(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1853;
    D.Invoke(D.Target(6),15);
    Exit;
  B1853:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1869); goto B1869 end else begin D.Step(1858); goto B1858 end;
  B1858:
    v1 := D.Pool()+321;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1869;
    D.Invoke(D.Target(2),5);
    Exit;
  B1869:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 < 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1881); goto B1881 end end else begin D.Step(1874); goto B1874 end;
  B1874:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 > 131071);
    D.ResultWord(v2);
    begin D.Step(1881); goto B1881 end;
  B1881:
    v1 := D.Argument();
    if v1=0 then begin PC := 2256; Exit end else begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Pool()+326;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1894;
    D.Invoke(D.Target(2),5);
    Exit;
  B1894:
    D.Words[D.Global(3)] := 8;
    begin PC := 2256; Exit end;
  B1899:
    D.Words[D.Global(17)] := 0;
    v1 := D.Global(10);
    v2 := D.Words[D.Global(8)];
    v3 := D.Global(17);
    v4 := D.Global(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1914;
    D.Invoke(D.Target(6),15);
    Exit;
  B1914:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1930); goto B1930 end else begin D.Step(1919); goto B1919 end;
  B1919:
    v1 := D.Pool()+330;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1930;
    D.Invoke(D.Target(2),5);
    Exit;
  B1930:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1942); goto B1942 end end else begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 > 131071);
    D.ResultWord(v2);
    begin D.Step(1942); goto B1942 end;
  B1942:
    v1 := D.Argument();
    if v1=0 then begin PC := 2256; Exit end else begin D.Step(1945); goto B1945 end;
  B1945:
    v1 := D.Pool()+335;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1955;
    D.Invoke(D.Target(2),5);
    Exit;
  B1955:
    D.Words[D.Global(10)] := 0;
    begin PC := 2256; Exit end;
  B1960:
    D.Words[D.Global(17)] := 0;
    v1 := D.Global(11);
    v2 := D.Words[D.Global(8)];
    v3 := D.Global(17);
    v4 := D.Global(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1975;
    D.Invoke(D.Target(6),15);
    Exit;
  B1975:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1991); goto B1991 end else begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Pool()+339;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1991;
    D.Invoke(D.Target(2),5);
    Exit;
  B1991:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2003); goto B2003 end end else begin D.Step(1996); goto B1996 end;
  B1996:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1 > 131071);
    D.ResultWord(v2);
    begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.Argument();
    if v1=0 then begin PC := 2256; Exit end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Pool()+344;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2015;
    D.Invoke(D.Target(2),5);
    Exit;
  B2015:
    D.Words[D.Global(11)] := 0;
    begin PC := 2256; Exit end;
  B2019:
    D.Words[D.Global(17)] := 0;
    v1 := D.Global(9);
    v2 := D.Words[D.Global(8)];
    v3 := D.Global(17);
    v4 := D.Global(19);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2034;
    D.Invoke(D.Target(6),15);
    Exit;
  end;
  procedure Routine0_1;
  label B2034, B2039, B2050, B2057, B2070, B2072, B2076, B2080, B2089, B2093, B2102, B2106, B2114, B2115, B2125, B2136, B2147, B2158, B2169, B2180, B2191, B2202, B2213, B2224, B2235, B2246, B2256, B2261, B2263, B2268, B2272, B2277, B2279, B2285, B2290;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2034: goto B2034;
      2039: goto B2039;
      2050: goto B2050;
      2057: goto B2057;
      2070: goto B2070;
      2072: goto B2072;
      2076: goto B2076;
      2080: goto B2080;
      2089: goto B2089;
      2093: goto B2093;
      2102: goto B2102;
      2106: goto B2106;
      2114: goto B2114;
      2115: goto B2115;
      2125: goto B2125;
      2136: goto B2136;
      2147: goto B2147;
      2158: goto B2158;
      2169: goto B2169;
      2180: goto B2180;
      2191: goto B2191;
      2202: goto B2202;
      2213: goto B2213;
      2224: goto B2224;
      2235: goto B2235;
      2246: goto B2246;
      2256: goto B2256;
      2261: goto B2261;
      2263: goto B2263;
      2268: goto B2268;
      2272: goto B2272;
      2277: goto B2277;
      2279: goto B2279;
      2285: goto B2285;
      2290: goto B2290;
    else D.Trap('invalid continuation') end;
  B2034:
    v1 := D.Words[D.Global(19)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Pool()+348;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2050;
    D.Invoke(D.Target(2),5);
    Exit;
  B2050:
    v1 := D.Words[D.Global(9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(255) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2256); goto B2256 end else begin D.Step(2057); goto B2057 end;
  B2057:
    D.Words[D.Global(9)] := 0;
    v1 := D.Pool()+353;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2070;
    D.Invoke(D.Target(2),5);
    Exit;
  B2070:
    begin D.Step(2256); goto B2256 end;
  B2072:
    v1 := D.Token(0,8);
    D.ResultWord(v1);
    PC := 2076;
    D.Enter(2,D.Frame^);
    Exit;
  B2076:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2089); goto B2089 end else begin D.Step(2080); goto B2080 end;
  B2080:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Token(0,9);
    v4 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2089;
    D.Enter(4,D.Frame^);
    Exit;
  B2089:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2102); goto B2102 end else begin D.Step(2093); goto B2093 end;
  B2093:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Token(0,11);
    v4 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2102;
    D.Enter(3,D.Frame^);
    Exit;
  B2102:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2256); goto B2256 end else begin D.Step(2106); goto B2106 end;
  B2106:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (7);
    D.Words[D.Global(9)] := v3;
    begin D.Step(2256); goto B2256 end;
  B2114:
    v1 := D.Argument();
    begin D.Step(2115); goto B2115 end;
  B2115:
    v1 := D.Pool()+358;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2125;
    D.Invoke(D.Target(2),5);
    Exit;
  B2125:
    v1 := D.Pool()+362;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2136;
    D.Invoke(D.Target(2),5);
    Exit;
  B2136:
    v1 := D.Pool()+370;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2147;
    D.Invoke(D.Target(2),5);
    Exit;
  B2147:
    v1 := D.Pool()+376;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2158;
    D.Invoke(D.Target(2),5);
    Exit;
  B2158:
    v1 := D.Pool()+383;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2169;
    D.Invoke(D.Target(2),5);
    Exit;
  B2169:
    v1 := D.Pool()+391;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2180;
    D.Invoke(D.Target(2),5);
    Exit;
  B2180:
    v1 := D.Pool()+398;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2191;
    D.Invoke(D.Target(2),5);
    Exit;
  B2191:
    v1 := D.Pool()+405;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2202;
    D.Invoke(D.Target(2),5);
    Exit;
  B2202:
    v1 := D.Pool()+410;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2213;
    D.Invoke(D.Target(2),5);
    Exit;
  B2213:
    v1 := D.Pool()+415;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2224;
    D.Invoke(D.Target(2),5);
    Exit;
  B2224:
    v1 := D.Pool()+420;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2235;
    D.Invoke(D.Target(2),5);
    Exit;
  B2235:
    v1 := D.Pool()+426;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2246;
    D.Invoke(D.Target(2),5);
    Exit;
  B2246:
    v1 := D.Pool()+437;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2256;
    D.Invoke(D.Target(2),5);
    Exit;
  B2256:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2263); goto B2263 end else begin D.Step(2261); goto B2261 end;
  B2261:
    D.Words[D.Global(9)] := 0;
    begin D.Step(2263); goto B2263 end;
  B2263:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2268); goto B2268 end;
  B2268:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(9)] := v2;
    begin D.Step(2272); goto B2272 end;
  B2272:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2279); goto B2279 end else begin D.Step(2277); goto B2277 end;
  B2277:
    D.Words[D.Global(10)] := 0;
    begin D.Step(2279); goto B2279 end;
  B2279:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin PC := 1625; Exit end else begin D.Step(2285); goto B2285 end;
  B2285:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Global(11)] := v1;
    begin PC := 1625; Exit end;
  B2290:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    56..165: Routine1;
    169..223: Routine2;
    224..269: Routine3;
    270..355: Routine4;
    358..462: Routine5;
    469..611: Routine6;
    612..896: Routine7;
    901..921: Routine8;
    927..949: Routine9;
    963..1002: Routine10;
    1003..1079: Routine11;
    1080..1170: Routine12;
    1171..1237: Routine13;
    1242..2019: Routine0;
    2034..2290: Routine0_1;
  else D.Trap('invalid procedure') end;
end;
end.
