unit ExAot251_LPlx800;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from adds/LPlx800.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init251(var Image: TCodeModule);
procedure Run251(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init251(var Image: TCodeModule);
  const DataBytes: array[0..719] of Byte = (
    76,80,108,120,56,48,48,0,60,0,0,0,120,0,0,0,120,0,0,0,240,0,0,0,80,0,0,0,72,0,0,0,
    90,0,0,0,225,226,247,231,228,229,246,250,233,234,235,236,237,238,239,240,242,243,244,245,230,232,227,254,251,253,255,249,
    248,252,224,241,193,194,215,199,196,197,214,218,201,202,203,204,205,206,207,208,210,211,212,213,198,200,195,222,219,221,223,217,
    216,220,192,209,0,0,0,0,27,64,24,27,67,200,27,79,27,115,0,27,57,27,65,12,27,82,0,27,54,27,72,27,
    70,27,53,27,120,0,18,20,27,84,27,45,0,27,87,48,27,77,0,0,27,74,0,0,27,120,0,0,27,120,1,27,
    107,0,0,0,27,120,1,27,107,1,0,0,27,84,0,0,27,84,27,83,1,0,0,0,27,84,27,83,0,0,0,0,
    18,0,0,0,15,0,0,0,27,77,0,0,27,80,0,0,27,53,0,0,27,52,0,0,27,70,0,0,27,69,0,0,
    13,27,74,24,0,0,0,0,27,45,1,0,27,45,0,0,27,87,1,0,27,87,0,0,27,74,9,0,10,13,0,0,
    12,0,0,0,117,4,0,0,134,4,0,0,137,4,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,153,4,0,0,190,4,0,0,212,4,0,0,234,4,0,0,240,4,0,0,246,4,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,253,4,0,0,
    3,5,0,0,9,5,0,0,36,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,42,5,0,0,45,5,0,0,48,5,0,0,51,5,0,0,54,5,0,0,57,5,0,0,60,5,0,0,
    68,5,0,0,68,5,0,0,76,5,0,0,84,5,0,0,88,5,0,0,39,5,0,0,123,5,0,0,126,5,0,0,
    231,5,0,0,231,5,0,0,231,5,0,0,231,5,0,0,200,5,0,0,231,5,0,0,231,5,0,0,180,5,0,0,
    119,0,0,0,0,0,0,0,27,42,0,0,0,0,0,0,161,6,0,0,64,0,0,0,76,0,0,0,3,1,0,0,
    55,1,0,0,110,1,0,0,36,2,0,0,118,2,0,0,237,2,0,0,208,2,0,0,58,4,0,0,170,3,0,0,
    187,3,0,0,144,5,0,0,232,5,0,0,1,6,0,0,13,0,0,0,0,1,0,0,5,0,0,0,21,0,0,0,
    3,0,0,0,2,0,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'LPlx800'; Path := Name+'.pas';
    Pool := 156; Procs := 16; Code := Procs;
    Multi := 4; Extra := 343;
    Globals := 25; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 45;
    Imports[1].Target := 35;
    Imports[2].Target := 55;
    Imports[3].Target := 36;
    Imports[4].Target := 46;
    Imports[5].Target := 70;
    Imports[6].Target := 0;
    Imports[7].Target := 58;
    Imports[8].Target := 50;
    Imports[9].Target := 56;
  end end;

procedure Run251(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B64, B72, B75;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      64: goto B64;
      72: goto B72;
      75: goto B75;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    begin D.Step(72); goto B72 end;
  B72:
    PC := 75;
    D.Invoke(D.Target(7),31);
    Exit;
  B75:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B76, B80, B82, B90, B96, B100, B107, B119, B120, B240;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      76: goto B76;
      80: goto B80;
      82: goto B82;
      90: goto B90;
      96: goto B96;
      100: goto B100;
      107: goto B107;
      119: goto B119;
      120: goto B120;
      240: goto B240;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    begin D.Step(80); goto B80 end;
  B80:
    v1 := D.Argument();
    if v1=0 then begin D.Step(100); goto B100 end else begin D.Step(82); goto B82 end;
  B82:
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(42);
    D.ResultWord(42);
    PC := 90;
    D.Enter(1,D.Frame^);
    Exit;
  B90:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(100); goto B100 end else begin D.Step(96); goto B96 end;
  B96:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B100:
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    D.ResultWord(0);
    begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 0;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(0);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+6)] := v1;
    begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+9)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+10)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+11)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+0)] := 2;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+1)] := 144;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+3)] := 9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := -(9);
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+12)] := 1;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+13)] := 0;
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+14)] := 164;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v15)+15)] := 165;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Check(Int64(v16)+16);
    D.Bytes[D.ByteIndex(v17,0)] := Byte(160);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Check(Int64(v18)+16);
    D.Bytes[D.ByteIndex(v19,1)] := Byte(166);
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Check(Int64(v20)+16);
    D.Bytes[D.ByteIndex(v21,2)] := Byte(161);
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Check(Int64(v22)+16);
    v24 := LongInt(Int64(v23) + (1));
    D.Bytes[D.ByteIndex(v24,0)] := Byte(169);
    v25 := D.Words[D.Check(D.Frame^+5)];
    v26 := D.Check(Int64(v25)+16);
    v27 := LongInt(Int64(v26) + (1));
    D.Bytes[D.ByteIndex(v27,1)] := Byte(170);
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := D.Check(Int64(v28)+16);
    v30 := LongInt(Int64(v29) + (1));
    D.Bytes[D.ByteIndex(v30,2)] := Byte(167);
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Check(Int64(v31)+16);
    v33 := LongInt(Int64(v32) + (2));
    D.Bytes[D.ByteIndex(v33,0)] := Byte(163);
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Check(Int64(v34)+16);
    v36 := LongInt(Int64(v35) + (2));
    D.Bytes[D.ByteIndex(v36,1)] := Byte(168);
    v37 := D.Words[D.Check(D.Frame^+5)];
    v38 := D.Check(Int64(v37)+16);
    v39 := LongInt(Int64(v38) + (2));
    D.ResultWord(v39);
    D.ResultWord(2);
    D.ResultWord(162);
    begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Argument();
    D.Bytes[D.ByteIndex(v3,v2)] := Byte(v1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+19)] := 6;
    D.Words[D.Global(6)] := 5;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Pool()+2;
    v7 := D.Words[D.Global(6)];
    if (v7<0) or (v7>6) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v5)+20)] := v8;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B259, B279, B303, B310;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      259: goto B259;
      279: goto B279;
      303: goto B303;
      310: goto B310;
    else D.Trap('invalid continuation') end;
  B259:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := Ord(v5 <= v9);
    if v10=0 then begin D.Step(303); goto B303 end else begin D.Step(279); goto B279 end;
  B279:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v4,v8)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v9);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(279); goto B279 end else begin D.Step(303); goto B303 end;
  B303:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 310;
    D.Invoke(D.Target(7),33);
    Exit;
  B310:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B311, B323, B328, B334, B341, B345, B349, B360, B363, B364;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      311: goto B311;
      323: goto B323;
      328: goto B328;
      334: goto B334;
      341: goto B341;
      345: goto B345;
      349: goto B349;
      360: goto B360;
      363: goto B363;
      364: goto B364;
    else D.Trap('invalid continuation') end;
  B311:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+37;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(364); goto B364 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(341); goto B341 end else begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(255);
    begin D.Step(345); goto B345 end;
  B341:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,2)] := Byte(v2);
    begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 349;
    D.Enter(1,D.Frame^);
    Exit;
  B349:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],255);
    v2 := D.ExternalWord(D.Target(7),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(323); goto B323 end else begin D.Step(360); goto B360 end;
  B360:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    begin D.Step(363); goto B363 end;
  B363:
    D.ReturnFrame();
    Exit;
  B364:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B366, B373, B378, B384, B386, B392, B398, B400, B406, B409, B414, B418, B424, B426, B431, B437, B439, B445, B447, B452, B456, B462, B464, B470, B472, B477, B481, B487, B489, B495, B497, B502, B506, B512, B514, B520, B522, B527, B531, B537, B539, B545, B547;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      366: goto B366;
      373: goto B373;
      378: goto B378;
      384: goto B384;
      386: goto B386;
      392: goto B392;
      398: goto B398;
      400: goto B400;
      406: goto B406;
      409: goto B409;
      414: goto B414;
      418: goto B418;
      424: goto B424;
      426: goto B426;
      431: goto B431;
      437: goto B437;
      439: goto B439;
      445: goto B445;
      447: goto B447;
      452: goto B452;
      456: goto B456;
      462: goto B462;
      464: goto B464;
      470: goto B470;
      472: goto B472;
      477: goto B477;
      481: goto B481;
      487: goto B487;
      489: goto B489;
      495: goto B495;
      497: goto B497;
      502: goto B502;
      506: goto B506;
      512: goto B512;
      514: goto B514;
      520: goto B520;
      522: goto B522;
      527: goto B527;
      531: goto B531;
      537: goto B537;
      539: goto B539;
      545: goto B545;
      547: goto B547;
    else D.Trap('invalid continuation') end;
  B366:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(409); goto B409 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(386); goto B386 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Pool()+38;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 384;
    D.Enter(1,D.Frame^);
    Exit;
  B384:
    begin D.Step(406); goto B406 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(400); goto B400 end else begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(6);
    PC := 398;
    D.Enter(1,D.Frame^);
    Exit;
  B398:
    begin D.Step(406); goto B406 end;
  B400:
    v1 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(6);
    PC := 406;
    D.Enter(1,D.Frame^);
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Global(7)] := v1;
    begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(447); goto B447 end else begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(426); goto B426 end else begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Pool()+43;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 424;
    D.Enter(1,D.Frame^);
    Exit;
  B424:
    begin D.Step(445); goto B445 end;
  B426:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(439); goto B439 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Pool()+44;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 437;
    D.Enter(1,D.Frame^);
    Exit;
  B437:
    begin D.Step(445); goto B445 end;
  B439:
    v1 := D.Pool()+46;
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 445;
    D.Enter(1,D.Frame^);
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(8)] := v1;
    begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(9)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(472); goto B472 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(464); goto B464 end else begin D.Step(456); goto B456 end;
  B456:
    v1 := D.Pool()+48;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 462;
    D.Enter(1,D.Frame^);
    Exit;
  B462:
    begin D.Step(470); goto B470 end;
  B464:
    v1 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 470;
    D.Enter(1,D.Frame^);
    Exit;
  B470:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(497); goto B497 end else begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(489); goto B489 end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Pool()+50;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 487;
    D.Enter(1,D.Frame^);
    Exit;
  B487:
    begin D.Step(495); goto B495 end;
  B489:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 495;
    D.Enter(1,D.Frame^);
    Exit;
  B495:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(10)] := v1;
    begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(522); goto B522 end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(514); goto B514 end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Pool()+52;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 512;
    D.Enter(1,D.Frame^);
    Exit;
  B512:
    begin D.Step(520); goto B520 end;
  B514:
    v1 := D.Pool()+53;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 520;
    D.Enter(1,D.Frame^);
    Exit;
  B520:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(11)] := v1;
    begin D.Step(522); goto B522 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(547); goto B547 end else begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(539); goto B539 end else begin D.Step(531); goto B531 end;
  B531:
    v1 := D.Pool()+54;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 537;
    D.Enter(1,D.Frame^);
    Exit;
  B537:
    begin D.Step(545); goto B545 end;
  B539:
    v1 := D.Pool()+55;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 545;
    D.Enter(1,D.Frame^);
    Exit;
  B545:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v1;
    begin D.Step(547); goto B547 end;
  B547:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B548, B556, B560, B562, B565, B616, B618, B626;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      548: goto B548;
      556: goto B556;
      560: goto B560;
      562: goto B562;
      565: goto B565;
      616: goto B616;
      618: goto B618;
      626: goto B626;
    else D.Trap('invalid continuation') end;
  B548:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(560); goto B560 end end else begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 143);
    D.ResultWord(v2);
    begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Argument();
    if v1=0 then begin D.Step(565); goto B565 end else begin D.Step(562); goto B562 end;
  B562:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B565:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (1);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := v6 and (1);
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := v9 and (1);
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := SarLongInt(v11,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v12;
    v13 := v12 and (1);
    D.Words[D.Check(D.Frame^+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := SarLongInt(v14,1 and 31);
    D.Words[D.Check(D.Frame^+4)] := v15;
    v16 := KronosDivide(v15,3,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := KronosDivide(v17,3,kdDiv);
    D.Words[D.Check(D.Frame^+4)] := v18;
    v19 := KronosDivide(v18,3,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v19;
    v20 := D.Words[D.Global(5)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    if v21=0 then begin D.Step(618); goto B618 end else begin D.Step(616); goto B616 end;
  B616:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(618); goto B618 end;
  B618:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 626;
    D.Enter(5,D.Frame^);
    Exit;
  B626:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B630, B643, B645, B653, B655, B666, B682, B687, B694, B696, B702, B708, B712, B718;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      630: goto B630;
      643: goto B643;
      645: goto B645;
      653: goto B653;
      655: goto B655;
      666: goto B666;
      682: goto B682;
      687: goto B687;
      694: goto B694;
      696: goto B696;
      702: goto B702;
      708: goto B708;
      712: goto B712;
      718: goto B718;
    else D.Trap('invalid continuation') end;
  B630:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(645); goto B645 end else begin D.Step(643); goto B643 end;
  B643:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B645:
    D.Words[D.Check(D.Frame^+6)] := 64;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(64 > v1);
    if v2=0 then begin D.Step(655); goto B655 end else begin D.Step(653); goto B653 end;
  B653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(655); goto B655 end;
  B655:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(682); goto B682 end else begin D.Step(666); goto B666 end;
  B666:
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
    if v7=0 then begin D.Step(666); goto B666 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(718); goto B718 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(696); goto B696 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 702;
    D.Enter(3,D.Frame^);
    Exit;
  B702:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(712); goto B712 end else begin D.Step(708); goto B708 end;
  B708:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B712:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(682); goto B682 end;
  B718:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B720, B742, B748;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      720: goto B720;
      742: goto B742;
      748: goto B748;
    else D.Trap('invalid continuation') end;
  B720:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(6)];
    D.Bytes[D.ByteIndex(v2,2)] := Byte(v3);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 and (255);
    D.Bytes[D.ByteIndex(v4,3)] := Byte(v6);
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := SarLongInt(v8,8 and 31);
    D.Bytes[D.ByteIndex(v7,4)] := Byte(v9);
    v10 := D.Words[D.Global(3)];
    D.ResultWord(v10);
    D.ResultWord(6);
    D.ResultWord(5);
    PC := 742;
    D.Enter(1,D.Frame^);
    Exit;
  B742:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    D.ResultWord(v2);
    PC := 748;
    D.Enter(1,D.Frame^);
    Exit;
  B748:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B749, B757, B762, B767, B770, B772, B775, B786, B788, B793, B796, B802, B810, B812, B819, B823, B831, B837, B842, B857, B868, B875, B892, B899, B904, B908, B918, B923, B928, B930, B936;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      749: goto B749;
      757: goto B757;
      762: goto B762;
      767: goto B767;
      770: goto B770;
      772: goto B772;
      775: goto B775;
      786: goto B786;
      788: goto B788;
      793: goto B793;
      796: goto B796;
      802: goto B802;
      810: goto B810;
      812: goto B812;
      819: goto B819;
      823: goto B823;
      831: goto B831;
      837: goto B837;
      842: goto B842;
      857: goto B857;
      868: goto B868;
      875: goto B875;
      892: goto B892;
      899: goto B899;
      904: goto B904;
      908: goto B908;
      918: goto B918;
      923: goto B923;
      928: goto B928;
      930: goto B930;
      936: goto B936;
    else D.Trap('invalid continuation') end;
  B749:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(770); goto B770 end end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(770); goto B770 end end else begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(770); goto B770 end end else begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(770); goto B770 end;
  B770:
    v1 := D.Argument();
    if v1=0 then begin D.Step(775); goto B775 end else begin D.Step(772); goto B772 end;
  B772:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B775:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.Words[D.Check(D.Frame^+13)] := 0;
    v2 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) * (3));
    D.ResultWord(v4);
    PC := 786;
    D.Enter(4,D.Frame^);
    Exit;
  B786:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(936); goto B936 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(802); goto B802 end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Pool()+56;
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 802;
    D.Enter(1,D.Frame^);
    Exit;
  B802:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 810;
    D.Invoke(D.Target(9),5);
    Exit;
  B810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(812); goto B812 end;
  B812:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 1024);
    if v2=0 then begin D.Step(831); goto B831 end else begin D.Step(819); goto B819 end;
  B819:
    D.ResultWord(1024);
    PC := 823;
    D.Enter(9,D.Frame^);
    Exit;
  B823:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1024);
    begin D.Step(812); goto B812 end;
  B831:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(837); goto B837 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(923); goto B923 end else begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+14)] := v7;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 7;
    begin D.Step(857); goto B857 end;
  B857:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v5 <= v6);
    if v7=0 then begin D.Step(875); goto B875 end else begin D.Step(868); goto B868 end;
  B868:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    D.BitTransfer(False);
    begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Check(D.Frame^+11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+14);
    v3 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(857); goto B857 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 1023);
    if v2=0 then begin D.Step(904); goto B904 end else begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(918); goto B918 end;
  B904:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 908;
    D.Enter(9,D.Frame^);
    Exit;
  B908:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 918;
    D.Invoke(D.Target(9),5);
    Exit;
  B918:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(837); goto B837 end;
  B923:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(930); goto B930 end else begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 930;
    D.Enter(9,D.Frame^);
    Exit;
  B930:
    v1 := D.Check(D.Frame^+13);
    Inc(D.Words[D.Check(v1)],8);
    begin D.Step(788); goto B788 end;
  B936:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B938, B947, B951, B954;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      938: goto B938;
      947: goto B947;
      951: goto B951;
      954: goto B954;
    else D.Trap('invalid continuation') end;
  B938:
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
    PC := 947;
    D.Enter(10,D.Frame^);
    Exit;
  B947:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(954); goto B954 end else begin D.Step(951); goto B951 end;
  B951:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    begin D.Step(954); goto B954 end;
  B954:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B955, B976, B978, B983, B996, B1001, B1006, B1008, B1018, B1025, B1037, B1039, B1046, B1058, B1060, B1067, B1079, B1081;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      955: goto B955;
      976: goto B976;
      978: goto B978;
      983: goto B983;
      996: goto B996;
      1001: goto B1001;
      1006: goto B1006;
      1008: goto B1008;
      1018: goto B1018;
      1025: goto B1025;
      1037: goto B1037;
      1039: goto B1039;
      1046: goto B1046;
      1058: goto B1058;
      1060: goto B1060;
      1067: goto B1067;
      1079: goto B1079;
      1081: goto B1081;
    else D.Trap('invalid continuation') end;
  B955:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+20)];
    v5 := D.Pool()+2;
    v6 := D.Words[D.Global(6)];
    if (v6<0) or (v6>6) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := Ord(v4 <> v7);
    if v8=0 then begin D.Step(1018); goto B1018 end else begin D.Step(976); goto B976 end;
  B976:
    D.Words[D.Global(6)] := 0;
    begin D.Step(978); goto B978 end;
  B978:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 <= 6);
    if v2=0 then begin D.Step(1001); goto B1001 end else begin D.Step(983); goto B983 end;
  B983:
    v1 := D.Pool()+2;
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+20)];
    v6 := Ord(v3 <> v5);
    if v6=0 then begin D.Step(1001); goto B1001 end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(978); goto B978 end;
  B1001:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 > 6);
    if v2=0 then begin D.Step(1008); goto B1008 end else begin D.Step(1006); goto B1006 end;
  B1006:
    D.Words[D.Global(6)] := 5;
    begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Global(5)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>6) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+20)] := v4;
    begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1039); goto B1039 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(32);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1037;
    D.Enter(11,v4);
    Exit;
  B1037:
    D.Release(1);
    begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1060); goto B1060 end else begin D.Step(1046); goto B1046 end;
  B1046:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(33);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1058;
    D.Enter(11,v4);
    Exit;
  B1058:
    D.Release(1);
    begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1081); goto B1081 end else begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(34);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1079;
    D.Enter(11,v4);
    Exit;
  B1079:
    D.Release(1);
    begin D.Step(1081); goto B1081 end;
  B1081:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1082, B1106, B1112, B1119, B1125, B1138, B1141, B1146, B1149, B1158, B1160, B1161, B1166, B1169, B1175, B1177, B1183, B1191, B1195, B1202, B1210, B1214, B1220, B1226, B1228, B1234, B1236, B1242, B1248, B1250, B1256, B1258, B1261, B1264, B1267, B1270, B1274, B1277, B1280, B1283, B1286, B1289, B1294, B1297, B1299, B1302, B1316, B1318, B1319, B1322, B1325, B1327, B1328, B1331, B1334, B1337, B1340, B1346, B1348, B1354, B1356, B1362, B1364, B1367, B1368, B1373, B1376, B1402, B1403, B1406, B1409, B1410, B1413, B1418, B1420;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1082: goto B1082;
      1106: goto B1106;
      1112: goto B1112;
      1119: goto B1119;
      1125: goto B1125;
      1138: goto B1138;
      1141: goto B1141;
      1146: goto B1146;
      1149: goto B1149;
      1158: goto B1158;
      1160: goto B1160;
      1161: goto B1161;
      1166: goto B1166;
      1169: goto B1169;
      1175: goto B1175;
      1177: goto B1177;
      1183: goto B1183;
      1191: goto B1191;
      1195: goto B1195;
      1202: goto B1202;
      1210: goto B1210;
      1214: goto B1214;
      1220: goto B1220;
      1226: goto B1226;
      1228: goto B1228;
      1234: goto B1234;
      1236: goto B1236;
      1242: goto B1242;
      1248: goto B1248;
      1250: goto B1250;
      1256: goto B1256;
      1258: goto B1258;
      1261: goto B1261;
      1264: goto B1264;
      1267: goto B1267;
      1270: goto B1270;
      1274: goto B1274;
      1277: goto B1277;
      1280: goto B1280;
      1283: goto B1283;
      1286: goto B1286;
      1289: goto B1289;
      1294: goto B1294;
      1297: goto B1297;
      1299: goto B1299;
      1302: goto B1302;
      1316: goto B1316;
      1318: goto B1318;
      1319: goto B1319;
      1322: goto B1322;
      1325: goto B1325;
      1327: goto B1327;
      1328: goto B1328;
      1331: goto B1331;
      1334: goto B1334;
      1337: goto B1337;
      1340: goto B1340;
      1346: goto B1346;
      1348: goto B1348;
      1354: goto B1354;
      1356: goto B1356;
      1362: goto B1362;
      1364: goto B1364;
      1367: goto B1367;
      1368: goto B1368;
      1373: goto B1373;
      1376: goto B1376;
      1402: goto B1402;
      1403: goto B1403;
      1406: goto B1406;
      1409: goto B1409;
      1410: goto B1410;
      1413: goto B1413;
      1418: goto B1418;
      1420: goto B1420;
    else D.Trap('invalid continuation') end;
  B1082:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+65;
    D.Words[D.Check(D.Frame^+15)] := v4;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v7 >= 0);
    if v8=0 then begin D.Step(1112); goto B1112 end else begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+12)] := v3;
    begin D.Step(1112); goto B1112 end;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1125); goto B1125 end else begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (16));
    v4 := Ord((v3>=0) and (v3<=78));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1149); goto B1149 end else begin D.Step(1146); goto B1146 end;
  B1146:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1158:
    D.ResultWord(1);
    PC := 1160;
    D.Enter(2,D.Frame^);
    Exit;
  B1160:
    D.ReturnFrame();
    Exit;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(1169); goto B1169 end else begin D.Step(1166); goto B1166 end;
  B1166:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1169:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(v1);
    PC := 1175;
    D.Enter(12,D.Frame^);
    Exit;
  B1175:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=0 then begin D.Step(1195); goto B1195 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1191;
    D.Enter(5,D.Frame^);
    Exit;
  B1191:
    D.Release(1);
    begin D.Step(1413); goto B1413 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.Words[D.Global(7)];
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(9)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1210;
    D.Enter(5,D.Frame^);
    Exit;
  B1210:
    D.Release(1);
    begin D.Step(1413); goto B1413 end;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=0 then begin D.Step(1228); goto B1228 end else begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Pool()+58;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1226;
    D.Enter(1,D.Frame^);
    Exit;
  B1226:
    begin D.Step(1413); goto B1413 end;
  B1228:
    v1 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1234;
    D.Enter(1,D.Frame^);
    Exit;
  B1234:
    begin D.Step(1413); goto B1413 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    if v3=0 then begin D.Step(1250); goto B1250 end else begin D.Step(1242); goto B1242 end;
  B1242:
    v1 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1248;
    D.Enter(1,D.Frame^);
    Exit;
  B1248:
    begin D.Step(1413); goto B1413 end;
  B1250:
    v1 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1256;
    D.Enter(1,D.Frame^);
    Exit;
  B1256:
    begin D.Step(1413); goto B1413 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1261); goto B1261 end;
  B1261:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1264:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1267); goto B1267 end;
  B1267:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1274); goto B1274 end;
  B1274:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1280); goto B1280 end;
  B1280:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1413); goto B1413 end else begin D.Step(1286); goto B1286 end;
  B1286:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1297); goto B1297 end end else begin D.Step(1294); goto B1294 end;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 6);
    D.ResultWord(v2);
    begin D.Step(1297); goto B1297 end;
  B1297:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1302); goto B1302 end else begin D.Step(1299); goto B1299 end;
  B1299:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Pool()+2;
    v4 := D.Words[D.Check(D.Frame^+12)];
    if (v4<0) or (v4>6) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v2)+20)] := v5;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 1318;
    D.Enter(6,D.Frame^);
    Exit;
  B1318:
    D.ReturnFrame();
    Exit;
  B1319:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1322:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1327;
    D.Enter(4,D.Frame^);
    Exit;
  B1327:
    D.ReturnFrame();
    Exit;
  B1328:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1331:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1334:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1337:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1340:
    v1 := D.Pool()+62;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 1346;
    D.Enter(1,D.Frame^);
    Exit;
  B1346:
    begin D.Step(1413); goto B1413 end;
  B1348:
    v1 := D.Pool()+63;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 1354;
    D.Enter(1,D.Frame^);
    Exit;
  B1354:
    begin D.Step(1413); goto B1413 end;
  B1356:
    v1 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 1362;
    D.Enter(1,D.Frame^);
    Exit;
  B1362:
    begin D.Step(1413); goto B1413 end;
  B1364:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1367;
    D.Enter(7,D.Frame^);
    Exit;
  B1367:
    D.ReturnFrame();
    Exit;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1373); goto B1373 end;
  B1373:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(1))];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (2<0) or (2>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(2))];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (3<0) or (3>v11) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(3))];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (4<0) or (4>v14) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(4))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    D.ResultWord(v15);
    PC := 1402;
    D.Enter(8,D.Frame^);
    Exit;
  B1402:
    D.ReturnFrame();
    Exit;
  B1403:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1406:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1409:
    v1 := D.Argument();
    begin D.Step(1410); goto B1410 end;
  B1410:
    D.ResultWord(133);
    D.ReturnFrame();
    Exit;
  B1413:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(1420); goto B1420 end else begin D.Step(1418); goto B1418 end;
  B1418:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1420:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1424, B1456, B1459, B1460, B1477, B1480, B1498, B1504, B1510, B1511;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1424: goto B1424;
      1456: goto B1456;
      1459: goto B1459;
      1460: goto B1460;
      1477: goto B1477;
      1480: goto B1480;
      1498: goto B1498;
      1504: goto B1504;
      1510: goto B1510;
      1511: goto B1511;
    else D.Trap('invalid continuation') end;
  B1424:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+144;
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
    if v9=0 then begin D.Step(1510); goto B1510 end else begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1459:
    D.ReturnFrame();
    Exit;
  B1460:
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
    PC := 1477;
    D.Enter(10,D.Frame^);
    Exit;
  B1477:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1480:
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
    PC := 1498;
    D.Enter(3,D.Frame^);
    Exit;
  B1498:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1511); goto B1511 end else begin D.Step(1504); goto B1504 end;
  B1504:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ReturnFrame();
    Exit;
  B1510:
    v1 := D.Argument();
    begin D.Step(1511); goto B1511 end;
  B1511:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1512, B1530, B1536;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1512: goto B1512;
      1530: goto B1530;
      1536: goto B1536;
    else D.Trap('invalid continuation') end;
  B1512:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1530;
    D.Invoke(D.Target(2),34);
    Exit;
  B1530:
    v1 := D.Argument();
    v2 := D.Global(4);
    D.ResultWord(v2);
    PC := 1536;
    D.Invoke(D.Target(7),3);
    Exit;
  B1536:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1537, B1551, B1557, B1563, B1584, B1590, B1594, B1606, B1611, B1627, B1633, B1651, B1657, B1683, B1692, B1694;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1537: goto B1537;
      1551: goto B1551;
      1557: goto B1557;
      1563: goto B1563;
      1584: goto B1584;
      1590: goto B1590;
      1594: goto B1594;
      1606: goto B1606;
      1611: goto B1611;
      1627: goto B1627;
      1633: goto B1633;
      1651: goto B1651;
      1657: goto B1657;
      1683: goto B1683;
      1692: goto B1692;
      1694: goto B1694;
    else D.Trap('invalid continuation') end;
  B1537:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1551;
    D.Invoke(D.Target(7),1);
    Exit;
  B1551:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1563); goto B1563 end else begin D.Step(1557); goto B1557 end;
  B1557:
    v1 := D.ExternalWord(D.Target(7),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1563:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+153;
    v5 := D.Token(0,13);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(256);
    D.ResultWord(v5);
    PC := 1584;
    D.Invoke(D.Target(2),33);
    Exit;
  B1584:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    if v1=0 then begin D.Step(1594); goto B1594 end else begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1594:
    v1 := D.ExternalWord(D.Target(6),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1606;
    D.Invoke(D.Target(6),4);
    Exit;
  B1606:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 175;
    begin D.Step(1611); goto B1611 end;
  B1611:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1611); goto B1611 end else begin D.Step(1627); goto B1627 end;
  B1627:
    D.Words[D.Check(D.Frame^+9)] := 176;
    D.Words[D.Check(D.Frame^+10)] := 191;
    begin D.Step(1633); goto B1633 end;
  B1633:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(Int64(v3)+64);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1633); goto B1633 end else begin D.Step(1651); goto B1651 end;
  B1651:
    D.Words[D.Check(D.Frame^+9)] := 176;
    D.Words[D.Check(D.Frame^+10)] := 239;
    begin D.Step(1657); goto B1657 end;
  B1657:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+9;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (176));
    if (v4<0) or (v4>64) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v1,v5)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1657); goto B1657 end else begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Words[D.Global(3)];
    v2 := D.Pool()+154;
    D.ForwardWords(v1,v2,2);
    PC := 1692;
    D.Invoke(D.Target(6),8);
    Exit;
  B1692:
    D.ResultWord(0);
    PC := 1694;
    D.Enter(2,D.Frame^);
    Exit;
  B1694:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1697, B1706, B1720, B1722, B1727, B1733, B1764, B1767, B1772;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1697: goto B1697;
      1706: goto B1706;
      1720: goto B1720;
      1722: goto B1722;
      1727: goto B1727;
      1733: goto B1733;
      1764: goto B1764;
      1767: goto B1767;
      1772: goto B1772;
    else D.Trap('invalid continuation') end;
  B1697:
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := Ord(v1 < 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1720); goto B1720 end end else begin D.Step(1706); goto B1706 end;
  B1706:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 > 7);
    D.ResultWord(v6);
    begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1722); goto B1722 end;
  B1722:
    D.ResultWord(132);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1727:
    v1 := D.Token(0,14);
    D.ResultWord(v1);
    PC := 1733;
    D.Invoke(D.Target(6),6);
    Exit;
  B1733:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    v7 := D.ExternalWord(D.Target(10),2);
    v8 := D.ExternalWord(D.Target(10),3);
    if (1<0) or (1>v8) then D.Trap('range');
    v9 := LongInt(Int64(1) + (1));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1764;
    D.Enter(15,D.Frame^);
    Exit;
  B1764:
    PC := 1767;
    D.Invoke(D.Target(4),1);
    Exit;
  B1767:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1772;
    D.Invoke(D.Target(4),9);
    Exit;
  B1772:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    64..75: Routine1;
    76..240: Routine2;
    259..310: Routine3;
    311..364: Routine4;
    366..547: Routine5;
    548..626: Routine6;
    630..718: Routine7;
    720..748: Routine9;
    749..936: Routine8;
    938..954: Routine11;
    955..1081: Routine12;
    1082..1420: Routine10;
    1424..1511: Routine13;
    1512..1536: Routine14;
    1537..1694: Routine15;
    1697..1772: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
