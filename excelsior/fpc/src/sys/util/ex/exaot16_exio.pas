unit ExAot16_exIO;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ex/exIO.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init16(var Image: TCodeModule);
procedure Run16(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init16(var Image: TCodeModule);
  const DataBytes: array[0..1279] of Byte = (
    101,120,73,79,0,0,0,0,37,115,58,32,37,115,0,0,37,37,115,0,37,37,115,0,235,239,238,229,227,32,230,225,
    234,236,225,32,238,229,32,240,239,237,229,243,244,233,236,243,241,32,247,32,240,225,237,241,244,248,33,0,235,239,238,229,
    227,32,230,225,234,236,225,32,238,229,32,240,239,237,229,243,244,233,236,243,241,32,247,32,240,225,237,241,244,248,33,0,
    235,239,238,229,227,32,230,225,234,236,225,32,238,229,32,240,239,237,229,243,244,233,236,243,241,32,247,32,240,225,237,241,
    244,248,33,0,0,0,0,0,79,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,
    194,1,0,0,194,1,0,0,194,1,0,0,123,1,0,0,79,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,
    194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,
    194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,
    79,1,0,0,194,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,
    194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,
    194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,
    194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,194,1,0,0,
    194,1,0,0,194,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,138,1,0,0,
    138,1,0,0,138,1,0,0,37,115,0,0,114,0,0,0,82,69,65,68,73,78,71,0,37,115,0,0,119,0,0,0,
    119,0,0,0,87,82,73,84,73,78,71,0,192,5,0,0,139,2,0,0,241,4,0,0,52,0,0,0,79,0,0,0,
    122,0,0,0,162,0,0,0,6,2,0,0,7,2,0,0,56,2,0,0,89,2,0,0,250,2,0,0,125,4,0,0,
    5,0,0,0,65,0,0,0,4,0,0,0,0,4,0,0,3,0,0,0,0,1,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'exIO'; Path := Name+'.pas';
    Pool := 299; Procs := 13; Code := Procs;
    Multi := 4; Extra := 1409;
    Globals := 25; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 38;
    Imports[2].Target := 35;
    Imports[3].Target := 36;
    Imports[4].Target := 56;
    Imports[5].Target := 34;
    Imports[6].Target := 7;
    Imports[7].Target := 17;
    Imports[8].Target := 20;
    Imports[9].Target := 18;
    Imports[10].Target := 15;
    Imports[11].Target := 62;
    Imports[12].Target := 32;
  end end;

procedure Run16(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B52, B76;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      52: goto B52;
      76: goto B76;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+2;
    v4 := D.Reserve(2);
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.SaveValues();
    D.Store(v4);
    v5 := D.Take();
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 76;
    D.Invoke(D.Target(3),2);
    Exit;
  B76:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B79, B91, B112, B114, B118, B119, B120;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      79: goto B79;
      91: goto B91;
      112: goto B112;
      114: goto B114;
      118: goto B118;
      119: goto B119;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B79:
    D.Reserve(1);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(10),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(120); goto B120 end else begin D.Step(91); goto B91 end;
  B91:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.ExternalWord(D.Target(10),9);
    v4 := D.Pool()+4;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 112;
    D.Invoke(D.Target(12),6);
    Exit;
  B112:
    D.Release(2);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 118;
    D.Enter(3,D.Frame^);
    Exit;
  B118:
    D.ResultWord(1);
    begin D.Step(119); goto B119 end;
  B119:
    D.ReturnFrame();
    Exit;
  B120:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B122, B134, B155, B161;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      122: goto B122;
      134: goto B134;
      155: goto B155;
      161: goto B161;
    else D.Trap('invalid continuation') end;
  B122:
    D.Reserve(1);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(10),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(161); goto B161 end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.ExternalWord(D.Target(10),9);
    v4 := D.Pool()+5;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 155;
    D.Invoke(D.Target(12),6);
    Exit;
  B155:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 161;
    D.Enter(3,D.Frame^);
    Exit;
  B161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B162, B183, B193, B199, B206, B213, B220, B226, B228, B234, B240, B241, B242, B256, B263, B267, B278, B288, B293, B295, B318, B324, B331, B335, B350, B352, B358, B360, B374, B377, B379, B392, B394, B401, B413, B415, B421, B423, B437, B440, B449, B450, B459, B464, B476, B478, B484, B493, B496, B504, B512, B517;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      162: goto B162;
      183: goto B183;
      193: goto B193;
      199: goto B199;
      206: goto B206;
      213: goto B213;
      220: goto B220;
      226: goto B226;
      228: goto B228;
      234: goto B234;
      240: goto B240;
      241: goto B241;
      242: goto B242;
      256: goto B256;
      263: goto B263;
      267: goto B267;
      278: goto B278;
      288: goto B288;
      293: goto B293;
      295: goto B295;
      318: goto B318;
      324: goto B324;
      331: goto B331;
      335: goto B335;
      350: goto B350;
      352: goto B352;
      358: goto B358;
      360: goto B360;
      374: goto B374;
      377: goto B377;
      379: goto B379;
      392: goto B392;
      394: goto B394;
      401: goto B401;
      413: goto B413;
      415: goto B415;
      421: goto B421;
      423: goto B423;
      437: goto B437;
      440: goto B440;
      449: goto B449;
      450: goto B450;
      459: goto B459;
      464: goto B464;
      476: goto B476;
      478: goto B478;
      484: goto B484;
      493: goto B493;
      496: goto B496;
      504: goto B504;
      512: goto B512;
      517: goto B517;
    else D.Trap('invalid continuation') end;
  B162:
    D.SaveValues();
    D.Reserve(10);
    v1 := D.Pool()+34;
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 30;
    v3 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+17)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    PC := 183;
    D.Invoke(D.Target(10),18);
    Exit;
  B183:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 4096;
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(459); goto B459 end else begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 4095);
    if v2=0 then begin D.Step(242); goto B242 end else begin D.Step(206); goto B206 end;
  B206:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 213;
    D.Invoke(D.Target(6),63);
    Exit;
  B213:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 4096);
    if v2=0 then begin D.Step(226); goto B226 end else begin D.Step(220); goto B220 end;
  B220:
    D.Words[D.Check(D.Frame^+8)] := 4096;
    begin D.Step(228); goto B228 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 234;
    D.Invoke(D.Target(10),30);
    Exit;
  B234:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(242); goto B242 end else begin D.Step(240); goto B240 end;
  B240:
    PC := 241;
    D.Enter(5,D.Frame^);
    Exit;
  B241:
    D.ReturnFrame();
    Exit;
  B242:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Global(3)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(324); goto B324 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 4095);
    if v2=0 then begin D.Step(267); goto B267 end else begin D.Step(263); goto B263 end;
  B263:
    D.Words[D.Check(D.Frame^+13)] := 4095;
    begin D.Step(267); goto B267 end;
  B267:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(256) - (v4));
    v6 := Ord(v3 >= v5);
    if v6=0 then begin D.Step(288); goto B288 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(256) - (v1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+13)] := v5;
    begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(324); goto B324 end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(295); goto B295 end;
  B295:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := Ord(v9 = v10);
    v12 := D.Words[D.Global(3)];
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    v15 := v11 or (v14);
    if v15=0 then begin D.Step(295); goto B295 end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) - (v3));
    Dec(D.Words[D.Check(v1)],v4);
    begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord((v1>=0) and (v1<=255));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(449); goto B449 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v6);
    D.ResultWord(256);
    D.ResultWord(v7);
    PC := 350;
    D.IndirectCall();
    Exit;
  B350:
    v1 := D.Argument();
    if v1=0 then begin D.Step(360); goto B360 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Pool()+6;
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 358;
    D.Enter(3,D.Frame^);
    Exit;
  B358:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(360); goto B360 end;
  B360:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(450); goto B450 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    PC := 377;
    D.IndirectCall();
    Exit;
  B377:
    begin D.Step(450); goto B450 end;
  B379:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := v4 and (7);
    if v5=0 then begin D.Step(379); goto B379 end else begin D.Step(392); goto B392 end;
  B392:
    begin D.Step(450); goto B450 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 256);
    if v2=0 then begin D.Step(440); goto B440 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 413;
    D.IndirectCall();
    Exit;
  B413:
    v1 := D.Argument();
    if v1=0 then begin D.Step(423); goto B423 end else begin D.Step(415); goto B415 end;
  B415:
    v1 := D.Pool()+15;
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 421;
    D.Enter(3,D.Frame^);
    Exit;
  B421:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(423); goto B423 end;
  B423:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Check(D.Frame^+16);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(440); goto B440 end else begin D.Step(437); goto B437 end;
  B437:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    PC := 440;
    D.IndirectCall();
    Exit;
  B440:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(450); goto B450 end;
  B449:
    v1 := D.Argument();
    begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(193); goto B193 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(484); goto B484 end else begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 476;
    D.IndirectCall();
    Exit;
  B476:
    v1 := D.Argument();
    if v1=0 then begin D.Step(484); goto B484 end else begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 484;
    D.Enter(3,D.Frame^);
    Exit;
  B484:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(496); goto B496 end else begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v1);
    PC := 496;
    D.IndirectCall();
    Exit;
  B496:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 504;
    D.Invoke(D.Target(2),4);
    Exit;
  B504:
    v1 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 512;
    D.Invoke(D.Target(2),6);
    Exit;
  B512:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 517;
    D.Invoke(D.Target(2),4);
    Exit;
  B517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B518;
  begin
    case PC of
      518: goto B518;
    else D.Trap('invalid continuation') end;
  B518:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B519, B528, B533, B536, B541, B543, B549, B560;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      519: goto B519;
      528: goto B528;
      533: goto B533;
      536: goto B536;
      541: goto B541;
      543: goto B543;
      549: goto B549;
      560: goto B560;
    else D.Trap('invalid continuation') end;
  B519:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(7)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(536); goto B536 end else begin D.Step(528); goto B528 end;
  B528:
    D.ResultWord(32);
    PC := 533;
    D.Invoke(D.Target(2),11);
    Exit;
  B533:
    D.Words[D.Global(7)] := 32;
    begin D.Step(536); goto B536 end;
  B536:
    v1 := D.ExternalWord(D.Target(3),6);
    if v1=0 then begin D.Step(543); goto B543 end else begin D.Step(541); goto B541 end;
  B541:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B543:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 549;
    D.Invoke(D.Target(2),6);
    Exit;
  B549:
    v1 := D.Global(7);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 560;
    D.Invoke(D.Target(2),4);
    Exit;
  B560:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Global(8)] := v1;
    v2 := D.ExternalWord(D.Target(3),6);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B568, B575, B583, B591, B595, B597, B600;
  var v1, v2: LongInt;
  begin
    case PC of
      568: goto B568;
      575: goto B575;
      583: goto B583;
      591: goto B591;
      595: goto B595;
      597: goto B597;
      600: goto B600;
    else D.Trap('invalid continuation') end;
  B568:
    D.Reserve(1);
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(597); goto B597 end else begin D.Step(575); goto B575 end;
  B575:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    PC := 583;
    D.Invoke(D.Target(2),4);
    Exit;
  B583:
    v1 := D.Words[D.Global(7)];
    v2 := D.Token(0,7);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 591;
    D.Invoke(D.Target(2),10);
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 595;
    D.Invoke(D.Target(2),4);
    Exit;
  B595:
    D.Words[D.Global(7)] := 0;
    begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Global(6)];
    D.Store(v1);
    PC := 600;
    D.IndirectCall();
    Exit;
  B600:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B601, B623, B628, B636, B644, B648, B650;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      601: goto B601;
      623: goto B623;
      628: goto B628;
      636: goto B636;
      644: goto B644;
      648: goto B648;
      650: goto B650;
    else D.Trap('invalid continuation') end;
  B601:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v4;
    D.Words[D.Global(7)] := 0;
    v5 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Global(8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Token(0,9);
    v8 := D.Token(0,8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 623;
    D.Enter(6,D.Frame^);
    Exit;
  B623:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(650); goto B650 end else begin D.Step(628); goto B628 end;
  B628:
    v1 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    PC := 636;
    D.Invoke(D.Target(2),4);
    Exit;
  B636:
    v1 := D.Words[D.Global(7)];
    v2 := D.Token(0,7);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 644;
    D.Invoke(D.Target(2),10);
    Exit;
  B644:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 648;
    D.Invoke(D.Target(2),4);
    Exit;
  B648:
    D.Words[D.Global(7)] := 0;
    begin D.Step(650); goto B650 end;
  B650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B651, B685, B699, B700, B702, B704, B707, B712, B715, B722, B729, B732, B736, B738, B745, B748, B751, B755, B760, B761;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      651: goto B651;
      685: goto B685;
      699: goto B699;
      700: goto B700;
      702: goto B702;
      704: goto B704;
      707: goto B707;
      712: goto B712;
      715: goto B715;
      722: goto B722;
      729: goto B729;
      732: goto B732;
      736: goto B736;
      738: goto B738;
      745: goto B745;
      748: goto B748;
      751: goto B751;
      755: goto B755;
      760: goto B760;
      761: goto B761;
    else D.Trap('invalid continuation') end;
  B651:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 255;
    v8 := D.Pool()+290;
    D.ResultWord(v8);
    D.ResultWord(2);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 685;
    D.Invoke(D.Target(8),4);
    Exit;
  B685:
    D.Release(3);
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(2)];
    v3 := D.Pool()+291;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 699;
    D.Invoke(D.Target(10),1);
    Exit;
  B699:
    PC := 700;
    D.Enter(4,D.Frame^);
    Exit;
  B700:
    v1 := D.Argument();
    if v1=0 then begin D.Step(704); goto B704 end else begin D.Step(702); goto B702 end;
  B702:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B704:
    PC := 707;
    D.Invoke(D.Target(6),9);
    Exit;
  B707:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ResultWord(1);
    PC := 712;
    D.Invoke(D.Target(6),8);
    Exit;
  B712:
    PC := 715;
    D.Invoke(D.Target(6),28);
    Exit;
  B715:
    D.ResultWord(999);
    D.ResultWord(0);
    PC := 722;
    D.Invoke(D.Target(6),25);
    Exit;
  B722:
    v1 := D.Pool()+292;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 729;
    D.Invoke(D.Target(5),71);
    Exit;
  B729:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(738); goto B738 end else begin D.Step(732); goto B732 end;
  B732:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 736;
    D.Enter(10,D.Frame^);
    Exit;
  B736:
    begin D.Step(745); goto B745 end;
  B738:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Token(2,7);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 745;
    D.Enter(6,D.Frame^);
    Exit;
  B745:
    PC := 748;
    D.Invoke(D.Target(5),72);
    Exit;
  B748:
    PC := 751;
    D.Invoke(D.Target(6),29);
    Exit;
  B751:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 755;
    D.Invoke(D.Target(6),8);
    Exit;
  B755:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 760;
    D.Invoke(D.Target(10),3);
    Exit;
  B760:
    PC := 761;
    D.Enter(4,D.Frame^);
    Exit;
  B761:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B762, B779, B785, B787, B793, B799, B801, B807, B818, B822, B825, B829, B839, B844, B856, B875, B877, B885, B889, B898, B907, B912, B924, B943, B945, B953, B957, B975, B981, B983, B987, B992, B994, B1001, B1015, B1031, B1042, B1048, B1050, B1059, B1064, B1078, B1083, B1093, B1099, B1106, B1117, B1122, B1131, B1137, B1139, B1143, B1147;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      762: goto B762;
      779: goto B779;
      785: goto B785;
      787: goto B787;
      793: goto B793;
      799: goto B799;
      801: goto B801;
      807: goto B807;
      818: goto B818;
      822: goto B822;
      825: goto B825;
      829: goto B829;
      839: goto B839;
      844: goto B844;
      856: goto B856;
      875: goto B875;
      877: goto B877;
      885: goto B885;
      889: goto B889;
      898: goto B898;
      907: goto B907;
      912: goto B912;
      924: goto B924;
      943: goto B943;
      945: goto B945;
      953: goto B953;
      957: goto B957;
      975: goto B975;
      981: goto B981;
      983: goto B983;
      987: goto B987;
      992: goto B992;
      994: goto B994;
      1001: goto B1001;
      1015: goto B1015;
      1031: goto B1031;
      1042: goto B1042;
      1048: goto B1048;
      1050: goto B1050;
      1059: goto B1059;
      1064: goto B1064;
      1078: goto B1078;
      1083: goto B1083;
      1093: goto B1093;
      1099: goto B1099;
      1106: goto B1106;
      1117: goto B1117;
      1122: goto B1122;
      1131: goto B1131;
      1137: goto B1137;
      1139: goto B1139;
      1143: goto B1143;
      1147: goto B1147;
    else D.Trap('invalid continuation') end;
  B762:
    D.SaveValues();
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.ExternalWord(D.Target(2),2);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then begin D.Step(787); goto B787 end else begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 785;
    D.Invoke(D.Target(10),16);
    Exit;
  B785:
    begin D.Step(793); goto B793 end;
  B787:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 793;
    D.Invoke(D.Target(10),16);
    Exit;
  B793:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(801); goto B801 end else begin D.Step(799); goto B799 end;
  B799:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B801:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 807;
    D.Invoke(D.Target(6),63);
    Exit;
  B807:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1117); goto B1117 end else begin D.Step(818); goto B818 end;
  B818:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 822;
    D.Invoke(D.Target(2),4);
    Exit;
  B822:
    PC := 825;
    D.Invoke(D.Target(2),9);
    Exit;
  B825:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 829;
    D.Invoke(D.Target(2),5);
    Exit;
  B829:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 < 4095);
    if v5=0 then begin D.Step(898); goto B898 end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 5);
    if v2=0 then begin D.Step(877); goto B877 end else begin D.Step(844); goto B844 end;
  B844:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(889); goto B889 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(856); goto B856 end else begin D.Step(875); goto B875 end;
  B875:
    begin D.Step(889); goto B889 end;
  B877:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 885;
    D.Invoke(D.Target(11),2);
    Exit;
  B885:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+15)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1106); goto B1106 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 = 4095);
    if v4=0 then begin D.Step(987); goto B987 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 5);
    if v2=0 then begin D.Step(945); goto B945 end else begin D.Step(912); goto B912 end;
  B912:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(957); goto B957 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(924); goto B924 end else begin D.Step(943); goto B943 end;
  B943:
    begin D.Step(957); goto B957 end;
  B945:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 953;
    D.Invoke(D.Target(11),2);
    Exit;
  B953:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+15)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 975;
    D.Invoke(D.Target(10),35);
    Exit;
  B975:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(983); goto B983 end else begin D.Step(981); goto B981 end;
  B981:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B983:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(1106); goto B1106 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 < 5);
    if v2=0 then begin D.Step(1015); goto B1015 end else begin D.Step(992); goto B992 end;
  B992:
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 <= 4095);
    if v2=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(994); goto B994 end;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(4095) - (v1));
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 1031;
    D.Invoke(D.Target(11),2);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 1042;
    D.Invoke(D.Target(10),35);
    Exit;
  B1042:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1048); goto B1048 end;
  B1048:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1050:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 < 5);
    if v4=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1099); goto B1099 end else begin D.Step(1064); goto B1064 end;
  B1064:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1059); goto B1059 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1099); goto B1099 end else begin D.Step(1083); goto B1083 end;
  B1083:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 1093;
    D.Invoke(D.Target(11),2);
    Exit;
  B1093:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v2) - (v3));
    Inc(D.Words[D.Check(v1)],v4);
    begin D.Step(1099); goto B1099 end;
  B1099:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(818); goto B818 end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1122); goto B1122 end;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(v3);
    PC := 1131;
    D.Invoke(D.Target(10),35);
    Exit;
  B1131:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1137); goto B1137 end;
  B1137:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1143;
    D.Invoke(D.Target(6),63);
    Exit;
  B1143:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1147;
    D.Invoke(D.Target(2),4);
    Exit;
  B1147:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1149, B1160, B1162, B1164, B1169, B1170, B1175, B1185, B1190, B1195, B1197, B1207, B1217, B1225, B1227, B1234, B1244, B1256, B1264;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1149: goto B1149;
      1160: goto B1160;
      1162: goto B1162;
      1164: goto B1164;
      1169: goto B1169;
      1170: goto B1170;
      1175: goto B1175;
      1185: goto B1185;
      1190: goto B1190;
      1195: goto B1195;
      1197: goto B1197;
      1207: goto B1207;
      1217: goto B1217;
      1225: goto B1225;
      1227: goto B1227;
      1234: goto B1234;
      1244: goto B1244;
      1256: goto B1256;
      1264: goto B1264;
    else D.Trap('invalid continuation') end;
  B1149:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(45);
    D.ResultWord(120);
    PC := 1160;
    D.Invoke(D.Target(13),3);
    Exit;
  B1160:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1162); goto B1162 end;
  B1162:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1169;
    D.Invoke(D.Target(8),1);
    Exit;
  B1169:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1170); goto B1170 end;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1190); goto B1190 end else begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 46);
    if v5=0 then begin D.Step(1190); goto B1190 end else begin D.Step(1185); goto B1185 end;
  B1185:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1170); goto B1170 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1195); goto B1195 end;
  B1195:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1197:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1225); goto B1225 end end else begin D.Step(1207); goto B1207 end;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 64);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1225); goto B1225 end end else begin D.Step(1217); goto B1217 end;
  B1217:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5=0);
    D.ResultWord(v6);
    begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1264); goto B1264 end end else begin D.Step(1227); goto B1227 end;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1264); goto B1264 end end else begin D.Step(1234); goto B1234 end;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 115);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1264); goto B1264 end end else begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 104);
    if v6=0 then begin D.ResultWord(0); begin D.Step(1264); goto B1264 end end else begin D.Step(1256); goto B1256 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5=0);
    D.ResultWord(v6);
    begin D.Step(1264); goto B1264 end;
  B1264:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1265, B1313, B1327, B1335, B1338, B1346, B1347, B1349, B1367, B1375, B1376, B1378, B1381, B1386, B1390, B1393, B1400, B1406, B1408, B1411, B1414, B1418, B1422, B1426, B1428, B1434, B1438, B1439, B1442, B1447, B1449, B1456, B1457, B1462, B1467, B1469, B1470;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1265: goto B1265;
      1313: goto B1313;
      1327: goto B1327;
      1335: goto B1335;
      1338: goto B1338;
      1346: goto B1346;
      1347: goto B1347;
      1349: goto B1349;
      1367: goto B1367;
      1375: goto B1375;
      1376: goto B1376;
      1378: goto B1378;
      1381: goto B1381;
      1386: goto B1386;
      1390: goto B1390;
      1393: goto B1393;
      1400: goto B1400;
      1406: goto B1406;
      1408: goto B1408;
      1411: goto B1411;
      1414: goto B1414;
      1418: goto B1418;
      1422: goto B1422;
      1426: goto B1426;
      1428: goto B1428;
      1434: goto B1434;
      1438: goto B1438;
      1439: goto B1439;
      1442: goto B1442;
      1447: goto B1447;
      1449: goto B1449;
      1456: goto B1456;
      1457: goto B1457;
      1462: goto B1462;
      1467: goto B1467;
      1469: goto B1469;
      1470: goto B1470;
    else D.Trap('invalid continuation') end;
  B1265:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Reserve(v3);
    D.Store(v3);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Take();
    D.ForwardWords(v4,v5,v6);
    D.Words[D.Check(D.Frame^-1)] := v4;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v7 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Reserve(2);
    v9 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    D.Words[D.Check(Int64(v8)+0)] := 255;
    v10 := D.Pool()+294;
    D.ResultWord(v10);
    D.ResultWord(2);
    D.SaveValues();
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    D.RestoreValues(v11);
    D.ResultWord(0);
    PC := 1313;
    D.Invoke(D.Target(8),4);
    Exit;
  B1313:
    D.Release(3);
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Global(2)];
    v3 := D.Pool()+295;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 1327;
    D.Invoke(D.Target(10),1);
    Exit;
  B1327:
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+12)] := v2;
    if v2=0 then begin D.Step(1378); goto B1378 end else begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1338); goto B1338 end;
  B1338:
    v1 := D.ExternalWord(D.Target(10),9);
    v2 := Ord(v1 <> 143);
    if v2=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1346); goto B1346 end;
  B1346:
    PC := 1347;
    D.Enter(5,D.Frame^);
    Exit;
  B1347:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1349:
    v1 := D.Check(D.Frame^+8);
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Pool()+296;
    v4 := D.ExternalWord(D.Target(2),3);
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 1367;
    D.Invoke(D.Target(10),2);
    Exit;
  B1367:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(10),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1378); goto B1378 end else begin D.Step(1375); goto B1375 end;
  B1375:
    PC := 1376;
    D.Enter(5,D.Frame^);
    Exit;
  B1376:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1378:
    PC := 1381;
    D.Invoke(D.Target(6),9);
    Exit;
  B1381:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.ResultWord(1);
    PC := 1386;
    D.Invoke(D.Target(6),8);
    Exit;
  B1386:
    D.ResultWord(0);
    PC := 1390;
    D.Invoke(D.Target(7),27);
    Exit;
  B1390:
    PC := 1393;
    D.Invoke(D.Target(6),28);
    Exit;
  B1393:
    v1 := D.Pool()+297;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1400;
    D.Invoke(D.Target(5),71);
    Exit;
  B1400:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1406;
    D.Enter(11,D.Frame^);
    Exit;
  B1406:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    PC := 1408;
    D.Enter(5,D.Frame^);
    Exit;
  B1408:
    PC := 1411;
    D.Invoke(D.Target(5),72);
    Exit;
  B1411:
    PC := 1414;
    D.Invoke(D.Target(6),29);
    Exit;
  B1414:
    D.ResultWord(1);
    PC := 1418;
    D.Invoke(D.Target(7),27);
    Exit;
  B1418:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1422;
    D.Invoke(D.Target(6),8);
    Exit;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1428); goto B1428 end else begin D.Step(1426); goto B1426 end;
  B1426:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    PC := 1434;
    D.Invoke(D.Target(10),17);
    Exit;
  B1434:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1438;
    D.Invoke(D.Target(10),19);
    Exit;
  B1438:
    PC := 1439;
    D.Enter(5,D.Frame^);
    Exit;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1457); goto B1457 end else begin D.Step(1442); goto B1442 end;
  B1442:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1447;
    D.Enter(12,D.Frame^);
    Exit;
  B1447:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1457); goto B1457 end else begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(10),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1456;
    D.Invoke(D.Target(10),44);
    Exit;
  B1456:
    PC := 1457;
    D.Enter(5,D.Frame^);
    Exit;
  B1457:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1462;
    D.Invoke(D.Target(10),3);
    Exit;
  B1462:
    v1 := D.ExternalWord(D.Target(10),8);
    if v1=0 then begin D.Step(1469); goto B1469 end else begin D.Step(1467); goto B1467 end;
  B1467:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1469:
    PC := 1470;
    D.Enter(5,D.Frame^);
    Exit;
  B1470:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1472, B1477, B1488, B1492, B1494, B1498, B1509;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1472: goto B1472;
      1477: goto B1477;
      1488: goto B1488;
      1492: goto B1492;
      1494: goto B1494;
      1498: goto B1498;
      1509: goto B1509;
    else D.Trap('invalid continuation') end;
  B1472:
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(10)] := 255;
    begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v3 >= 32);
    D.ResultWord(v1);
    D.ResultWord(v2);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1492); goto B1492 end end else begin D.Step(1488); goto B1488 end;
  B1488:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 < 127);
    D.ResultWord(v2);
    begin D.Step(1492); goto B1492 end;
  B1492:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1498); goto B1498 end end else begin D.Step(1494); goto B1494 end;
  B1494:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 >= 160);
    D.ResultWord(v2);
    begin D.Step(1498); goto B1498 end;
  B1498:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Global(9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Global(9)] := v6;
    v7 := D.Words[D.Global(10)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1509); goto B1509 end;
  B1509:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..76: Routine3;
    79..120: Routine4;
    122..161: Routine5;
    162..517: Routine6;
    518..518: Routine7;
    519..560: Routine8;
    568..600: Routine9;
    601..650: Routine10;
    651..761: Routine1;
    762..1147: Routine11;
    1149..1264: Routine12;
    1265..1470: Routine2;
    1472..1509: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
