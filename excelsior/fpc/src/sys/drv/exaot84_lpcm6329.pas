unit ExAot84_LPcm6329;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv/LPcm6329.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init84(var Image: TCodeModule);
procedure Run84(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init84(var Image: TCodeModule);
  const DataBytes: array[0..731] of Byte = (
    76,80,99,109,54,51,50,57,0,0,0,0,60,0,0,0,120,0,0,0,120,0,0,0,240,0,0,0,80,0,0,0,
    72,0,0,0,90,0,0,0,27,82,0,27,82,0,24,27,67,200,27,79,27,56,27,72,27,70,18,20,27,84,27,45,
    0,27,87,48,27,65,12,27,77,0,0,0,27,72,27,70,18,27,84,27,77,0,0,0,27,71,0,0,27,15,0,0,
    27,71,27,15,0,0,0,0,27,80,0,0,27,80,27,69,0,0,0,0,27,80,27,15,0,0,0,0,27,80,27,69,
    27,15,0,0,27,83,49,0,27,83,49,27,15,0,0,0,27,83,48,0,27,83,48,27,15,0,0,0,154,2,0,0,
    62,2,0,0,70,2,0,0,78,2,0,0,86,2,0,0,94,2,0,0,102,2,0,0,110,2,0,0,118,2,0,0,
    126,2,0,0,134,2,0,0,142,2,0,0,27,71,0,0,27,69,0,0,27,72,0,0,27,70,0,0,27,45,1,0,
    27,45,0,0,27,87,1,0,27,87,0,0,27,106,18,0,27,106,9,0,27,74,9,0,10,13,0,0,12,0,0,0,
    52,3,0,0,69,3,0,0,71,3,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,
    71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,
    87,3,0,0,165,3,0,0,187,3,0,0,209,3,0,0,212,3,0,0,215,3,0,0,71,4,0,0,71,4,0,0,
    71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,
    71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,218,3,0,0,221,3,0,0,
    224,3,0,0,251,3,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,
    71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,
    71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,71,4,0,0,
    1,4,0,0,6,4,0,0,11,4,0,0,14,4,0,0,17,4,0,0,25,4,0,0,33,4,0,0,41,4,0,0,
    41,4,0,0,49,4,0,0,57,4,0,0,61,4,0,0,254,3,0,0,64,4,0,0,67,4,0,0,172,4,0,0,
    172,4,0,0,172,4,0,0,172,4,0,0,141,4,0,0,172,4,0,0,172,4,0,0,121,4,0,0,97,0,0,0,
    0,0,0,0,27,82,0,0,78,111,116,32,97,108,108,32,112,97,114,97,109,101,116,101,114,115,92,110,0,0,0,0,
    84,111,111,32,108,111,110,103,32,100,114,105,118,101,114,32,110,97,109,101,92,110,0,0,14,5,0,0,52,0,0,0,
    64,0,0,0,232,0,0,0,249,2,0,0,70,1,0,0,87,1,0,0,214,1,0,0,8,2,0,0,159,2,0,0,
    85,4,0,0,173,4,0,0,198,4,0,0,6,0,0,0,1,0,0,0,3,0,0,0,21,0,0,0);

  begin with Image do begin
    Name := 'LPcm6329'; Path := Name+'.pas';
    Pool := 166; Procs := 13; Code := Procs;
    Multi := 2; Extra := 22;
    Globals := 17; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 45;
    Imports[2].Target := 36;
    Imports[3].Target := 46;
    Imports[4].Target := 70;
    Imports[5].Target := 0;
    Imports[6].Target := 58;
    Imports[7].Target := 50;
    Imports[8].Target := 56;
  end end;

procedure Run84(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B52, B60, B63;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      52: goto B52;
      60: goto B60;
      63: goto B63;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    begin D.Step(60); goto B60 end;
  B60:
    PC := 63;
    D.Invoke(D.Target(7),31);
    Exit;
  B63:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B64, B74, B77, B80, B84, B90, B97, B120;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      64: goto B64;
      74: goto B74;
      77: goto B77;
      80: goto B80;
      84: goto B84;
      90: goto B90;
      97: goto B97;
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(1);
    v1 := D.Pool()+10;
    D.ResultWord(v1);
    D.ResultWord(33);
    D.ResultWord(33);
    PC := 74;
    D.Enter(1,D.Frame^);
    Exit;
  B74:
    v1 := D.ExternalWord(D.Target(7),8);
    D.ResultWord(v1);
    begin D.Step(77); goto B77 end;
  B77:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(84); goto B84 end else begin D.Step(80); goto B80 end;
  B80:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B84:
    D.Words[D.Global(5)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.ResultWord(0);
    begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+5)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+9)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+10)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+11)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 12;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := 0;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(9);
    begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+3)] := v1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(9);
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+12)] := 1;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+13)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+14)] := 45;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+15)] := 124;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Check(Int64(v9)+16);
    D.Bytes[D.ByteIndex(v10,0)] := Byte(43);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Check(Int64(v11)+16);
    D.Bytes[D.ByteIndex(v12,1)] := Byte(43);
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Check(Int64(v13)+16);
    D.Bytes[D.ByteIndex(v14,2)] := Byte(43);
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Check(Int64(v15)+16);
    v17 := LongInt(Int64(v16) + (1));
    D.Bytes[D.ByteIndex(v17,0)] := Byte(43);
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Check(Int64(v18)+16);
    v20 := LongInt(Int64(v19) + (1));
    D.Bytes[D.ByteIndex(v20,1)] := Byte(43);
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Check(Int64(v21)+16);
    v23 := LongInt(Int64(v22) + (1));
    D.Bytes[D.ByteIndex(v23,2)] := Byte(43);
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := D.Check(Int64(v24)+16);
    v26 := LongInt(Int64(v25) + (2));
    D.Bytes[D.ByteIndex(v26,0)] := Byte(43);
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := D.Check(Int64(v27)+16);
    v29 := LongInt(Int64(v28) + (2));
    D.Bytes[D.ByteIndex(v29,1)] := Byte(43);
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Check(Int64(v30)+16);
    v32 := LongInt(Int64(v31) + (2));
    D.Bytes[D.ByteIndex(v32,2)] := Byte(43);
    v33 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v33)+19)] := 6;
    D.Words[D.Global(4)] := 5;
    v34 := D.Words[D.Check(D.Frame^+4)];
    v35 := D.Pool()+3;
    v36 := D.Words[D.Global(4)];
    if (v36<0) or (v36>6) then D.Trap('range');
    v37 := D.Words[D.Check(Int64(v35)+(v36))];
    D.Words[D.Check(Int64(v34)+20)] := v37;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B232, B240, B245, B251, B261, B265, B269, B271, B276, B280, B283, B288, B293, B302, B307, B308, B324;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      232: goto B232;
      240: goto B240;
      245: goto B245;
      251: goto B251;
      261: goto B261;
      265: goto B265;
      269: goto B269;
      271: goto B271;
      276: goto B276;
      280: goto B280;
      283: goto B283;
      288: goto B288;
      293: goto B293;
      302: goto B302;
      307: goto B307;
      308: goto B308;
      324: goto B324;
    else D.Trap('invalid continuation') end;
  B232:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(288); goto B288 end else begin D.Step(251); goto B251 end;
  B251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(280); goto B280 end end else begin D.Step(261); goto B261 end;
  B261:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(269); goto B269 end end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 127);
    D.ResultWord(v2);
    begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(280); goto B280 end end else begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(283); goto B283 end else begin D.Step(276); goto B276 end;
  B276:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 128);
    D.ResultWord(v2);
    begin D.Step(280); goto B280 end;
  B280:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(288); goto B288 end else begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(245); goto B245 end;
  B288:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(302); goto B302 end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 302;
    D.Invoke(D.Target(7),33);
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(308); goto B308 end else begin D.Step(307); goto B307 end;
  B307:
    D.ReturnFrame();
    Exit;
  B308:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := v3 and (1);
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v5,2)] := Byte(v6);
    v7 := D.Words[D.Global(6)];
    D.ResultWord(v7);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 324;
    D.Enter(1,D.Frame^);
    Exit;
  B324:
    begin D.Step(245); goto B245 end;
  end;
  procedure Routine5;
  label B326, B335, B339, B342;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      326: goto B326;
      335: goto B335;
      339: goto B339;
      342: goto B342;
    else D.Trap('invalid continuation') end;
  B326:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 335;
    D.Enter(4,D.Frame^);
    Exit;
  B335:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(342); goto B342 end else begin D.Step(339); goto B339 end;
  B339:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(342); goto B342 end;
  B342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B343, B364, B366, B371, B384, B389, B394, B396, B406, B413, B425, B427, B434, B446, B448, B455, B467, B469;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      343: goto B343;
      364: goto B364;
      366: goto B366;
      371: goto B371;
      384: goto B384;
      389: goto B389;
      394: goto B394;
      396: goto B396;
      406: goto B406;
      413: goto B413;
      425: goto B425;
      427: goto B427;
      434: goto B434;
      446: goto B446;
      448: goto B448;
      455: goto B455;
      467: goto B467;
      469: goto B469;
    else D.Trap('invalid continuation') end;
  B343:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := D.Pool()+3;
    v6 := D.Words[D.Global(4)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v4 <> v7);
    if v8=0 then begin D.Step(406); goto B406 end else begin D.Step(364); goto B364 end;
  B364:
    D.Words[D.Global(4)] := 0;
    begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 <= 6);
    if v2=0 then begin D.Step(389); goto B389 end else begin D.Step(371); goto B371 end;
  B371:
    v1 := D.Pool()+3;
    v2 := D.Words[D.Global(4)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(389); goto B389 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(366); goto B366 end;
  B389:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 6);
    if v2=0 then begin D.Step(396); goto B396 end else begin D.Step(394); goto B394 end;
  B394:
    D.Words[D.Global(4)] := 5;
    begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+3;
    v3 := D.Words[D.Global(4)];
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+20)] := v4;
    begin D.Step(406); goto B406 end;
  B406:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(427); goto B427 end else begin D.Step(413); goto B413 end;
  B413:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 425;
    D.Enter(5,v4);
    Exit;
  B425:
    D.Release(1);
    begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(448); goto B448 end else begin D.Step(434); goto B434 end;
  B434:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 446;
    D.Enter(5,v4);
    Exit;
  B446:
    D.Release(1);
    begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(469); goto B469 end else begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(34);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 467;
    D.Enter(5,v4);
    Exit;
  B467:
    D.Release(1);
    begin D.Step(469); goto B469 end;
  B469:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B470, B477, B482, B488, B495, B499, B503, B514, B518;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      470: goto B470;
      477: goto B477;
      482: goto B482;
      488: goto B488;
      495: goto B495;
      499: goto B499;
      503: goto B503;
      514: goto B514;
      518: goto B518;
    else D.Trap('invalid continuation') end;
  B470:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(518); goto B518 end else begin D.Step(482); goto B482 end;
  B482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(495); goto B495 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(255);
    begin D.Step(499); goto B499 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(v2);
    begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 503;
    D.Enter(1,D.Frame^);
    Exit;
  B503:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],255);
    v2 := D.ExternalWord(D.Target(7),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(477); goto B477 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B518:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B520, B533, B541, B545, B549, B554, B560, B563, B569, B572, B574, B580, B582, B588, B590, B596, B598, B604, B606, B612, B614, B620, B622, B628, B630, B636, B638, B644, B646, B652, B654, B660, B662, B666;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      520: goto B520;
      533: goto B533;
      541: goto B541;
      545: goto B545;
      549: goto B549;
      554: goto B554;
      560: goto B560;
      563: goto B563;
      569: goto B569;
      572: goto B572;
      574: goto B574;
      580: goto B580;
      582: goto B582;
      588: goto B588;
      590: goto B590;
      596: goto B596;
      598: goto B598;
      604: goto B604;
      606: goto B606;
      612: goto B612;
      614: goto B614;
      620: goto B620;
      622: goto B622;
      628: goto B628;
      630: goto B630;
      636: goto B636;
      638: goto B638;
      644: goto B644;
      646: goto B646;
      652: goto B652;
      654: goto B654;
      660: goto B660;
      662: goto B662;
      666: goto B666;
    else D.Trap('invalid continuation') end;
  B520:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+39;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Pool()+19;
    D.ResultWord(v3);
    D.ResultWord(9);
    D.ResultWord(9);
    PC := 533;
    D.Enter(1,D.Frame^);
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(7),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(545); goto B545 end else begin D.Step(541); goto B541 end;
  B541:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B545:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(563); goto B563 end else begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 7);
    if v2=0 then begin D.Step(563); goto B563 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(563); goto B563 end else begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=11));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(662); goto B662 end else begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B572:
    begin D.Step(666); goto B666 end;
  B574:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 580;
    D.Enter(1,D.Frame^);
    Exit;
  B580:
    begin D.Step(666); goto B666 end;
  B582:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 588;
    D.Enter(1,D.Frame^);
    Exit;
  B588:
    begin D.Step(666); goto B666 end;
  B590:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 596;
    D.Enter(1,D.Frame^);
    Exit;
  B596:
    begin D.Step(666); goto B666 end;
  B598:
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 604;
    D.Enter(1,D.Frame^);
    Exit;
  B604:
    begin D.Step(666); goto B666 end;
  B606:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 612;
    D.Enter(1,D.Frame^);
    Exit;
  B612:
    begin D.Step(666); goto B666 end;
  B614:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 620;
    D.Enter(1,D.Frame^);
    Exit;
  B620:
    begin D.Step(666); goto B666 end;
  B622:
    v1 := D.Pool()+31;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(6);
    PC := 628;
    D.Enter(1,D.Frame^);
    Exit;
  B628:
    begin D.Step(666); goto B666 end;
  B630:
    v1 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 636;
    D.Enter(1,D.Frame^);
    Exit;
  B636:
    begin D.Step(666); goto B666 end;
  B638:
    v1 := D.Pool()+34;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 644;
    D.Enter(1,D.Frame^);
    Exit;
  B644:
    begin D.Step(666); goto B666 end;
  B646:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 652;
    D.Enter(1,D.Frame^);
    Exit;
  B652:
    begin D.Step(666); goto B666 end;
  B654:
    v1 := D.Pool()+37;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 660;
    D.Enter(1,D.Frame^);
    Exit;
  B660:
    begin D.Step(666); goto B666 end;
  B662:
    v1 := D.Argument();
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B666:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B671, B684, B686, B694, B696, B707, B723, B728, B735, B737, B743, B749, B753, B759;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      671: goto B671;
      684: goto B684;
      686: goto B686;
      694: goto B694;
      696: goto B696;
      707: goto B707;
      723: goto B723;
      728: goto B728;
      735: goto B735;
      737: goto B737;
      743: goto B743;
      749: goto B749;
      753: goto B753;
      759: goto B759;
    else D.Trap('invalid continuation') end;
  B671:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(686); goto B686 end else begin D.Step(684); goto B684 end;
  B684:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B686:
    D.Words[D.Check(D.Frame^+6)] := 64;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(64 > v1);
    if v2=0 then begin D.Step(696); goto B696 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(696); goto B696 end;
  B696:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(723); goto B723 end else begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(707); goto B707 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(759); goto B759 end else begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(737); goto B737 end else begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(737); goto B737 end;
  B737:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 743;
    D.Enter(3,D.Frame^);
    Exit;
  B743:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(753); goto B753 end else begin D.Step(749); goto B749 end;
  B749:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B753:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(723); goto B723 end;
  B759:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B761, B785, B791, B798, B804, B817, B820, B825, B828, B837, B838, B839, B844, B847, B853, B855, B858, B864, B868, B870, B872, B878, B884, B886, B892, B894, B900, B906, B908, B914, B920, B922, B928, B933, B939, B945, B947, B953, B955, B961, B967, B969, B975, B977, B980, B983, B986, B989, B992, B997, B1000, B1002, B1005, B1019, B1021, B1022, B1025, B1029, B1030, B1034, B1035, B1038, B1041, B1047, B1049, B1055, B1057, B1063, B1065, B1071, B1073, B1079, B1081, B1084, B1085, B1088, B1091, B1094, B1095, B1098, B1103, B1105;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      761: goto B761;
      785: goto B785;
      791: goto B791;
      798: goto B798;
      804: goto B804;
      817: goto B817;
      820: goto B820;
      825: goto B825;
      828: goto B828;
      837: goto B837;
      838: goto B838;
      839: goto B839;
      844: goto B844;
      847: goto B847;
      853: goto B853;
      855: goto B855;
      858: goto B858;
      864: goto B864;
      868: goto B868;
      870: goto B870;
      872: goto B872;
      878: goto B878;
      884: goto B884;
      886: goto B886;
      892: goto B892;
      894: goto B894;
      900: goto B900;
      906: goto B906;
      908: goto B908;
      914: goto B914;
      920: goto B920;
      922: goto B922;
      928: goto B928;
      933: goto B933;
      939: goto B939;
      945: goto B945;
      947: goto B947;
      953: goto B953;
      955: goto B955;
      961: goto B961;
      967: goto B967;
      969: goto B969;
      975: goto B975;
      977: goto B977;
      980: goto B980;
      983: goto B983;
      986: goto B986;
      989: goto B989;
      992: goto B992;
      997: goto B997;
      1000: goto B1000;
      1002: goto B1002;
      1005: goto B1005;
      1019: goto B1019;
      1021: goto B1021;
      1022: goto B1022;
      1025: goto B1025;
      1029: goto B1029;
      1030: goto B1030;
      1034: goto B1034;
      1035: goto B1035;
      1038: goto B1038;
      1041: goto B1041;
      1047: goto B1047;
      1049: goto B1049;
      1055: goto B1055;
      1057: goto B1057;
      1063: goto B1063;
      1065: goto B1065;
      1071: goto B1071;
      1073: goto B1073;
      1079: goto B1079;
      1081: goto B1081;
      1084: goto B1084;
      1085: goto B1085;
      1088: goto B1088;
      1091: goto B1091;
      1094: goto B1094;
      1095: goto B1095;
      1098: goto B1098;
      1103: goto B1103;
      1105: goto B1105;
    else D.Trap('invalid continuation') end;
  B761:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+64;
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(791); goto B791 end else begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(804); goto B804 end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(804); goto B804 end;
  B804:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=78));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1094); goto B1094 end else begin D.Step(817); goto B817 end;
  B817:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(828); goto B828 end else begin D.Step(825); goto B825 end;
  B825:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B828:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B837:
    PC := 838;
    D.Enter(2,D.Frame^);
    Exit;
  B838:
    D.ReturnFrame();
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(847); goto B847 end else begin D.Step(844); goto B844 end;
  B844:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B847:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(v1);
    PC := 853;
    D.Enter(6,D.Frame^);
    Exit;
  B853:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B855:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(894); goto B894 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 > 7);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(868); goto B868 end end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (1);
    D.ResultWord(v3);
    begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Argument();
    if v1=0 then begin D.Step(872); goto B872 end else begin D.Step(870); goto B870 end;
  B870:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B872:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin D.Step(886); goto B886 end else begin D.Step(878); goto B878 end;
  B878:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 884;
    D.Enter(1,D.Frame^);
    Exit;
  B884:
    begin D.Step(928); goto B928 end;
  B886:
    v1 := D.Pool()+52;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 892;
    D.Enter(1,D.Frame^);
    Exit;
  B892:
    begin D.Step(928); goto B928 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 8);
    if v3=0 then begin D.Step(908); goto B908 end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (1);
    if v3=0 then begin D.Step(908); goto B908 end else begin D.Step(906); goto B906 end;
  B906:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B908:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 4);
    if v3=0 then begin D.Step(922); goto B922 end else begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Pool()+53;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 920;
    D.Enter(1,D.Frame^);
    Exit;
  B920:
    begin D.Step(928); goto B928 end;
  B922:
    v1 := D.Pool()+54;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 928;
    D.Enter(1,D.Frame^);
    Exit;
  B928:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(1098); goto B1098 end;
  B933:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=0 then begin D.Step(947); goto B947 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Pool()+55;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 945;
    D.Enter(1,D.Frame^);
    Exit;
  B945:
    begin D.Step(1098); goto B1098 end;
  B947:
    v1 := D.Pool()+56;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 953;
    D.Enter(1,D.Frame^);
    Exit;
  B953:
    begin D.Step(1098); goto B1098 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=0 then begin D.Step(969); goto B969 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Pool()+57;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 967;
    D.Enter(1,D.Frame^);
    Exit;
  B967:
    begin D.Step(1098); goto B1098 end;
  B969:
    v1 := D.Pool()+58;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 975;
    D.Enter(1,D.Frame^);
    Exit;
  B975:
    begin D.Step(1098); goto B1098 end;
  B977:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B980:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B983:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B986:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B989:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B992:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1000); goto B1000 end end else begin D.Step(997); goto B997 end;
  B997:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 6);
    D.ResultWord(v2);
    begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1005); goto B1005 end else begin D.Step(1002); goto B1002 end;
  B1002:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Pool()+3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v2)+20)] := v5;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1019:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 1021;
    D.Enter(8,D.Frame^);
    Exit;
  B1021:
    D.ReturnFrame();
    Exit;
  B1022:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(106);
    PC := 1029;
    D.Enter(7,D.Frame^);
    Exit;
  B1029:
    D.ReturnFrame();
    Exit;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(74);
    PC := 1034;
    D.Enter(7,D.Frame^);
    Exit;
  B1034:
    D.ReturnFrame();
    Exit;
  B1035:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1038:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1041:
    v1 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1047;
    D.Enter(1,D.Frame^);
    Exit;
  B1047:
    begin D.Step(1098); goto B1098 end;
  B1049:
    v1 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1055;
    D.Enter(1,D.Frame^);
    Exit;
  B1055:
    begin D.Step(1098); goto B1098 end;
  B1057:
    v1 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1063;
    D.Enter(1,D.Frame^);
    Exit;
  B1063:
    begin D.Step(1098); goto B1098 end;
  B1065:
    v1 := D.Pool()+62;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 1071;
    D.Enter(1,D.Frame^);
    Exit;
  B1071:
    begin D.Step(1098); goto B1098 end;
  B1073:
    v1 := D.Pool()+63;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 1079;
    D.Enter(1,D.Frame^);
    Exit;
  B1079:
    begin D.Step(1098); goto B1098 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1084;
    D.Enter(9,D.Frame^);
    Exit;
  B1084:
    D.ReturnFrame();
    Exit;
  B1085:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1088:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1091:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1094:
    v1 := D.Argument();
    begin D.Step(1095); goto B1095 end;
  B1095:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1098:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(1105); goto B1105 end else begin D.Step(1103); goto B1103 end;
  B1103:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1105:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1109, B1141, B1144, B1145, B1162, B1165, B1183, B1189, B1195, B1196;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1109: goto B1109;
      1141: goto B1141;
      1144: goto B1144;
      1145: goto B1145;
      1162: goto B1162;
      1165: goto B1165;
      1183: goto B1183;
      1189: goto B1189;
      1195: goto B1195;
      1196: goto B1196;
    else D.Trap('invalid continuation') end;
  B1109:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+143;
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(Int64(v5)+2)] := 0;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := v7 and (255);
    v9 := Ord((v8>=0) and (v8<=7));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(1195); goto B1195 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1144:
    D.ReturnFrame();
    Exit;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1162;
    D.Enter(4,D.Frame^);
    Exit;
  B1162:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := D.Words[D.Check(Int64(v13)+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 1183;
    D.Enter(3,D.Frame^);
    Exit;
  B1183:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1196); goto B1196 end else begin D.Step(1189); goto B1189 end;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1195:
    v1 := D.Argument();
    begin D.Step(1196); goto B1196 end;
  B1196:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1197, B1215, B1221;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1197: goto B1197;
      1215: goto B1215;
      1221: goto B1221;
    else D.Trap('invalid continuation') end;
  B1197:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1215;
    D.Invoke(D.Target(2),34);
    Exit;
  B1215:
    v1 := D.Argument();
    v2 := D.Global(2);
    D.ResultWord(v2);
    PC := 1221;
    D.Invoke(D.Target(7),3);
    Exit;
  B1221:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1222, B1234, B1240, B1244, B1265, B1271, B1273, B1285;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1222: goto B1222;
      1234: goto B1234;
      1240: goto B1240;
      1244: goto B1244;
      1265: goto B1265;
      1271: goto B1271;
      1273: goto B1273;
      1285: goto B1285;
    else D.Trap('invalid continuation') end;
  B1222:
    D.SaveValues();
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+151;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1234;
    D.Invoke(D.Target(7),1);
    Exit;
  B1234:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1240); goto B1240 end;
  B1240:
    v1 := D.ExternalWord(D.Target(7),9);
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1244:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+152;
    v5 := D.Token(0,10);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 1265;
    D.Invoke(D.Target(2),33);
    Exit;
  B1265:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(1273); goto B1273 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=71 then D.Finished^ := True
    else if v1=77 then D.Trap('HALT '+IntToStr(D.Argument()))
    else D.Trap('TRAP '+IntToStr(v1));
    Exit;
  B1273:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1285;
    D.Invoke(D.Target(6),4);
    Exit;
  B1285:
    D.Words[D.Global(4)] := 5;
    v1 := D.Words[D.Global(6)];
    v2 := D.Pool()+153;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1294, B1303, B1314, B1318, B1334, B1345, B1349, B1355, B1386, B1389, B1392, B1397;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1294: goto B1294;
      1303: goto B1303;
      1314: goto B1314;
      1318: goto B1318;
      1334: goto B1334;
      1345: goto B1345;
      1349: goto B1349;
      1355: goto B1355;
      1386: goto B1386;
      1389: goto B1389;
      1392: goto B1392;
      1397: goto B1397;
    else D.Trap('invalid continuation') end;
  B1294:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1303); goto B1303 end;
  B1303:
    v1 := D.Pool()+154;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1314;
    D.Invoke(D.Target(9),5);
    Exit;
  B1314:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1318:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 7);
    if v6=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Pool()+160;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1345;
    D.Invoke(D.Target(9),5);
    Exit;
  B1345:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1349:
    v1 := D.Token(0,11);
    D.ResultWord(v1);
    PC := 1355;
    D.Invoke(D.Target(6),6);
    Exit;
  B1355:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(8),2);
    v8 := D.ExternalWord(D.Target(8),3);
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := LongInt(Int64(1) + (1));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1386;
    D.Enter(12,D.Frame^);
    Exit;
  B1386:
    PC := 1389;
    D.Invoke(D.Target(6),8);
    Exit;
  B1389:
    PC := 1392;
    D.Invoke(D.Target(4),1);
    Exit;
  B1392:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1397;
    D.Invoke(D.Target(4),9);
    Exit;
  B1397:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    52..63: Routine1;
    64..120: Routine2;
    232..324: Routine3;
    326..342: Routine5;
    343..469: Routine6;
    470..518: Routine7;
    520..666: Routine8;
    671..759: Routine9;
    761..1105: Routine4;
    1109..1196: Routine10;
    1197..1221: Routine11;
    1222..1285: Routine12;
    1294..1397: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
