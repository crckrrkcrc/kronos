unit ExAot610_GPHvis;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/GPHvis.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init610(var Image: TCodeModule);
procedure Run610(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init610(var Image: TCodeModule);
  const DataBytes: array[0..855] of Byte = (
    71,80,72,118,105,115,0,0,98,108,107,61,37,100,92,114,0,0,0,0,71,80,72,58,32,0,0,0,98,108,107,61,
    37,100,92,114,0,0,0,0,71,80,72,58,32,0,0,0,46,46,101,109,112,116,121,46,46,92,110,0,102,105,108,101,
    32,104,101,97,100,101,114,92,110,0,0,0,116,101,99,104,110,111,108,111,103,121,32,104,101,97,100,101,114,92,110,0,
    116,101,99,104,110,111,108,111,103,121,32,116,114,97,99,107,115,92,110,0,116,101,99,104,110,111,108,111,103,121,32,112,
    105,110,115,92,110,0,0,0,116,101,99,104,110,111,108,111,103,121,32,118,105,97,115,92,110,0,0,0,235,0,0,0,
    196,2,0,0,196,2,0,0,196,2,0,0,193,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,
    196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,
    196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,
    196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,194,2,0,0,
    196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,248,0,0,0,196,2,0,0,196,2,0,0,
    196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,196,2,0,0,5,1,0,0,
    81,1,0,0,207,1,0,0,57,2,0,0,196,2,0,0,112,105,110,58,32,37,56,115,32,37,50,100,32,40,37,52,
    100,44,37,52,100,41,0,0,32,116,121,112,101,32,37,50,100,32,32,100,114,105,108,32,37,50,100,92,110,0,0,0,
    32,32,32,32,32,108,97,121,101,114,115,32,102,111,114,32,112,105,110,32,37,123,125,44,32,102,111,114,32,115,105,103,
    110,97,108,32,37,123,125,44,0,0,0,0,32,116,114,97,99,107,32,116,121,112,101,32,37,50,100,92,110,0,0,0,
    42,42,42,42,42,42,32,99,111,109,112,111,110,101,110,116,32,115,101,99,116,105,111,110,32,37,56,115,32,40,37,52,
    100,44,37,52,100,41,32,114,111,116,61,37,49,100,32,42,42,42,42,42,42,92,110,0,99,104,105,112,32,116,121,112,
    101,32,37,56,115,92,110,0,88,45,115,101,103,109,101,110,116,32,37,52,100,46,46,37,52,100,32,37,52,100,44,32,
    115,122,61,37,50,100,92,110,0,0,0,0,89,45,115,101,103,109,101,110,116,32,37,52,100,46,46,37,52,100,32,37,
    52,100,44,32,115,122,61,37,50,100,92,110,0,0,0,0,118,101,99,116,111,114,32,32,40,37,52,100,44,37,52,100,
    41,46,46,40,37,52,100,44,37,52,100,41,44,32,115,122,61,37,50,100,92,110,0,0,118,105,97,115,32,40,37,52,
    100,44,37,52,100,41,32,116,121,112,101,61,37,50,100,92,110,0,0,0,141,4,0,0,201,4,0,0,75,5,0,0,
    117,5,0,0,120,5,0,0,120,5,0,0,5,5,0,0,46,46,102,114,101,101,46,46,0,0,0,0,42,42,42,42,
    42,42,32,115,105,103,110,97,108,32,115,101,99,116,105,111,110,32,37,56,115,32,42,42,42,42,42,42,92,110,0,0,
    71,80,72,58,32,0,0,0,71,80,72,58,32,0,0,0,116,6,0,0,47,6,0,0,32,0,0,0,216,0,0,0,
    200,2,0,0,114,3,0,0,121,4,0,0,124,5,0,0,11,0,0,0,4,0,0,0,10,0,0,0,4,0,0,0,
    9,0,0,0,4,0,0,0,6,0,0,0,0,4,0,0,5,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'GPHvis'; Path := Name+'.pas';
    Pool := 196; Procs := 8; Code := Procs;
    Multi := 5; Extra := 1068;
    Globals := 17; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 609;
    Imports[1].Target := 843;
    Imports[2].Target := 844;
    Imports[3].Target := 849;
  end end;

procedure Run610(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B32, B37, B38, B45, B57, B70, B77, B80, B85, B103, B107, B110, B113, B116, B131, B138, B150, B163, B170, B173, B178, B199, B206, B215;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      32: goto B32;
      37: goto B37;
      38: goto B38;
      45: goto B45;
      57: goto B57;
      70: goto B70;
      77: goto B77;
      80: goto B80;
      85: goto B85;
      103: goto B103;
      107: goto B107;
      110: goto B110;
      113: goto B113;
      116: goto B116;
      131: goto B131;
      138: goto B138;
      150: goto B150;
      163: goto B163;
      170: goto B170;
      173: goto B173;
      178: goto B178;
      199: goto B199;
      206: goto B206;
      215: goto B215;
    else D.Trap('invalid continuation') end;
  B32:
    D.Reserve(3);
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(38); goto B38 end else begin D.Step(37); goto B37 end;
  B37:
    D.ReturnFrame();
    Exit;
  B38:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 > 4095);
    if v2=0 then begin D.Step(80); goto B80 end else begin D.Step(45); goto B45 end;
  B45:
    v1 := D.Pool()+2;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 57;
    D.Invoke(D.Target(1),12);
    Exit;
  B57:
    D.Release(1);
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 70;
    D.Invoke(D.Target(3),11);
    Exit;
  B70:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 77;
    D.Invoke(D.Target(3),13);
    Exit;
  B77:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(80); goto B80 end;
  B80:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(103); goto B103 end else begin D.Step(85); goto B85 end;
  B85:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(3)];
    if (v3<0) or (v3>4095) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v4);
    v5 := D.Global(3);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Global(8);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(107); goto B107 end;
  B103:
    v1 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.ResultWord(v2);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(116); goto B116 end else begin D.Step(113); goto B113 end;
  B113:
    D.Words[D.Global(4)] := 1;
    D.ReturnFrame();
    Exit;
  B116:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(215); goto B215 end else begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 > 4095);
    if v2=0 then begin D.Step(173); goto B173 end else begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 150;
    D.Invoke(D.Target(1),12);
    Exit;
  B150:
    D.Release(1);
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4096);
    PC := 163;
    D.Invoke(D.Target(3),11);
    Exit;
  B163:
    v1 := D.Pool()+10;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 170;
    D.Invoke(D.Target(3),13);
    Exit;
  B170:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(199); goto B199 end else begin D.Step(178); goto B178 end;
  B178:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Global(3)];
    if (v4<0) or (v4>4095) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Global(3);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Global(8);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(206); goto B206 end;
  B199:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>127) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(131); goto B131 end else begin D.Step(215); goto B215 end;
  B215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B216, B222, B232, B235, B245, B248, B258, B261, B272, B337, B348, B352, B401, B408, B435, B442, B461, B463, B474, B478, B567, B569, B580, B584, B641, B648, B676, B683, B703, B705, B706, B707, B708, B709;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42: LongInt;
  begin
    case PC of
      216: goto B216;
      222: goto B222;
      232: goto B232;
      235: goto B235;
      245: goto B245;
      248: goto B248;
      258: goto B258;
      261: goto B261;
      272: goto B272;
      337: goto B337;
      348: goto B348;
      352: goto B352;
      401: goto B401;
      408: goto B408;
      435: goto B435;
      442: goto B442;
      461: goto B461;
      463: goto B463;
      474: goto B474;
      478: goto B478;
      567: goto B567;
      569: goto B569;
      580: goto B580;
      584: goto B584;
      641: goto B641;
      648: goto B648;
      676: goto B676;
      683: goto B683;
      703: goto B703;
      705: goto B705;
      706: goto B706;
      707: goto B707;
      708: goto B708;
      709: goto B709;
    else D.Trap('invalid continuation') end;
  B216:
    D.Reserve(4);
    v1 := D.Pool()+39;
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord((v2>=0) and (v2<=52));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(707); goto B707 end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B235:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 245;
    D.Invoke(D.Target(1),12);
    Exit;
  B245:
    begin D.Step(708); goto B708 end;
  B248:
    v1 := D.Pool()+15;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 258;
    D.Invoke(D.Target(1),12);
    Exit;
  B258:
    begin D.Step(708); goto B708 end;
  B261:
    v1 := D.Pool()+19;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 272;
    D.Invoke(D.Target(1),12);
    Exit;
  B272:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Bytes[D.ByteIndex(v3,3)];
    v5 := LongInt(Cardinal(v4) shl (8 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.ExternalAddress(D.Target(4),2)] := v6;
    v7 := D.ExternalWord(D.Target(4),3);
    v8 := D.Words[D.Global(5)];
    v9 := D.Bytes[D.ByteIndex(v8,4)];
    v10 := D.Words[D.Global(5)];
    v11 := D.Bytes[D.ByteIndex(v10,5)];
    v12 := LongInt(Cardinal(v11) shl (8 and 31));
    v13 := LongInt(Int64(v9) + (v12));
    D.Words[D.Check(Int64(v7)+0)] := v13;
    v14 := D.ExternalWord(D.Target(4),3);
    v15 := D.Words[D.Global(5)];
    v16 := D.Bytes[D.ByteIndex(v15,6)];
    v17 := D.Words[D.Global(5)];
    v18 := D.Bytes[D.ByteIndex(v17,7)];
    v19 := LongInt(Cardinal(v18) shl (8 and 31));
    v20 := LongInt(Int64(v16) + (v19));
    D.Words[D.Check(Int64(v14)+1)] := v20;
    v21 := D.Words[D.Global(5)];
    v22 := D.Bytes[D.ByteIndex(v21,8)];
    v23 := D.Words[D.Global(5)];
    v24 := D.Bytes[D.ByteIndex(v23,9)];
    v25 := LongInt(Cardinal(v24) shl (8 and 31));
    v26 := LongInt(Int64(v22) + (v25));
    D.Words[D.ExternalAddress(D.Target(4),4)] := v26;
    v27 := D.Words[D.Global(5)];
    v28 := D.Bytes[D.ByteIndex(v27,10)];
    v29 := D.Words[D.Global(5)];
    v30 := D.Bytes[D.ByteIndex(v29,11)];
    v31 := LongInt(Cardinal(v30) shl (8 and 31));
    v32 := LongInt(Int64(v28) + (v31));
    D.Words[D.ExternalAddress(D.Target(4),5)] := v32;
    begin D.Step(708); goto B708 end;
  B337:
    v1 := D.Pool()+24;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 348;
    D.Invoke(D.Target(1),12);
    Exit;
  B348:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(352); goto B352 end;
  B352:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v6) + (2));
    if (v7<0) or (v7>127) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v7)];
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v11) + (3));
    if (v12<0) or (v12>127) then D.Trap('range');
    v13 := D.Bytes[D.ByteIndex(v9,v12)];
    v14 := LongInt(Cardinal(v13) shl (8 and 31));
    v15 := LongInt(Int64(v8) + (v14));
    D.Words[D.Check(Int64(v3)+0)] := v15;
    v16 := D.Words[D.Global(5)];
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := LongInt(Int64(v17) + (v17));
    v19 := D.Check(Int64(v18)+34);
    if (v19<0) or (v19>127) then D.Trap('range');
    v20 := D.Bytes[D.ByteIndex(v16,v19)];
    D.Words[D.Check(D.Frame^+5)] := v20;
    v21 := Ord(v20 >= 128);
    if v21=0 then begin D.Step(408); goto B408 end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(256);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(408); goto B408 end;
  B408:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := D.Check(Int64(v7)+35);
    if (v8<0) or (v8>127) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := Ord(v9 >= 128);
    if v10=0 then begin D.Step(442); goto B442 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(256);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(442); goto B442 end;
  B442:
    v1 := D.ExternalWord(D.Target(4),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(352); goto B352 end else begin D.Step(461); goto B461 end;
  B461:
    begin D.Step(708); goto B708 end;
  B463:
    v1 := D.Pool()+29;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 474;
    D.Invoke(D.Target(1),12);
    Exit;
  B474:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(478); goto B478 end;
  B478:
    v1 := D.ExternalWord(D.Target(4),7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v7) + (2));
    if (v8<0) or (v8>127) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v5,v8)];
    v10 := D.Words[D.Global(5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (v11));
    v13 := LongInt(Int64(v12) + (3));
    if (v13<0) or (v13>127) then D.Trap('range');
    v14 := D.Bytes[D.ByteIndex(v10,v13)];
    v15 := LongInt(Cardinal(v14) shl (8 and 31));
    v16 := LongInt(Int64(v9) + (v15));
    D.Words[D.Check(Int64(v4)+0)] := v16;
    v17 := D.ExternalWord(D.Target(4),7);
    v18 := D.Words[D.Check(D.Frame^+4)];
    if (v18<0) or (v18>15) then D.Trap('range');
    v19 := LongInt(Int64(v18) + (v18));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Global(5)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := LongInt(Int64(v22) + (v22));
    v24 := D.Check(Int64(v23)+34);
    if (v24<0) or (v24>127) then D.Trap('range');
    v25 := D.Bytes[D.ByteIndex(v21,v24)];
    v26 := D.Words[D.Global(5)];
    v27 := D.Words[D.Check(D.Frame^+4)];
    v28 := LongInt(Int64(v27) + (v27));
    v29 := D.Check(Int64(v28)+35);
    if (v29<0) or (v29>127) then D.Trap('range');
    v30 := D.Bytes[D.ByteIndex(v26,v29)];
    v31 := LongInt(Cardinal(v30) shl (8 and 31));
    v32 := LongInt(Int64(v25) + (v31));
    D.Words[D.Check(Int64(v20)+1)] := v32;
    v33 := D.Words[D.Global(5)];
    v34 := D.Bytes[D.ByteIndex(v33,66)];
    v35 := D.Words[D.Global(5)];
    v36 := D.Bytes[D.ByteIndex(v35,67)];
    v37 := LongInt(Cardinal(v36) shl (8 and 31));
    v38 := LongInt(Int64(v34) + (v37));
    D.Words[D.ExternalAddress(D.Target(4),9)] := v38;
    v39 := D.Words[D.Check(D.Frame^+4)];
    v40 := LongInt(Int64(v39) + (1));
    D.Words[D.Check(D.Frame^+4)] := v40;
    v41 := D.Words[D.Check(D.Frame^+7)];
    v42 := Ord(v40 > v41);
    if v42=0 then begin D.Step(478); goto B478 end else begin D.Step(567); goto B567 end;
  B567:
    begin D.Step(708); goto B708 end;
  B569:
    v1 := D.Pool()+34;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 580;
    D.Invoke(D.Target(1),12);
    Exit;
  B580:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(584); goto B584 end;
  B584:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (2));
    if (v7<0) or (v7>127) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    v9 := v8 and (15);
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.ExternalWord(D.Target(4),8);
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>15) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Global(5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v15) + (2));
    if (v16<0) or (v16>127) then D.Trap('range');
    v17 := D.Bytes[D.ByteIndex(v14,v16)];
    v18 := SarLongInt(v17,4 and 31);
    D.Words[D.Check(Int64(v13)+1)] := v18;
    v19 := D.Words[D.Global(5)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := LongInt(Int64(v20) + (v20));
    v22 := D.Check(Int64(v21)+18);
    if (v22<0) or (v22>127) then D.Trap('range');
    v23 := D.Bytes[D.ByteIndex(v19,v22)];
    D.Words[D.Check(D.Frame^+5)] := v23;
    v24 := Ord(v23 >= 128);
    if v24=0 then begin D.Step(648); goto B648 end else begin D.Step(641); goto B641 end;
  B641:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(256);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(648); goto B648 end;
  B648:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Global(5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := D.Check(Int64(v8)+19);
    if (v9<0) or (v9>127) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v6,v9)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := Ord(v10 >= 128);
    if v11=0 then begin D.Step(683); goto B683 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(256);
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(683); goto B683 end;
  B683:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(584); goto B584 end else begin D.Step(703); goto B703 end;
  B703:
    begin D.Step(708); goto B708 end;
  B705:
    D.ReturnFrame();
    Exit;
  B706:
    D.ReturnFrame();
    Exit;
  B707:
    v1 := D.Argument();
    begin D.Step(708); goto B708 end;
  B708:
    PC := 709;
    D.Enter(2,D.Frame^);
    Exit;
  B709:
    begin D.Step(222); goto B222 end;
  end;
  procedure Routine4;
  label B712, B721, B743, B751, B761, B767, B776, B814, B839, B860, B879;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      712: goto B712;
      721: goto B721;
      743: goto B743;
      751: goto B751;
      761: goto B761;
      767: goto B767;
      776: goto B776;
      814: goto B814;
      839: goto B839;
      860: goto B860;
      879: goto B879;
    else D.Trap('invalid continuation') end;
  B712:
    D.Reserve(3);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(721); goto B721 end;
  B721:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (10));
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(721); goto B721 end else begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 32);
    if v4=0 then begin D.Step(767); goto B767 end else begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(751); goto B751 end else begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Pool()+92;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(5)];
    v5 := D.Bytes[D.ByteIndex(v4,18)];
    D.Store(v5);
    v6 := D.Words[D.Global(5)];
    v7 := D.Bytes[D.ByteIndex(v6,6)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Bytes[D.ByteIndex(v8,7)];
    v10 := LongInt(Cardinal(v9) shl (8 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Store(v11);
    v12 := D.Words[D.Global(5)];
    v13 := D.Bytes[D.ByteIndex(v12,8)];
    v14 := D.Words[D.Global(5)];
    v15 := D.Bytes[D.ByteIndex(v14,9)];
    v16 := LongInt(Cardinal(v15) shl (8 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    D.Store(v17);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 814;
    D.Invoke(D.Target(1),12);
    Exit;
  B814:
    D.Release(4);
    v1 := D.Pool()+98;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    v4 := D.Bytes[D.ByteIndex(v3,2)];
    v5 := v4 and (15);
    D.Store(v5);
    v6 := D.Words[D.Global(5)];
    v7 := D.Bytes[D.ByteIndex(v6,2)];
    v8 := SarLongInt(v7,4 and 31);
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 839;
    D.Invoke(D.Target(1),12);
    Exit;
  B839:
    D.Release(2);
    v1 := D.Pool()+104;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    v4 := D.Bytes[D.ByteIndex(v3,3)];
    D.Store(v4);
    v5 := D.Words[D.Global(5)];
    v6 := D.Bytes[D.ByteIndex(v5,5)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(40);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 860;
    D.Invoke(D.Target(1),12);
    Exit;
  B860:
    D.Release(2);
    v1 := D.Pool()+115;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    v4 := D.Bytes[D.ByteIndex(v3,4)];
    v5 := v4 and (15);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 879;
    D.Invoke(D.Target(1),12);
    Exit;
  B879:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B882, B884, B891, B899, B900, B902, B910, B911, B915, B937, B945, B955, B961, B970, B975, B979, B1001, B1009, B1019, B1025, B1034, B1078, B1092, B1095, B1103, B1110, B1118, B1119, B1121, B1129, B1134, B1137, B1138, B1139, B1141, B1142;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      882: goto B882;
      884: goto B884;
      891: goto B891;
      899: goto B899;
      900: goto B900;
      902: goto B902;
      910: goto B910;
      911: goto B911;
      915: goto B915;
      937: goto B937;
      945: goto B945;
      955: goto B955;
      961: goto B961;
      970: goto B970;
      975: goto B975;
      979: goto B979;
      1001: goto B1001;
      1009: goto B1009;
      1019: goto B1019;
      1025: goto B1025;
      1034: goto B1034;
      1078: goto B1078;
      1092: goto B1092;
      1095: goto B1095;
      1103: goto B1103;
      1110: goto B1110;
      1118: goto B1118;
      1119: goto B1119;
      1121: goto B1121;
      1129: goto B1129;
      1134: goto B1134;
      1137: goto B1137;
      1138: goto B1138;
      1139: goto B1139;
      1141: goto B1141;
      1142: goto B1142;
    else D.Trap('invalid continuation') end;
  B882:
    D.Reserve(4);
    begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(902); goto B902 end else begin D.Step(891); goto B891 end;
  B891:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(902); goto B902 end else begin D.Step(899); goto B899 end;
  B899:
    PC := 900;
    D.Enter(2,D.Frame^);
    Exit;
  B900:
    begin D.Step(884); goto B884 end;
  B902:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 32);
    if v3=0 then begin D.Step(911); goto B911 end else begin D.Step(910); goto B910 end;
  B910:
    D.ReturnFrame();
    Exit;
  B911:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(915); goto B915 end else begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Global(9)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 32);
    if v4=0 then begin D.Step(961); goto B961 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(945); goto B945 end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Global(9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(1141); goto B1141 end else begin D.Step(975); goto B975 end;
  B975:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(979); goto B979 end;
  B979:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (10));
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(979); goto B979 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Global(10)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 32);
    if v4=0 then begin D.Step(1025); goto B1025 end else begin D.Step(1019); goto B1019 end;
  B1019:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1009); goto B1009 end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Pool()+120;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    v4 := D.Words[D.Global(5)];
    v5 := D.Bytes[D.ByteIndex(v4,20)];
    v6 := D.Words[D.Global(5)];
    v7 := D.Bytes[D.ByteIndex(v6,21)];
    v8 := LongInt(Cardinal(v7) shl (8 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    D.Store(v9);
    v10 := D.Words[D.Global(5)];
    v11 := D.Bytes[D.ByteIndex(v10,22)];
    v12 := D.Words[D.Global(5)];
    v13 := D.Bytes[D.ByteIndex(v12,23)];
    v14 := LongInt(Cardinal(v13) shl (8 and 31));
    v15 := LongInt(Int64(v11) + (v14));
    D.Store(v15);
    v16 := D.Words[D.Global(5)];
    v17 := D.Bytes[D.ByteIndex(v16,18)];
    v18 := v17 and (3);
    D.Store(v18);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 1078;
    D.Invoke(D.Target(1),12);
    Exit;
  B1078:
    D.Release(4);
    v1 := D.Pool()+134;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1092;
    D.Invoke(D.Target(1),12);
    Exit;
  B1092:
    D.Release(1);
    PC := 1095;
    D.Enter(2,D.Frame^);
    Exit;
  B1095:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 36);
    if v3=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1110); goto B1110 end;
  B1110:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1118); goto B1118 end;
  B1118:
    PC := 1119;
    D.Enter(2,D.Frame^);
    Exit;
  B1119:
    begin D.Step(1095); goto B1095 end;
  B1121:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 32);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1134); goto B1134 end end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    begin D.Step(1134); goto B1134 end;
  B1134:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(884); goto B884 end else begin D.Step(1137); goto B1137 end;
  B1137:
    PC := 1138;
    D.Enter(4,D.Frame^);
    Exit;
  B1138:
    PC := 1139;
    D.Enter(2,D.Frame^);
    Exit;
  B1139:
    begin D.Step(1095); goto B1095 end;
  B1141:
    PC := 1142;
    D.Enter(2,D.Frame^);
    Exit;
  B1142:
    begin D.Step(884); goto B884 end;
  end;
  procedure Routine6;
  label B1145, B1162, B1165, B1222, B1225, B1282, B1285, B1352, B1355, B1394, B1397, B1398, B1399, B1400, B1403;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      1145: goto B1145;
      1162: goto B1162;
      1165: goto B1165;
      1222: goto B1222;
      1225: goto B1225;
      1282: goto B1282;
      1285: goto B1285;
      1352: goto B1352;
      1355: goto B1355;
      1394: goto B1394;
      1397: goto B1397;
      1398: goto B1398;
      1399: goto B1399;
      1400: goto B1400;
      1403: goto B1403;
    else D.Trap('invalid continuation') end;
  B1145:
    D.Reserve(4);
    v1 := D.Pool()+173;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Bytes[D.ByteIndex(v2,1)];
    v4 := LongInt(Int64(v3) - (33));
    v5 := Ord((v4>=0) and (v4<=6));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1165:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Pool()+138;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(5)];
    v7 := D.Bytes[D.ByteIndex(v6,6)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Bytes[D.ByteIndex(v8,7)];
    v10 := LongInt(Cardinal(v9) shl (8 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Store(v11);
    v12 := D.Words[D.Global(5)];
    v13 := D.Bytes[D.ByteIndex(v12,8)];
    v14 := D.Words[D.Global(5)];
    v15 := D.Bytes[D.ByteIndex(v14,9)];
    v16 := LongInt(Cardinal(v15) shl (8 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    D.Store(v17);
    v18 := D.Words[D.Global(5)];
    v19 := D.Bytes[D.ByteIndex(v18,4)];
    v20 := D.Words[D.Global(5)];
    v21 := D.Bytes[D.ByteIndex(v20,5)];
    v22 := LongInt(Cardinal(v21) shl (8 and 31));
    v23 := LongInt(Int64(v19) + (v22));
    D.Store(v23);
    v24 := D.ExternalWord(D.Target(4),6);
    v25 := D.Words[D.Check(D.Frame^+5)];
    if (v25<0) or (v25>15) then D.Trap('range');
    v26 := D.Check(Int64(v24)+Int64(v25)*3);
    v27 := D.Words[D.Check(Int64(v26)+0)];
    D.Store(v27);
    D.ResultWord(v4);
    D.ResultWord(32);
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 1222;
    D.Invoke(D.Target(1),12);
    Exit;
  B1222:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B1225:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Pool()+147;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(5)];
    v7 := D.Bytes[D.ByteIndex(v6,6)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Bytes[D.ByteIndex(v8,7)];
    v10 := LongInt(Cardinal(v9) shl (8 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Store(v11);
    v12 := D.Words[D.Global(5)];
    v13 := D.Bytes[D.ByteIndex(v12,8)];
    v14 := D.Words[D.Global(5)];
    v15 := D.Bytes[D.ByteIndex(v14,9)];
    v16 := LongInt(Cardinal(v15) shl (8 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    D.Store(v17);
    v18 := D.Words[D.Global(5)];
    v19 := D.Bytes[D.ByteIndex(v18,4)];
    v20 := D.Words[D.Global(5)];
    v21 := D.Bytes[D.ByteIndex(v20,5)];
    v22 := LongInt(Cardinal(v21) shl (8 and 31));
    v23 := LongInt(Int64(v19) + (v22));
    D.Store(v23);
    v24 := D.ExternalWord(D.Target(4),6);
    v25 := D.Words[D.Check(D.Frame^+5)];
    if (v25<0) or (v25>15) then D.Trap('range');
    v26 := D.Check(Int64(v24)+Int64(v25)*3);
    v27 := D.Words[D.Check(Int64(v26)+0)];
    D.Store(v27);
    D.ResultWord(v4);
    D.ResultWord(32);
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 1282;
    D.Invoke(D.Target(1),12);
    Exit;
  B1282:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B1285:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Pool()+156;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(5)];
    v7 := D.Bytes[D.ByteIndex(v6,4)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Bytes[D.ByteIndex(v8,5)];
    v10 := LongInt(Cardinal(v9) shl (8 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Store(v11);
    v12 := D.Words[D.Global(5)];
    v13 := D.Bytes[D.ByteIndex(v12,6)];
    v14 := D.Words[D.Global(5)];
    v15 := D.Bytes[D.ByteIndex(v14,7)];
    v16 := LongInt(Cardinal(v15) shl (8 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    D.Store(v17);
    v18 := D.Words[D.Global(5)];
    v19 := D.Bytes[D.ByteIndex(v18,8)];
    v20 := D.Words[D.Global(5)];
    v21 := D.Bytes[D.ByteIndex(v20,9)];
    v22 := LongInt(Cardinal(v21) shl (8 and 31));
    v23 := LongInt(Int64(v19) + (v22));
    D.Store(v23);
    v24 := D.Words[D.Global(5)];
    v25 := D.Bytes[D.ByteIndex(v24,10)];
    v26 := D.Words[D.Global(5)];
    v27 := D.Bytes[D.ByteIndex(v26,11)];
    v28 := LongInt(Cardinal(v27) shl (8 and 31));
    v29 := LongInt(Int64(v25) + (v28));
    D.Store(v29);
    v30 := D.ExternalWord(D.Target(4),6);
    v31 := D.Words[D.Check(D.Frame^+5)];
    if (v31<0) or (v31>15) then D.Trap('range');
    v32 := D.Check(Int64(v30)+Int64(v31)*3);
    v33 := D.Words[D.Check(Int64(v32)+0)];
    D.Store(v33);
    D.ResultWord(v4);
    D.ResultWord(38);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 1352;
    D.Invoke(D.Target(1),12);
    Exit;
  B1352:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  B1355:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,3)];
    v3 := v2 and (15);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Pool()+166;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(5)];
    v7 := D.Bytes[D.ByteIndex(v6,4)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Bytes[D.ByteIndex(v8,5)];
    v10 := LongInt(Cardinal(v9) shl (8 and 31));
    v11 := LongInt(Int64(v7) + (v10));
    D.Store(v11);
    v12 := D.Words[D.Global(5)];
    v13 := D.Bytes[D.ByteIndex(v12,6)];
    v14 := D.Words[D.Global(5)];
    v15 := D.Bytes[D.ByteIndex(v14,7)];
    v16 := LongInt(Cardinal(v15) shl (8 and 31));
    v17 := LongInt(Int64(v13) + (v16));
    D.Store(v17);
    v18 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v18);
    D.ResultWord(v4);
    D.ResultWord(25);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 1394;
    D.Invoke(D.Target(1),12);
    Exit;
  B1394:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B1397:
    PC := 1398;
    D.Enter(4,D.Frame^);
    Exit;
  B1398:
    D.ReturnFrame();
    Exit;
  B1399:
    v1 := D.Argument();
    begin D.Step(1400); goto B1400 end;
  B1400:
    D.Trap('TRAP 69');
    Exit;
  B1403:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1404, B1406, B1410, B1418, B1419, B1421, B1424, B1425, B1429, B1451, B1459, B1469, B1475, B1484, B1490, B1496, B1509, B1512, B1516, B1524, B1532, B1540, B1548, B1556, B1564, B1565, B1567, B1570, B1576, B1579, B1580, B1581;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1404: goto B1404;
      1406: goto B1406;
      1410: goto B1410;
      1418: goto B1418;
      1419: goto B1419;
      1421: goto B1421;
      1424: goto B1424;
      1425: goto B1425;
      1429: goto B1429;
      1451: goto B1451;
      1459: goto B1459;
      1469: goto B1469;
      1475: goto B1475;
      1484: goto B1484;
      1490: goto B1490;
      1496: goto B1496;
      1509: goto B1509;
      1512: goto B1512;
      1516: goto B1516;
      1524: goto B1524;
      1532: goto B1532;
      1540: goto B1540;
      1548: goto B1548;
      1556: goto B1556;
      1564: goto B1564;
      1565: goto B1565;
      1567: goto B1567;
      1570: goto B1570;
      1576: goto B1576;
      1579: goto B1579;
      1580: goto B1580;
      1581: goto B1581;
    else D.Trap('invalid continuation') end;
  B1404:
    D.Reserve(2);
    begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(1421); goto B1421 end else begin D.Step(1418); goto B1418 end;
  B1418:
    PC := 1419;
    D.Enter(2,D.Frame^);
    Exit;
  B1419:
    begin D.Step(1406); goto B1406 end;
  B1421:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1425); goto B1425 end else begin D.Step(1424); goto B1424 end;
  B1424:
    D.ReturnFrame();
    Exit;
  B1425:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 7;
    begin D.Step(1429); goto B1429 end;
  B1429:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (4));
    if (v5<0) or (v5>127) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1429); goto B1429 end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Global(11)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 7;
    begin D.Step(1459); goto B1459 end;
  B1459:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <= 32);
    if v4=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1469); goto B1469 end;
  B1469:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(1475); goto B1475 end;
  B1475:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1459); goto B1459 end else begin D.Step(1484); goto B1484 end;
  B1484:
    v1 := D.Words[D.Global(11)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1490); goto B1490 end;
  B1490:
    v1 := D.Words[D.Global(11)];
    v2 := D.Pool()+180;
    D.ForwardWords(v1,v2,3);
    begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.Pool()+183;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(11)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1509;
    D.Invoke(D.Target(1),12);
    Exit;
  B1509:
    D.Release(1);
    PC := 1512;
    D.Enter(2,D.Frame^);
    Exit;
  B1512:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1516); goto B1516 end;
  B1516:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 32);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 33);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1532); goto B1532 end;
  B1532:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 34);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1540); goto B1540 end;
  B1540:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 35);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 36);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1556); goto B1556 end;
  B1556:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 39);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1564); goto B1564 end;
  B1564:
    PC := 1565;
    D.Enter(2,D.Frame^);
    Exit;
  B1565:
    begin D.Step(1512); goto B1512 end;
  B1567:
    v1 := D.Words[D.Global(4)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1576); goto B1576 end end else begin D.Step(1570); goto B1570 end;
  B1570:
    v1 := D.Words[D.Global(5)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 32);
    D.ResultWord(v3);
    begin D.Step(1576); goto B1576 end;
  B1576:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1579); goto B1579 end;
  B1579:
    PC := 1580;
    D.Enter(6,D.Frame^);
    Exit;
  B1580:
    PC := 1581;
    D.Enter(2,D.Frame^);
    Exit;
  B1581:
    begin D.Step(1512); goto B1512 end;
  end;
  procedure Routine1;
  label B1583, B1608, B1616, B1623, B1629, B1637, B1638, B1639, B1640, B1644, B1651;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1583: goto B1583;
      1608: goto B1608;
      1616: goto B1616;
      1623: goto B1623;
      1629: goto B1629;
      1637: goto B1637;
      1638: goto B1638;
      1639: goto B1639;
      1640: goto B1640;
      1644: goto B1644;
      1651: goto B1651;
    else D.Trap('invalid continuation') end;
  B1583:
    D.Reserve(3);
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
    v7 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>31) then D.Trap('range');
    v10 := LongInt(Int64(v9) + (4));
    v11 := SarLongInt(v10,2 and 31);
    D.ForwardWords(v7,v8,v11);
    PC := 1608;
    D.Invoke(D.Target(3),1);
    Exit;
  B1608:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1616;
    D.Invoke(D.Target(3),4);
    Exit;
  B1616:
    v1 := D.Pool()+192;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1623;
    D.Invoke(D.Target(3),13);
    Exit;
  B1623:
    D.Words[D.Global(4)] := 0;
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1629;
    D.Invoke(D.Target(3),9);
    Exit;
  B1629:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(3)] := 4096;
    D.Words[D.Global(7)] := 0;
    PC := 1637;
    D.Enter(2,D.Frame^);
    Exit;
  B1637:
    PC := 1638;
    D.Enter(3,D.Frame^);
    Exit;
  B1638:
    PC := 1639;
    D.Enter(5,D.Frame^);
    Exit;
  B1639:
    PC := 1640;
    D.Enter(7,D.Frame^);
    Exit;
  B1640:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 1644;
    D.Invoke(D.Target(3),2);
    Exit;
  B1644:
    v1 := D.Pool()+194;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1651;
    D.Invoke(D.Target(3),13);
    Exit;
  B1651:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1652;
  begin
    case PC of
      1652: goto B1652;
    else D.Trap('invalid continuation') end;
  B1652:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    32..215: Routine2;
    216..709: Routine3;
    712..879: Routine4;
    882..1142: Routine5;
    1145..1403: Routine6;
    1404..1581: Routine7;
    1583..1651: Routine1;
    1652..1652: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
