unit ExAot256_Foto;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3/Foto.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init256(var Image: TCodeModule);
procedure Run256(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init256(var Image: TCodeModule);
  const DataBytes: array[0..183] of Byte = (
    70,111,116,111,0,0,0,0,114,119,0,0,114,119,0,0,114,119,0,0,0,0,0,0,0,0,0,0,37,100,32,37,
    100,32,37,100,32,37,100,92,110,0,0,0,0,0,0,0,114,119,0,0,114,0,0,0,115,104,111,119,58,32,37,100,
    32,37,100,32,37,100,32,37,100,92,110,0,115,104,111,119,58,32,37,100,32,37,100,32,37,100,32,37,100,92,110,0,
    0,0,0,0,114,119,0,0,104,7,0,0,28,3,0,0,116,5,0,0,56,0,0,0,97,0,0,0,143,0,0,0,
    151,0,0,0,159,0,0,0,166,0,0,0,173,0,0,0,4,1,0,0,68,1,0,0,160,1,0,0,220,1,0,0,
    8,0,0,0,0,8,0,0,7,0,0,0,64,0,0,0,4,0,0,0,13,0,0,0);

  begin with Image do begin
    Name := 'Foto'; Path := Name+'.pas';
    Pool := 26; Procs := 14; Code := Procs;
    Multi := 3; Extra := 2125;
    Globals := 28; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 41;
    Imports[1].Target := 34;
    Imports[2].Target := 35;
    Imports[3].Target := 55;
    Imports[4].Target := 56;
    Imports[5].Target := 37;
    Imports[6].Target := 36;
    Imports[7].Target := 257;
    Imports[8].Target := 67;
    Imports[9].Target := 128;
    Imports[10].Target := 68;
    Imports[11].Target := 130;
    Imports[12].Target := 66;
  end end;

procedure Run256(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B56, B66, B96;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      56: goto B56;
      66: goto B66;
      96: goto B96;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(66); goto B66 end;
  B66:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Global(7)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>65535) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v3,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(66); goto B66 end else begin D.Step(96); goto B96 end;
  B96:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B97, B104, B109, B113, B125, B134, B138, B142;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      97: goto B97;
      104: goto B104;
      109: goto B109;
      113: goto B113;
      125: goto B125;
      134: goto B134;
      138: goto B138;
      142: goto B142;
    else D.Trap('invalid continuation') end;
  B97:
    D.Reserve(2);
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 104;
    D.Invoke(D.Target(7),3);
    Exit;
  B104:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 109;
    D.Invoke(D.Target(7),4);
    Exit;
  B109:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 3;
    begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 125;
    D.Invoke(D.Target(8),5);
    Exit;
  B125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(113); goto B113 end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(142); goto B142 end else begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B143, B150;
  var v1: LongInt;
  begin
    case PC of
      143: goto B143;
      150: goto B150;
    else D.Trap('invalid continuation') end;
  B143:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(7),9);
    D.Words[D.Global(3)] := v1;
    PC := 150;
    D.Enter(4,D.Frame^);
    Exit;
  B150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B151, B158;
  var v1: LongInt;
  begin
    case PC of
      151: goto B151;
      158: goto B158;
    else D.Trap('invalid continuation') end;
  B151:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Global(3)] := v1;
    PC := 158;
    D.Enter(4,D.Frame^);
    Exit;
  B158:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B159, B165;
  begin
    case PC of
      159: goto B159;
      165: goto B165;
    else D.Trap('invalid continuation') end;
  B159:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    PC := 165;
    D.Enter(4,D.Frame^);
    Exit;
  B165:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B166, B172;
  begin
    case PC of
      166: goto B166;
      172: goto B172;
    else D.Trap('invalid continuation') end;
  B166:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 129;
    PC := 172;
    D.Enter(4,D.Frame^);
    Exit;
  B172:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B173, B180, B248, B259;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      173: goto B173;
      180: goto B180;
      248: goto B248;
      259: goto B259;
    else D.Trap('invalid continuation') end;
  B173:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := SarLongInt(v3,4 and 31);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := SarLongInt(v7,2 and 31);
    v9 := v8 and (3);
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    if (v11<0) or (v11>15) then D.Trap('range');
    v12 := D.Bytes[D.ByteIndex(v10,v11)];
    v13 := v12 and (3);
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.ExternalWord(D.Target(2),4);
    v15 := LongInt(Int64(v14) + (12));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Check(v15);
    if (v16<0) or (v16>D.Words[D.Check(v17+1)]) then D.Trap('dynamic array range');
    v18 := D.Words[v17];
    v19 := D.Check(Int64(v18)+Int64(v16)*3);
    v20 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v19)+0)] := v20;
    v21 := D.ExternalWord(D.Target(2),4);
    v22 := LongInt(Int64(v21) + (12));
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Check(v22);
    if (v23<0) or (v23>D.Words[D.Check(v24+1)]) then D.Trap('dynamic array range');
    v25 := D.Words[v24];
    v26 := D.Check(Int64(v25)+Int64(v23)*3);
    v27 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v26)+1)] := v27;
    v28 := D.ExternalWord(D.Target(2),4);
    v29 := LongInt(Int64(v28) + (12));
    v30 := D.Words[D.Check(D.Frame^+5)];
    v31 := D.Check(v29);
    if (v30<0) or (v30>D.Words[D.Check(v31+1)]) then D.Trap('dynamic array range');
    v32 := D.Words[v31];
    v33 := D.Check(Int64(v32)+Int64(v30)*3);
    v34 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v33)+2)] := v34;
    v35 := D.Words[D.Check(D.Frame^+5)];
    v36 := LongInt(Int64(v35) + (1));
    D.Words[D.Check(D.Frame^+5)] := v36;
    v37 := D.Words[D.Check(D.Frame^+9)];
    v38 := Ord(v36 > v37);
    if v38=0 then begin D.Step(180); goto B180 end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := LongInt(Int64(v1) + (12));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(16);
    PC := 259;
    D.Invoke(D.Target(2),4);
    Exit;
  B259:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B260, B267, B323;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      260: goto B260;
      267: goto B267;
      323: goto B323;
    else D.Trap('invalid continuation') end;
  B260:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(267); goto B267 end;
  B267:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Check(Int64(v5)+Int64(v3)*3);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.ExternalWord(D.Target(2),4);
    v9 := LongInt(Int64(v8) + (12));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Check(v9);
    if (v10<0) or (v10>D.Words[D.Check(v11+1)]) then D.Trap('dynamic array range');
    v12 := D.Words[v11];
    v13 := D.Check(Int64(v12)+Int64(v10)*3);
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(D.Frame^+7)] := v14;
    v15 := D.ExternalWord(D.Target(2),4);
    v16 := LongInt(Int64(v15) + (12));
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Check(v16);
    if (v17<0) or (v17>D.Words[D.Check(v18+1)]) then D.Trap('dynamic array range');
    v19 := D.Words[v18];
    v20 := D.Check(Int64(v19)+Int64(v17)*3);
    v21 := D.Words[D.Check(Int64(v20)+2)];
    D.Words[D.Check(D.Frame^+8)] := v21;
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := D.Words[D.Check(D.Frame^+5)];
    if (v23<0) or (v23>15) then D.Trap('range');
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := LongInt(Cardinal(v24) shl (4 and 31));
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := LongInt(Cardinal(v26) shl (2 and 31));
    v28 := LongInt(Int64(v25) + (v27));
    v29 := D.Words[D.Check(D.Frame^+8)];
    v30 := LongInt(Int64(v28) + (v29));
    D.Bytes[D.ByteIndex(v22,v23)] := Byte(v30);
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := LongInt(Int64(v31) + (1));
    D.Words[D.Check(D.Frame^+5)] := v32;
    v33 := D.Words[D.Check(D.Frame^+9)];
    v34 := Ord(v32 > v33);
    if v34=0 then begin D.Step(267); goto B267 end else begin D.Step(323); goto B323 end;
  B323:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B324, B344, B349, B350, B365, B373, B374, B375, B382, B393, B399, B400, B401, B407, B413, B414, B415;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      324: goto B324;
      344: goto B344;
      349: goto B349;
      350: goto B350;
      365: goto B365;
      373: goto B373;
      374: goto B374;
      375: goto B375;
      382: goto B382;
      393: goto B393;
      399: goto B399;
      400: goto B400;
      401: goto B401;
      407: goto B407;
      413: goto B413;
      414: goto B414;
      415: goto B415;
    else D.Trap('invalid continuation') end;
  B324:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Global(5);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Pool()+2;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(2);
    PC := 344;
    D.Invoke(D.Target(7),1);
    Exit;
  B344:
    v1 := D.ExternalWord(D.Target(7),8);
    if v1=0 then begin D.Step(350); goto B350 end else begin D.Step(349); goto B349 end;
  B349:
    D.ReturnFrame();
    Exit;
  B350:
    v1 := D.Global(5);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+3;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 365;
    D.Invoke(D.Target(7),2);
    Exit;
  B365:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(375); goto B375 end else begin D.Step(373); goto B373 end;
  B373:
    PC := 374;
    D.Enter(5,D.Frame^);
    Exit;
  B374:
    D.ReturnFrame();
    Exit;
  B375:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    PC := 382;
    D.Invoke(D.Target(11),5);
    Exit;
  B382:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 393;
    D.Invoke(D.Target(7),35);
    Exit;
  B393:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(401); goto B401 end else begin D.Step(399); goto B399 end;
  B399:
    PC := 400;
    D.Enter(5,D.Frame^);
    Exit;
  B400:
    D.ReturnFrame();
    Exit;
  B401:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 407;
    D.Invoke(D.Target(7),16);
    Exit;
  B407:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(415); goto B415 end else begin D.Step(413); goto B413 end;
  B413:
    PC := 414;
    D.Enter(5,D.Frame^);
    Exit;
  B414:
    D.ReturnFrame();
    Exit;
  B415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B416, B419, B424, B433, B435, B444, B450, B451, B452, B461, B467, B468, B469, B475;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      416: goto B416;
      419: goto B419;
      424: goto B424;
      433: goto B433;
      435: goto B435;
      444: goto B444;
      450: goto B450;
      451: goto B451;
      452: goto B452;
      461: goto B461;
      467: goto B467;
      468: goto B468;
      469: goto B469;
      475: goto B475;
    else D.Trap('invalid continuation') end;
  B416:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(475); goto B475 end else begin D.Step(424); goto B424 end;
  B424:
    D.Words[D.Check(D.Frame^+5)] := 8192;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(8192 > v1);
    if v2=0 then begin D.Step(435); goto B435 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 444;
    D.Invoke(D.Target(7),34);
    Exit;
  B444:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(452); goto B452 end else begin D.Step(450); goto B450 end;
  B450:
    PC := 451;
    D.Enter(5,D.Frame^);
    Exit;
  B451:
    D.ReturnFrame();
    Exit;
  B452:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 461;
    D.Invoke(D.Target(7),35);
    Exit;
  B461:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(469); goto B469 end else begin D.Step(467); goto B467 end;
  B467:
    PC := 468;
    D.Enter(5,D.Frame^);
    Exit;
  B468:
    D.ReturnFrame();
    Exit;
  B469:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(419); goto B419 end;
  B475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B476, B492, B503, B517, B527, B536, B553, B561, B562, B563, B574, B580, B581, B582, B587, B598, B615, B626, B640, B646, B647, B648, B661, B677, B683, B684, B685, B695, B699, B700, B735, B744, B750, B756, B757, B758, B769, B775, B776, B777, B782, B788, B789, B790, B795;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      476: goto B476;
      492: goto B492;
      503: goto B503;
      517: goto B517;
      527: goto B527;
      536: goto B536;
      553: goto B553;
      561: goto B561;
      562: goto B562;
      563: goto B563;
      574: goto B574;
      580: goto B580;
      581: goto B581;
      582: goto B582;
      587: goto B587;
      598: goto B598;
      615: goto B615;
      626: goto B626;
      640: goto B640;
      646: goto B646;
      647: goto B647;
      648: goto B648;
      661: goto B661;
      677: goto B677;
      683: goto B683;
      684: goto B684;
      685: goto B685;
      695: goto B695;
      699: goto B699;
      700: goto B700;
      735: goto B735;
      744: goto B744;
      750: goto B750;
      756: goto B756;
      757: goto B757;
      758: goto B758;
      769: goto B769;
      775: goto B775;
      776: goto B776;
      777: goto B777;
      782: goto B782;
      788: goto B788;
      789: goto B789;
      790: goto B790;
      795: goto B795;
    else D.Trap('invalid continuation') end;
  B476:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 255;
    begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(517); goto B517 end else begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+1)];
    Inc(D.Words[D.Check(v1)],v6);
    begin D.Step(527); goto B527 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(Int64(v4)+1)] := 0;
    begin D.Step(527); goto B527 end;
  B527:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(492); goto B492 end else begin D.Step(536); goto B536 end;
  B536:
    v1 := D.Global(6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Pool()+4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(4096) + (v5));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 553;
    D.Invoke(D.Target(7),2);
    Exit;
  B553:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(563); goto B563 end else begin D.Step(561); goto B561 end;
  B561:
    PC := 562;
    D.Enter(5,D.Frame^);
    Exit;
  B562:
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 574;
    D.Invoke(D.Target(7),35);
    Exit;
  B574:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(582); goto B582 end else begin D.Step(580); goto B580 end;
  B580:
    PC := 581;
    D.Enter(5,D.Frame^);
    Exit;
  B581:
    D.ReturnFrame();
    Exit;
  B582:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 255;
    begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if v5=0 then begin D.Step(700); goto B700 end else begin D.Step(598); goto B598 end;
  B598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Pool()+5;
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(700); goto B700 end else begin D.Step(615); goto B615 end;
  B615:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    if v5=0 then begin D.Step(700); goto B700 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 640;
    D.Invoke(D.Target(7),16);
    Exit;
  B640:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(648); goto B648 end else begin D.Step(646); goto B646 end;
  B646:
    PC := 647;
    D.Enter(5,D.Frame^);
    Exit;
  B647:
    D.ReturnFrame();
    Exit;
  B648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(6)];
    D.ResultWord(v5);
    PC := 661;
    D.Invoke(D.Target(7),18);
    Exit;
  B661:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.ResultWord(v4);
    D.ResultWord(v9);
    D.ResultWord(0);
    PC := 677;
    D.Invoke(D.Target(7),16);
    Exit;
  B677:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(685); goto B685 end else begin D.Step(683); goto B683 end;
  B683:
    PC := 684;
    D.Enter(5,D.Frame^);
    Exit;
  B684:
    D.ReturnFrame();
    Exit;
  B685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    PC := 695;
    D.Enter(12,D.Frame^);
    Exit;
  B695:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(735); goto B735 end else begin D.Step(699); goto B699 end;
  B699:
    D.ReturnFrame();
    Exit;
  B700:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(Int64(v8)+1)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    if (v10<0) or (v10>255) then D.Trap('range');
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) + (2));
    v14 := D.Pool()+6;
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+0)] := v15;
    begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(587); goto B587 end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 750;
    D.Invoke(D.Target(7),16);
    Exit;
  B750:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(758); goto B758 end else begin D.Step(756); goto B756 end;
  B756:
    PC := 757;
    D.Enter(5,D.Frame^);
    Exit;
  B757:
    D.ReturnFrame();
    Exit;
  B758:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 769;
    D.Invoke(D.Target(7),35);
    Exit;
  B769:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(777); goto B777 end else begin D.Step(775); goto B775 end;
  B775:
    PC := 776;
    D.Enter(5,D.Frame^);
    Exit;
  B776:
    D.ReturnFrame();
    Exit;
  B777:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 782;
    D.Invoke(D.Target(7),3);
    Exit;
  B782:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(790); goto B790 end else begin D.Step(788); goto B788 end;
  B788:
    PC := 789;
    D.Enter(5,D.Frame^);
    Exit;
  B789:
    D.ReturnFrame();
    Exit;
  B790:
    v1 := D.Global(5);
    D.ResultWord(v1);
    PC := 795;
    D.Invoke(D.Target(7),4);
    Exit;
  B795:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B796, B807, B855, B860, B864, B865, B876, B882, B883, B884, B889, B895, B910, B915, B927, B929, B934, B940, B945, B946, B948, B950, B965, B982, B994, B1000, B1001, B1002, B1012, B1017, B1045, B1060, B1070, B1086, B1111, B1121, B1135, B1141, B1142, B1143, B1181, B1187, B1188, B1189, B1193, B1203, B1209, B1210, B1211, B1216, B1234, B1242, B1243, B1244, B1259, B1265, B1266, B1267, B1273, B1279, B1280, B1281, B1293, B1298, B1304, B1305, B1306, B1316, B1329, B1357, B1363, B1369, B1370, B1371, B1382, B1388, B1389, B1390, B1394, B1395;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      796: goto B796;
      807: goto B807;
      855: goto B855;
      860: goto B860;
      864: goto B864;
      865: goto B865;
      876: goto B876;
      882: goto B882;
      883: goto B883;
      884: goto B884;
      889: goto B889;
      895: goto B895;
      910: goto B910;
      915: goto B915;
      927: goto B927;
      929: goto B929;
      934: goto B934;
      940: goto B940;
      945: goto B945;
      946: goto B946;
      948: goto B948;
      950: goto B950;
      965: goto B965;
      982: goto B982;
      994: goto B994;
      1000: goto B1000;
      1001: goto B1001;
      1002: goto B1002;
      1012: goto B1012;
      1017: goto B1017;
      1045: goto B1045;
      1060: goto B1060;
      1070: goto B1070;
      1086: goto B1086;
      1111: goto B1111;
      1121: goto B1121;
      1135: goto B1135;
      1141: goto B1141;
      1142: goto B1142;
      1143: goto B1143;
      1181: goto B1181;
      1187: goto B1187;
      1188: goto B1188;
      1189: goto B1189;
      1193: goto B1193;
      1203: goto B1203;
      1209: goto B1209;
      1210: goto B1210;
      1211: goto B1211;
      1216: goto B1216;
      1234: goto B1234;
      1242: goto B1242;
      1243: goto B1243;
      1244: goto B1244;
      1259: goto B1259;
      1265: goto B1265;
      1266: goto B1266;
      1267: goto B1267;
      1273: goto B1273;
      1279: goto B1279;
      1280: goto B1280;
      1281: goto B1281;
      1293: goto B1293;
      1298: goto B1298;
      1304: goto B1304;
      1305: goto B1305;
      1306: goto B1306;
      1316: goto B1316;
      1329: goto B1329;
      1357: goto B1357;
      1363: goto B1363;
      1369: goto B1369;
      1370: goto B1370;
      1371: goto B1371;
      1382: goto B1382;
      1388: goto B1388;
      1389: goto B1389;
      1390: goto B1390;
      1394: goto B1394;
      1395: goto B1395;
    else D.Trap('invalid continuation') end;
  B796:
    D.SaveValues();
    D.Reserve(10);
    v1 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Global(2)] := 1;
    PC := 807;
    D.Enter(4,D.Frame^);
    Exit;
  B807:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Global(4)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := D.Check(Int64(v10)+31);
    v12 := SarLongInt(v11,5 and 31);
    v13 := D.Words[D.Global(4)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v12) * (v14));
    D.Words[D.Check(Int64(v9)+8)] := v15;
    v16 := D.Pool()+7;
    v17 := D.Reserve(0);
    v18 := D.Words[D.Global(4)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    D.Store(v19);
    v20 := D.Words[D.Global(4)];
    v21 := D.Words[D.Check(Int64(v20)+1)];
    D.Store(v21);
    v22 := D.Words[D.Global(4)];
    v23 := D.Words[D.Check(Int64(v22)+2)];
    D.Store(v23);
    v24 := D.Words[D.Global(4)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    D.Store(v25);
    D.ResultWord(v16);
    D.ResultWord(13);
    D.ResultWord(v17);
    D.ResultWord(3);
    PC := 855;
    D.Invoke(D.Target(13),12);
    Exit;
  B855:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 860;
    D.Enter(11,D.Frame^);
    Exit;
  B860:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(865); goto B865 end else begin D.Step(864); goto B864 end;
  B864:
    D.ReturnFrame();
    Exit;
  B865:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 876;
    D.Invoke(D.Target(7),34);
    Exit;
  B876:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(884); goto B884 end else begin D.Step(882); goto B882 end;
  B882:
    PC := 883;
    D.Enter(5,D.Frame^);
    Exit;
  B883:
    D.ReturnFrame();
    Exit;
  B884:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(934); goto B934 end else begin D.Step(895); goto B895 end;
  B895:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(934); goto B934 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(929); goto B929 end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(929); goto B929 end else begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(889); goto B889 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(940); goto B940 end;
  B940:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(948); goto B948 end else begin D.Step(945); goto B945 end;
  B945:
    PC := 946;
    D.Enter(8,D.Frame^);
    Exit;
  B946:
    begin D.Step(950); goto B950 end;
  B948:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Global(5)];
    D.ResultWord(v6);
    PC := 965;
    D.Invoke(D.Target(7),18);
    Exit;
  B965:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v7)+1)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 3;
    begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 994;
    D.Invoke(D.Target(8),4);
    Exit;
  B994:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1002); goto B1002 end else begin D.Step(1000); goto B1000 end;
  B1000:
    PC := 1001;
    D.Enter(6,D.Frame^);
    Exit;
  B1001:
    D.ReturnFrame();
    Exit;
  B1002:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(982); goto B982 end else begin D.Step(1012); goto B1012 end;
  B1012:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 3;
    begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^-4)];
    D.Store(v5);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := D.Check(D.Frame^+13);
    v16 := D.Check(D.Frame^-3);
    D.ResultWord(v7);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1045;
    D.Invoke(D.Target(4),23);
    Exit;
  B1045:
    D.Release(1);
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1111); goto B1111 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 1070;
    D.Invoke(D.Target(11),3);
    Exit;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) + (7));
    v10 := SarLongInt(v9,3 and 31);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 1086;
    D.Enter(3,D.Frame^);
    Exit;
  B1086:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    Inc(D.Words[D.Check(v1)],v5);
    v6 := D.Check(D.Frame^+13);
    v7 := D.Words[D.Check(D.Frame^-4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    Inc(D.Words[D.Check(v6)],v8);
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+19)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1060); goto B1060 end else begin D.Step(1111); goto B1111 end;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1135;
    D.Invoke(D.Target(7),16);
    Exit;
  B1135:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1141); goto B1141 end;
  B1141:
    PC := 1142;
    D.Enter(5,D.Frame^);
    Exit;
  B1142:
    D.ReturnFrame();
    Exit;
  B1143:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(2),4);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := LongInt(Int64(v4) - (v10));
    v12 := LongInt(Cardinal(v11) shl (16 and 31));
    v13 := LongInt(Int64(v2) + (v12));
    D.Words[D.Check(D.Frame^+16)] := v13;
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := D.Words[D.Global(4)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := LongInt(Cardinal(v17) shl (16 and 31));
    v19 := LongInt(Int64(v15) + (v18));
    D.Words[D.Check(D.Frame^+17)] := v19;
    v20 := D.Words[D.Global(5)];
    v21 := D.Check(D.Frame^+16);
    D.ResultWord(v20);
    D.ResultWord(v21);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 1181;
    D.Invoke(D.Target(7),35);
    Exit;
  B1181:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1189); goto B1189 end else begin D.Step(1187); goto B1187 end;
  B1187:
    PC := 1188;
    D.Enter(5,D.Frame^);
    Exit;
  B1188:
    D.ReturnFrame();
    Exit;
  B1189:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1193;
    D.Enter(10,D.Frame^);
    Exit;
  B1193:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1203;
    D.Invoke(D.Target(7),35);
    Exit;
  B1203:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1209); goto B1209 end;
  B1209:
    PC := 1210;
    D.Enter(5,D.Frame^);
    Exit;
  B1210:
    D.ReturnFrame();
    Exit;
  B1211:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 3;
    begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Global(6);
    D.Store(v1);
    v2 := D.Pool()+11;
    v3 := D.Pool()+12;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 1234;
    D.Invoke(D.Target(7),2);
    Exit;
  B1234:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1242); goto B1242 end;
  B1242:
    PC := 1243;
    D.Enter(5,D.Frame^);
    Exit;
  B1243:
    D.ReturnFrame();
    Exit;
  B1244:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^+10)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1259;
    D.Invoke(D.Target(7),31);
    Exit;
  B1259:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1265); goto B1265 end;
  B1265:
    PC := 1266;
    D.Enter(5,D.Frame^);
    Exit;
  B1266:
    D.ReturnFrame();
    Exit;
  B1267:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1273;
    D.Invoke(D.Target(7),16);
    Exit;
  B1273:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1279); goto B1279 end;
  B1279:
    PC := 1280;
    D.Enter(5,D.Frame^);
    Exit;
  B1280:
    D.ReturnFrame();
    Exit;
  B1281:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    v6 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1293;
    D.Invoke(D.Target(6),1);
    Exit;
  B1293:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 1298;
    D.Invoke(D.Target(7),4);
    Exit;
  B1298:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1304); goto B1304 end;
  B1304:
    PC := 1305;
    D.Enter(5,D.Frame^);
    Exit;
  B1305:
    D.ReturnFrame();
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Global(5)];
    D.ResultWord(v5);
    PC := 1329;
    D.Invoke(D.Target(7),18);
    Exit;
  B1329:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Argument();
    v8 := LongInt(Int64(v7) - (v6));
    v9 := D.Argument();
    D.Words[D.Check(Int64(v9)+1)] := v8;
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(D.Frame^+14)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) + (2));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v14);
    D.ResultWord(7);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1357;
    D.Invoke(D.Target(12),3);
    Exit;
  B1357:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1363;
    D.Invoke(D.Target(7),16);
    Exit;
  B1363:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1371); goto B1371 end else begin D.Step(1369); goto B1369 end;
  B1369:
    PC := 1370;
    D.Enter(5,D.Frame^);
    Exit;
  B1370:
    D.ReturnFrame();
    Exit;
  B1371:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 1382;
    D.Invoke(D.Target(7),35);
    Exit;
  B1382:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1388); goto B1388 end;
  B1388:
    PC := 1389;
    D.Enter(5,D.Frame^);
    Exit;
  B1389:
    D.ReturnFrame();
    Exit;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1394;
    D.Enter(13,D.Frame^);
    Exit;
  B1394:
    PC := 1395;
    D.Enter(4,D.Frame^);
    Exit;
  B1395:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1396, B1408, B1423, B1429, B1430, B1431, B1442, B1448, B1449, B1450, B1452, B1458, B1473, B1478, B1484, B1485, B1486, B1500, B1506, B1507, B1508, B1516, B1522, B1523, B1524, B1534, B1540, B1541, B1542, B1591, B1630, B1648, B1660, B1666, B1667, B1668, B1678, B1683, B1701, B1709, B1710, B1711, B1718, B1727, B1730, B1736, B1742, B1743, B1744, B1759, B1765, B1766, B1767, B1772, B1778, B1779, B1780, B1790, B1794, B1799, B1826, B1842, B1850, B1884, B1894, B1895;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      1396: goto B1396;
      1408: goto B1408;
      1423: goto B1423;
      1429: goto B1429;
      1430: goto B1430;
      1431: goto B1431;
      1442: goto B1442;
      1448: goto B1448;
      1449: goto B1449;
      1450: goto B1450;
      1452: goto B1452;
      1458: goto B1458;
      1473: goto B1473;
      1478: goto B1478;
      1484: goto B1484;
      1485: goto B1485;
      1486: goto B1486;
      1500: goto B1500;
      1506: goto B1506;
      1507: goto B1507;
      1508: goto B1508;
      1516: goto B1516;
      1522: goto B1522;
      1523: goto B1523;
      1524: goto B1524;
      1534: goto B1534;
      1540: goto B1540;
      1541: goto B1541;
      1542: goto B1542;
      1591: goto B1591;
      1630: goto B1630;
      1648: goto B1648;
      1660: goto B1660;
      1666: goto B1666;
      1667: goto B1667;
      1668: goto B1668;
      1678: goto B1678;
      1683: goto B1683;
      1701: goto B1701;
      1709: goto B1709;
      1710: goto B1710;
      1711: goto B1711;
      1718: goto B1718;
      1727: goto B1727;
      1730: goto B1730;
      1736: goto B1736;
      1742: goto B1742;
      1743: goto B1743;
      1744: goto B1744;
      1759: goto B1759;
      1765: goto B1765;
      1766: goto B1766;
      1767: goto B1767;
      1772: goto B1772;
      1778: goto B1778;
      1779: goto B1779;
      1780: goto B1780;
      1790: goto B1790;
      1794: goto B1794;
      1799: goto B1799;
      1826: goto B1826;
      1842: goto B1842;
      1850: goto B1850;
      1884: goto B1884;
      1894: goto B1894;
      1895: goto B1895;
    else D.Trap('invalid continuation') end;
  B1396:
    D.SaveValues();
    D.Reserve(10);
    v1 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(13);
    D.Words[D.Check(D.Frame^+10)] := v2;
    PC := 1408;
    D.Enter(4,D.Frame^);
    Exit;
  B1408:
    v1 := D.ExternalWord(D.Target(7),2);
    D.Words[D.Global(6)] := v1;
    v2 := D.Global(5);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Pool()+13;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1423;
    D.Invoke(D.Target(7),1);
    Exit;
  B1423:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1431); goto B1431 end else begin D.Step(1429); goto B1429 end;
  B1429:
    PC := 1430;
    D.Enter(5,D.Frame^);
    Exit;
  B1430:
    D.ReturnFrame();
    Exit;
  B1431:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1023);
    D.ResultWord(4096);
    PC := 1442;
    D.Invoke(D.Target(7),34);
    Exit;
  B1442:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1450); goto B1450 end else begin D.Step(1448); goto B1448 end;
  B1448:
    PC := 1449;
    D.Enter(5,D.Frame^);
    Exit;
  B1449:
    D.ReturnFrame();
    Exit;
  B1450:
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(1452); goto B1452 end;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1458); goto B1458 end;
  B1458:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+15)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v5,v6,v7,v8);
    v9 := Ord(v7 <> v8);
    if v9=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1473); goto B1473 end;
  B1473:
    v1 := D.Check(D.Frame^+15);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1452); goto B1452 end;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 255);
    if v2=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1484); goto B1484 end;
  B1484:
    PC := 1485;
    D.Enter(7,D.Frame^);
    Exit;
  B1485:
    D.ReturnFrame();
    Exit;
  B1486:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 1500;
    D.Invoke(D.Target(7),16);
    Exit;
  B1500:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1508); goto B1508 end else begin D.Step(1506); goto B1506 end;
  B1506:
    PC := 1507;
    D.Enter(5,D.Frame^);
    Exit;
  B1507:
    D.ReturnFrame();
    Exit;
  B1508:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 1516;
    D.Invoke(D.Target(7),34);
    Exit;
  B1516:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1524); goto B1524 end else begin D.Step(1522); goto B1522 end;
  B1522:
    PC := 1523;
    D.Enter(5,D.Frame^);
    Exit;
  B1523:
    D.ReturnFrame();
    Exit;
  B1524:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(16);
    PC := 1534;
    D.Invoke(D.Target(7),34);
    Exit;
  B1534:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1542); goto B1542 end else begin D.Step(1540); goto B1540 end;
  B1540:
    PC := 1541;
    D.Enter(5,D.Frame^);
    Exit;
  B1541:
    D.ReturnFrame();
    Exit;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := v2 and (65535);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := SarLongInt(v5,16 and 31);
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := v8 and (65535);
    D.Words[D.Check(Int64(v7)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := SarLongInt(v11,16 and 31);
    D.Words[D.Check(Int64(v10)+3)] := v12;
    v13 := D.Pool()+14;
    v14 := D.Reserve(0);
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Store(v16);
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+1)];
    D.Store(v18);
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    D.Store(v20);
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    D.Store(v22);
    D.ResultWord(v13);
    D.ResultWord(19);
    D.ResultWord(v14);
    D.ResultWord(3);
    PC := 1591;
    D.Invoke(D.Target(13),12);
    Exit;
  B1591:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(2),4);
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v10;
    v11 := D.Pool()+19;
    v12 := D.Reserve(0);
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Store(v14);
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Store(v16);
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    D.Store(v18);
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    D.Store(v20);
    D.ResultWord(v11);
    D.ResultWord(19);
    D.ResultWord(v12);
    D.ResultWord(3);
    PC := 1630;
    D.Invoke(D.Target(13),12);
    Exit;
  B1630:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Check(Int64(v2)+31);
    v4 := SarLongInt(v3,5 and 31);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) * (v6));
    D.Words[D.Check(Int64(v1)+8)] := v7;
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 3;
    begin D.Step(1648); goto B1648 end;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1660;
    D.Invoke(D.Target(8),4);
    Exit;
  B1660:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1668); goto B1668 end else begin D.Step(1666); goto B1666 end;
  B1666:
    PC := 1667;
    D.Enter(6,D.Frame^);
    Exit;
  B1667:
    D.ReturnFrame();
    Exit;
  B1668:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1648); goto B1648 end else begin D.Step(1678); goto B1678 end;
  B1678:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 3;
    begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Global(6);
    D.Store(v1);
    v2 := D.Pool()+24;
    v3 := D.Pool()+25;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(v6);
    PC := 1701;
    D.Invoke(D.Target(7),2);
    Exit;
  B1701:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1711); goto B1711 end else begin D.Step(1709); goto B1709 end;
  B1709:
    PC := 1710;
    D.Enter(5,D.Frame^);
    Exit;
  B1710:
    D.ReturnFrame();
    Exit;
  B1711:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1718;
    D.Invoke(D.Target(6),2);
    Exit;
  B1718:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := Ord(v1 <> v4);
    if v5=0 then begin D.Step(1730); goto B1730 end else begin D.Step(1727); goto B1727 end;
  B1727:
    D.Trap('TRAP 72');
    Exit;
  B1730:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1736;
    D.Invoke(D.Target(7),16);
    Exit;
  B1736:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1744); goto B1744 end else begin D.Step(1742); goto B1742 end;
  B1742:
    PC := 1743;
    D.Enter(5,D.Frame^);
    Exit;
  B1743:
    D.ReturnFrame();
    Exit;
  B1744:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (9));
    v4 := D.Words[D.Check(D.Frame^+15)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1759;
    D.Invoke(D.Target(7),30);
    Exit;
  B1759:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1767); goto B1767 end else begin D.Step(1765); goto B1765 end;
  B1765:
    PC := 1766;
    D.Enter(5,D.Frame^);
    Exit;
  B1766:
    D.ReturnFrame();
    Exit;
  B1767:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 1772;
    D.Invoke(D.Target(7),4);
    Exit;
  B1772:
    v1 := D.ExternalWord(D.Target(7),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1780); goto B1780 end else begin D.Step(1778); goto B1778 end;
  B1778:
    PC := 1779;
    D.Enter(5,D.Frame^);
    Exit;
  B1779:
    D.ReturnFrame();
    Exit;
  B1780:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1683); goto B1683 end else begin D.Step(1790); goto B1790 end;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1794;
    D.Enter(9,D.Frame^);
    Exit;
  B1794:
    D.Words[D.Check(D.Frame^+15)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 3;
    begin D.Step(1799); goto B1799 end;
  B1799:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+15)];
    if (v3<0) or (v3>3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v9) + (v11));
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Check(D.Frame^+12);
    v16 := D.Check(D.Frame^+17);
    D.ResultWord(v7);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1826;
    D.Invoke(D.Target(4),23);
    Exit;
  B1826:
    D.Release(1);
    D.Words[D.Check(D.Frame^+16)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+19)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1884); goto B1884 end else begin D.Step(1842); goto B1842 end;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) + (7));
    v5 := SarLongInt(v4,3 and 31);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 1850;
    D.Enter(3,D.Frame^);
    Exit;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Check(D.Frame^+11);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := D.Check(Int64(v8)+31);
    v10 := SarLongInt(v9,5 and 31);
    Inc(D.Words[D.Check(v6)],v10);
    v11 := D.Check(D.Frame^+12);
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    Inc(D.Words[D.Check(v11)],v13);
    v14 := D.Words[D.Check(D.Frame^+16)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+16)] := v15;
    v16 := D.Words[D.Check(D.Frame^+19)];
    v17 := Ord(v15 > v16);
    if v17=0 then begin D.Step(1842); goto B1842 end else begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+18)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1799); goto B1799 end else begin D.Step(1894); goto B1894 end;
  B1894:
    PC := 1895;
    D.Enter(4,D.Frame^);
    Exit;
  B1895:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1896, B1905, B1911, B1916, B1925, B1934, B1950, B1958, B1975;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1896: goto B1896;
      1905: goto B1905;
      1911: goto B1911;
      1916: goto B1916;
      1925: goto B1925;
      1934: goto B1934;
      1950: goto B1950;
      1958: goto B1958;
      1975: goto B1975;
    else D.Trap('invalid continuation') end;
  B1896:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(12)] := 255;
    begin D.Step(1905); goto B1905 end;
  B1905:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(13)] := 7;
    begin D.Step(1911); goto B1911 end;
  B1911:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(9)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1925); goto B1925 end else begin D.Step(1916); goto B1916 end;
  B1916:
    v1 := D.Global(11);
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(7) - (v2));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1925); goto B1925 end;
  B1925:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1911); goto B1911 end else begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Global(11)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Global(9)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Global(9)] := v5;
    v6 := D.Words[D.Global(12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1950); goto B1950 end;
  B1950:
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(12)] := 3;
    begin D.Step(1958); goto B1958 end;
  B1958:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Global(9)];
    if (v3<0) or (v3>3) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 2147483520;
    v4 := D.Words[D.Global(9)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Global(9)] := v5;
    v6 := D.Words[D.Global(12)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1958); goto B1958 end else begin D.Step(1975); goto B1975 end;
  B1975:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    v2 := D.ExternalWord(D.Target(7),2);
    D.Words[D.Global(5)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    56..96: Routine3;
    97..142: Routine4;
    143..150: Routine5;
    151..158: Routine6;
    159..165: Routine7;
    166..172: Routine8;
    173..259: Routine9;
    260..323: Routine10;
    324..415: Routine11;
    416..475: Routine12;
    476..795: Routine13;
    796..1395: Routine1;
    1396..1895: Routine2;
    1896..1975: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
