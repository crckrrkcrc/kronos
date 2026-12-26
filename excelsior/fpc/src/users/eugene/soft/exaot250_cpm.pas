unit ExAot250_cpm;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from soft/cpm.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init250(var Image: TCodeModule);
procedure Run250(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init250(var Image: TCodeModule);
  const DataBytes: array[0..315] of Byte = (
    99,112,109,0,1,0,0,0,4,0,0,0,7,0,0,0,2,0,0,0,5,0,0,0,8,0,0,0,3,0,0,0,
    6,0,0,0,73,79,32,101,114,114,111,114,46,92,110,0,84,111,111,32,109,97,110,121,32,102,105,108,101,115,46,46,
    46,92,110,0,68,105,114,101,99,116,111,114,121,32,111,118,101,114,102,108,111,119,46,46,46,92,110,0,32,37,51,100,
    0,0,0,0,37,115,92,110,0,0,0,0,68,105,114,101,99,116,111,114,121,32,102,111,114,32,67,80,77,32,109,101,
    100,105,97,58,92,110,0,0,32,32,32,37,45,56,115,46,37,51,115,32,32,37,50,100,32,32,0,0,32,82,79,0,
    32,82,87,0,32,83,89,83,0,0,0,0,32,68,73,82,0,0,0,0,32,97,114,99,104,105,118,101,0,0,0,0,
    92,110,0,0,37,50,100,32,102,105,108,101,115,32,102,111,117,110,100,46,92,110,0,0,37,115,46,37,115,0,0,0,
    37,115,92,110,0,0,0,0,119,0,0,0,47,100,101,118,47,100,107,48,0,0,0,0,114,99,0,0,100,8,0,0,
    48,0,0,0,68,0,0,0,106,0,0,0,190,0,0,0,151,5,0,0,19,3,0,0,250,5,0,0,61,6,0,0,
    171,6,0,0,118,7,0,0,219,7,0,0,5,0,0,0,0,1,0,0,2,0,0,0,160,115,0,0);

  begin with Image do begin
    Name := 'cpm'; Path := Name+'.pas';
    Pool := 63; Procs := 12; Code := Procs;
    Multi := 2; Extra := 29856;
    Globals := 13; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 36;
    Imports[2].Target := 7;
  end end;

procedure Run250(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B48, B54, B64, B67;
  var v1, v2: LongInt;
  begin
    case PC of
      48: goto B48;
      54: goto B54;
      64: goto B64;
      67: goto B67;
    else D.Trap('invalid continuation') end;
  B48:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(67); goto B67 end else begin D.Step(54); goto B54 end;
  B54:
    v1 := D.Pool()+9;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 64;
    D.Invoke(D.Target(1),5);
    Exit;
  B64:
    D.Finished^ := True;
    Exit;
  B67:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B68, B95, B96, B104, B105;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      68: goto B68;
      95: goto B95;
      96: goto B96;
      104: goto B104;
      105: goto B105;
    else D.Trap('invalid continuation') end;
  B68:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,3 and 31);
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := D.Pool()+1;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (7);
    if (v7<0) or (v7>7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := LongInt(Int64(v4) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Cardinal(v12) shl (10 and 31));
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(0);
    PC := 95;
    D.Invoke(D.Target(2),16);
    Exit;
  B95:
    PC := 96;
    D.Enter(1,D.Frame^);
    Exit;
  B96:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1024);
    PC := 104;
    D.Invoke(D.Target(2),30);
    Exit;
  B104:
    PC := 105;
    D.Enter(1,D.Frame^);
    Exit;
  B105:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B106, B130, B146, B162, B176, B178, B187;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      106: goto B106;
      130: goto B130;
      146: goto B146;
      162: goto B162;
      176: goto B176;
      178: goto B178;
      187: goto B187;
    else D.Trap('invalid continuation') end;
  B106:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 2+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := 2+1;
    v9 := D.Reserve(v8);
    D.Words[D.Check(D.Frame^+4)] := v9;
    D.CopyWords(v9,v7,v8);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v10 := D.Words[D.Global(3)];
    v11 := LongInt(Int64(v10) - (1));
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := Ord(v11 >= 0);
    if v12=0 then begin D.Step(187); goto B187 end else begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(178); goto B178 end else begin D.Step(146); goto B146 end;
  B146:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (5));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(178); goto B178 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(178); goto B178 end else begin D.Step(176); goto B176 end;
  B176:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B178:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(130); goto B130 end else begin D.Step(187); goto B187 end;
  B187:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B190, B204, B206, B211, B226, B240, B270, B278, B308, B314, B319, B329, B340, B342, B347, B357, B368, B372, B378, B384, B395, B399, B409, B433, B467, B476, B542, B555, B571, B584, B600, B613, B629, B694, B746, B766, B776, B786;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      190: goto B190;
      204: goto B204;
      206: goto B206;
      211: goto B211;
      226: goto B226;
      240: goto B240;
      270: goto B270;
      278: goto B278;
      308: goto B308;
      314: goto B314;
      319: goto B319;
      329: goto B329;
      340: goto B340;
      342: goto B342;
      347: goto B347;
      357: goto B357;
      368: goto B368;
      372: goto B372;
      378: goto B378;
      384: goto B384;
      395: goto B395;
      399: goto B399;
      409: goto B409;
      433: goto B433;
      467: goto B467;
      476: goto B476;
      542: goto B542;
      555: goto B555;
      571: goto B571;
      584: goto B584;
      600: goto B600;
      613: goto B613;
      629: goto B629;
      694: goto B694;
      746: goto B746;
      766: goto B766;
      776: goto B776;
      786: goto B786;
    else D.Trap('invalid continuation') end;
  B190:
    D.Reserve(13);
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 3;
    begin D.Step(204); goto B204 end;
  B204:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 206;
    D.Enter(2,D.Frame^);
    Exit;
  B206:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 31;
    begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 < 16);
    if v5=0 then begin D.Step(766); goto B766 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 7;
    begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>11) then D.Trap('range');
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    if (v8<0) or (v8>1023) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v8)];
    v10 := v9 and (127);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(240); goto B240 end else begin D.Step(270); goto B270 end;
  B270:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 2;
    begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>11) then D.Trap('range');
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := LongInt(Int64(v7) + (9));
    if (v8<0) or (v8>1023) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v3,v8)];
    v10 := v9 and (127);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := Ord(v12 > v13);
    if v14=0 then begin D.Step(278); goto B278 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v1,3)] := Byte(0);
    D.Words[D.Check(D.Frame^+5)] := 7;
    begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(340); goto B340 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>11) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(340); goto B340 end else begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>11) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(314); goto B314 end;
  B340:
    D.Words[D.Check(D.Frame^+5)] := 2;
    begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(368); goto B368 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>11) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 32);
    if v4=0 then begin D.Step(368); goto B368 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>11) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(342); goto B342 end;
  B368:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 372;
    D.Enter(3,D.Frame^);
    Exit;
  B372:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(613); goto B613 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 > 99);
    if v2=0 then begin D.Step(399); goto B399 end else begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 395;
    D.Invoke(D.Target(1),5);
    Exit;
  B395:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B399:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Global(3);
    Inc(D.Words[D.Check(v2)],1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 31;
    begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*9);
    D.Words[D.Check(Int64(v6)+0)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 7;
    begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*9);
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>7) then D.Trap('range');
    D.Words[D.Check(Int64(v7)+(v8))] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(433); goto B433 end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(409); goto B409 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ForwardWords(v4,v5,3);
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>99) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*296);
    v9 := LongInt(Int64(v8) + (5));
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v9,v10,3);
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    if (v12<0) or (v12>99) then D.Trap('range');
    v13 := D.Check(Int64(v11)+Int64(v12)*296);
    v14 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v13)+0)] := v14;
    v15 := D.Words[D.Global(2)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    if (v16<0) or (v16>99) then D.Trap('range');
    v17 := D.Check(Int64(v15)+Int64(v16)*296);
    D.Words[D.Check(Int64(v17)+1)] := 0;
    v18 := D.Words[D.Global(5)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Cardinal(v19) shl (5 and 31));
    v21 := LongInt(Int64(v20) + (9));
    if (v21<0) or (v21>1023) then D.Trap('range');
    v22 := D.Bytes[D.ByteIndex(v18,v21)];
    v23 := Ord(v22 >= 128);
    if v23=0 then begin D.Step(555); goto B555 end else begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 0);
    begin D.Step(555); goto B555 end;
  B555:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) + (10));
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v4)];
    v6 := Ord(v5 >= 128);
    if v6=0 then begin D.Step(584); goto B584 end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 1);
    begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) + (11));
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v4)];
    v6 := Ord(v5 >= 128);
    if v6=0 then begin D.Step(613); goto B613 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Check(v4);
    D.Words[v5] := D.Words[v5] or (1 shl 2);
    begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := LongInt(Int64(v3) + (12));
    if (v4<0) or (v4>1023) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v4)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 7;
    begin D.Step(629); goto B629 end;
  B629:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*9);
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>7) then D.Trap('range');
    v9 := D.Words[D.Global(5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := D.Check(Int64(v11)+16);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v12) + (v14));
    if (v15<0) or (v15>1023) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v9,v15)];
    v17 := D.Words[D.Global(5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := LongInt(Cardinal(v18) shl (5 and 31));
    v20 := D.Check(Int64(v19)+17);
    v21 := D.Words[D.Check(D.Frame^+6)];
    v22 := LongInt(Int64(v21) + (v21));
    v23 := LongInt(Int64(v20) + (v22));
    if (v23<0) or (v23>1023) then D.Trap('range');
    v24 := D.Bytes[D.ByteIndex(v17,v23)];
    v25 := LongInt(Cardinal(v24) shl (8 and 31));
    v26 := LongInt(Int64(v16) + (v25));
    D.Words[D.Check(Int64(v7)+(v8))] := v26;
    v27 := D.Words[D.Check(D.Frame^+6)];
    v28 := LongInt(Int64(v27) + (1));
    D.Words[D.Check(D.Frame^+6)] := v28;
    v29 := D.Words[D.Check(D.Frame^+15)];
    v30 := Ord(v28 > v29);
    if v30=0 then begin D.Step(629); goto B629 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*9);
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v9) + (15));
    if (v10<0) or (v10>1023) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v10)];
    D.Words[D.Check(Int64(v6)+0)] := v11;
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    if (v13<0) or (v13>99) then D.Trap('range');
    v14 := D.Check(Int64(v12)+Int64(v13)*296);
    v15 := LongInt(Int64(v14) + (8));
    v16 := D.Words[D.Check(D.Frame^+7)];
    if (v16<0) or (v16>31) then D.Trap('range');
    v17 := D.Check(Int64(v15)+Int64(v16)*9);
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := Ord(v18 > 128);
    if v19=0 then begin D.Step(766); goto B766 end else begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*9);
    D.Words[D.Check(Int64(v6)+0)] := 128;
    begin D.Step(766); goto B766 end;
  B766:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(211); goto B211 end else begin D.Step(776); goto B776 end;
  B776:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(204); goto B204 end else begin D.Step(786); goto B786 end;
  B786:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B787, B806, B822, B843, B847, B879, B883, B915, B927, B932, B943, B955, B957, B962, B973, B985, B995, B1005, B1011, B1040, B1067, B1073, B1102, B1129, B1135, B1164, B1191, B1230, B1236, B1302, B1366, B1375, B1376, B1386, B1391, B1405, B1406, B1415, B1426, B1430;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31: LongInt;
  begin
    case PC of
      787: goto B787;
      806: goto B806;
      822: goto B822;
      843: goto B843;
      847: goto B847;
      879: goto B879;
      883: goto B883;
      915: goto B915;
      927: goto B927;
      932: goto B932;
      943: goto B943;
      955: goto B955;
      957: goto B957;
      962: goto B962;
      973: goto B973;
      985: goto B985;
      995: goto B995;
      1005: goto B1005;
      1011: goto B1011;
      1040: goto B1040;
      1067: goto B1067;
      1073: goto B1073;
      1102: goto B1102;
      1129: goto B1129;
      1135: goto B1135;
      1164: goto B1164;
      1191: goto B1191;
      1230: goto B1230;
      1236: goto B1236;
      1302: goto B1302;
      1366: goto B1366;
      1375: goto B1375;
      1376: goto B1376;
      1386: goto B1386;
      1391: goto B1391;
      1405: goto B1405;
      1406: goto B1406;
      1415: goto B1415;
      1426: goto B1426;
      1430: goto B1430;
    else D.Trap('invalid continuation') end;
  B787:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*296);
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 127;
    begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    if (v4<0) or (v4>4095) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(1376); goto B1376 end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Cardinal(v5) shl (5 and 31));
    v7 := LongInt(Int64(v6) + (12));
    if (v7<0) or (v7>4095) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v4,v7)];
    v9 := v8 and not (1);
    v10 := Ord(v2 = v9);
    if v10=0 then begin D.Step(1376); goto B1376 end else begin D.Step(843); goto B843 end;
  B843:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 7;
    begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := LongInt(Int64(v9) + (1));
    if (v10<0) or (v10>4095) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v5,v10)];
    v12 := v11 and (127);
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(847); goto B847 end else begin D.Step(879); goto B879 end;
  B879:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 2;
    begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Cardinal(v6) shl (5 and 31));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := LongInt(Int64(v9) + (9));
    if (v10<0) or (v10>4095) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v5,v10)];
    v12 := v11 and (127);
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(D.Frame^+6)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := Ord(v14 > v15);
    if v16=0 then begin D.Step(883); goto B883 end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    D.Bytes[D.ByteIndex(v2,8)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Bytes[D.ByteIndex(v4,3)] := Byte(0);
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(955); goto B955 end else begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(955); goto B955 end else begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>11) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(927); goto B927 end;
  B955:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(957); goto B957 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(985); goto B985 end else begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>11) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(985); goto B985 end else begin D.Step(973); goto B973 end;
  B973:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>11) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(0);
    v4 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(957); goto B957 end;
  B985:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (2));
    D.CompareText(v2,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1376); goto B1376 end else begin D.Step(995); goto B995 end;
  B995:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (5));
    D.CompareText(v2,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1005); goto B1005 end;
  B1005:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (9));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v9) + (9));
    if (v10<0) or (v10>4095) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v10)];
    v12 := v11 or (128);
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v12);
    begin D.Step(1067); goto B1067 end;
  B1040:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (9));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v9) + (9));
    if (v10<0) or (v10>4095) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v10)];
    v12 := v11 and not (128);
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v12);
    begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3=0 then begin D.Step(1102); goto B1102 end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (10));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v9) + (10));
    if (v10<0) or (v10>4095) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v10)];
    v12 := v11 or (128);
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v12);
    begin D.Step(1129); goto B1129 end;
  B1102:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (10));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v9) + (10));
    if (v10<0) or (v10>4095) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v10)];
    v12 := v11 and not (128);
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v12);
    begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1135); goto B1135 end;
  B1135:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (11));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v9) + (11));
    if (v10<0) or (v10>4095) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v10)];
    v12 := v11 or (128);
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v12);
    begin D.Step(1191); goto B1191 end;
  B1164:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (11));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := LongInt(Int64(v9) + (11));
    if (v10<0) or (v10>4095) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v7,v10)];
    v12 := v11 and not (128);
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v12);
    begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := LongInt(Int64(v4) + (12));
    if (v5<0) or (v5>4095) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v5)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Cardinal(v9) shl (5 and 31));
    v11 := LongInt(Int64(v10) + (15));
    if (v11<0) or (v11>4095) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (8));
    v14 := D.Words[D.Check(D.Frame^+4)];
    if (v14<0) or (v14>31) then D.Trap('range');
    v15 := D.Check(Int64(v13)+Int64(v14)*9);
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Bytes[D.ByteIndex(v8,v11)] := Byte(v16);
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 3;
    begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1302); goto B1302 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    if (v8<0) or (v8>4095) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (8));
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*9);
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Words[D.Check(D.Frame^+7)];
    if (v14<0) or (v14>7) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    D.Bytes[D.ByteIndex(v2,v8)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+9)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Cardinal(v18) shl (5 and 31));
    v20 := D.Check(Int64(v19)+17);
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v21) + (v21));
    v23 := LongInt(Int64(v20) + (v22));
    if (v23<0) or (v23>4095) then D.Trap('range');
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := LongInt(Int64(v24) + (8));
    v26 := D.Words[D.Check(D.Frame^+4)];
    if (v26<0) or (v26>31) then D.Trap('range');
    v27 := D.Check(Int64(v25)+Int64(v26)*9);
    v28 := LongInt(Int64(v27) + (1));
    v29 := D.Words[D.Check(D.Frame^+7)];
    if (v29<0) or (v29>7) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v28)+(v29))];
    v31 := LongInt(RorDWord(Cardinal(v30),8 and 31));
    D.Bytes[D.ByteIndex(v17,v23)] := Byte(v31);
    begin D.Step(1366); goto B1366 end;
  B1302:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    v5 := D.Check(Int64(v4)+24);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    if (v8<0) or (v8>4095) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (8));
    v11 := D.Words[D.Check(D.Frame^+4)];
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*9);
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Words[D.Check(D.Frame^+7)];
    if (v14<0) or (v14>7) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    D.Bytes[D.ByteIndex(v2,v8)] := Byte(v15);
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+9)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Cardinal(v18) shl (5 and 31));
    v20 := D.Check(Int64(v19)+25);
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v21) + (v21));
    v23 := LongInt(Int64(v20) + (v22));
    if (v23<0) or (v23>4095) then D.Trap('range');
    v24 := D.Words[D.Check(D.Frame^+9)];
    v25 := LongInt(Int64(v24) + (8));
    v26 := D.Words[D.Check(D.Frame^+4)];
    if (v26<0) or (v26>31) then D.Trap('range');
    v27 := D.Check(Int64(v25)+Int64(v26)*9);
    v28 := LongInt(Int64(v27) + (1));
    v29 := D.Words[D.Check(D.Frame^+7)];
    if (v29<0) or (v29>7) then D.Trap('range');
    v30 := D.Words[D.Check(Int64(v28)+(v29))];
    v31 := LongInt(RorDWord(Cardinal(v30),8 and 31));
    D.Bytes[D.ByteIndex(v17,v23)] := Byte(v31);
    begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1230); goto B1230 end else begin D.Step(1375); goto B1375 end;
  B1375:
    D.ReturnFrame();
    Exit;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(806); goto B806 end else begin D.Step(1386); goto B1386 end;
  B1386:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 127;
    begin D.Step(1391); goto B1391 end;
  B1391:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Cardinal(v3) shl (5 and 31));
    if (v4<0) or (v4>4095) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := Ord(v5 >= 14);
    if v6=0 then begin D.Step(1406); goto B1406 end else begin D.Step(1405); goto B1405 end;
  B1405:
    D.ReturnFrame();
    Exit;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1426;
    D.Invoke(D.Target(1),5);
    Exit;
  B1426:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1430:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1431, B1454, B1460, B1466, B1471, B1475, B1495, B1497, B1499, B1508, B1517, B1523, B1529;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1431: goto B1431;
      1454: goto B1454;
      1460: goto B1460;
      1466: goto B1466;
      1471: goto B1471;
      1475: goto B1475;
      1495: goto B1495;
      1497: goto B1497;
      1499: goto B1499;
      1508: goto B1508;
      1517: goto B1517;
      1523: goto B1523;
      1529: goto B1529;
    else D.Trap('invalid continuation') end;
  B1431:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1024);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(4096);
    PC := 1454;
    D.Invoke(D.Target(2),32);
    Exit;
  B1454:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1466); goto B1466 end else begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.ExternalWord(D.Target(2),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1466:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 31;
    begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1495); goto B1495 end end else begin D.Step(1475); goto B1475 end;
  B1475:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*9);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 > 0);
    D.ResultWord(v8);
    begin D.Step(1495); goto B1495 end;
  B1495:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1499); goto B1499 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1499;
    D.Enter(6,D.Frame^);
    Exit;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1471); goto B1471 end else begin D.Step(1508); goto B1508 end;
  B1508:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4096);
    PC := 1517;
    D.Invoke(D.Target(2),33);
    Exit;
  B1517:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1529); goto B1529 end else begin D.Step(1523); goto B1523 end;
  B1523:
    v1 := D.ExternalWord(D.Target(2),9);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1529:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1530, B1538, B1542, B1576, B1587, B1596;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1530: goto B1530;
      1538: goto B1538;
      1542: goto B1542;
      1576: goto B1576;
      1587: goto B1587;
      1596: goto B1596;
    else D.Trap('invalid continuation') end;
  B1530:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 31;
    begin D.Step(1538); goto B1538 end;
  B1538:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 7;
    begin D.Step(1542); goto B1542 end;
  B1542:
    v1 := D.Pool()+23;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*296);
    v6 := LongInt(Int64(v5) + (8));
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*9);
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Words[D.Check(D.Frame^+6)];
    if (v10<0) or (v10>7) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v9)+(v10))];
    D.Store(v11);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1576;
    D.Invoke(D.Target(1),5);
    Exit;
  B1576:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1542); goto B1542 end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1596); goto B1596 end;
  B1596:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1597, B1605, B1623, B1640, B1645, B1657, B1667, B1669, B1678, B1687, B1704;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1597: goto B1597;
      1605: goto B1605;
      1623: goto B1623;
      1640: goto B1640;
      1645: goto B1645;
      1657: goto B1657;
      1667: goto B1667;
      1669: goto B1669;
      1678: goto B1678;
      1687: goto B1687;
      1704: goto B1704;
    else D.Trap('invalid continuation') end;
  B1597:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 159;
    begin D.Step(1605); goto B1605 end;
  B1605:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1605); goto B1605 end else begin D.Step(1623); goto B1623 end;
  B1623:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (8));
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (v6));
    D.ResultWord(v7);
    PC := 1640;
    D.Enter(2,D.Frame^);
    Exit;
  B1640:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 159;
    begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 < 32);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1667); goto B1667 end end else begin D.Step(1657); goto B1657 end;
  B1657:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 > 127);
    D.ResultWord(v4);
    begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1678); goto B1678 end else begin D.Step(1669); goto B1669 end;
  B1669:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1645); goto B1645 end else begin D.Step(1687); goto B1687 end;
  B1687:
    v1 := D.Words[D.Global(5)];
    D.Bytes[D.ByteIndex(v1,160)] := Byte(0);
    v2 := D.Pool()+25;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Global(5)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1704;
    D.Invoke(D.Target(1),5);
    Exit;
  B1704:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1707, B1720, B1731, B1777, B1793, B1803, B1805, B1815, B1829, B1839, B1841, B1851, B1865, B1875, B1885, B1894, B1907;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1707: goto B1707;
      1720: goto B1720;
      1731: goto B1731;
      1777: goto B1777;
      1793: goto B1793;
      1803: goto B1803;
      1805: goto B1805;
      1815: goto B1815;
      1829: goto B1829;
      1839: goto B1839;
      1841: goto B1841;
      1851: goto B1851;
      1865: goto B1865;
      1875: goto B1875;
      1885: goto B1885;
      1894: goto B1894;
      1907: goto B1907;
    else D.Trap('invalid continuation') end;
  B1707:
    D.Reserve(2);
    v1 := D.Pool()+27;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1720;
    D.Invoke(D.Target(1),5);
    Exit;
  B1720:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1894); goto B1894 end else begin D.Step(1731); goto B1731 end;
  B1731:
    v1 := D.Pool()+34;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*296);
    v6 := LongInt(Int64(v5) + (2));
    D.Store(v6);
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>99) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*296);
    v10 := LongInt(Int64(v9) + (5));
    D.Store(v10);
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>99) then D.Trap('range');
    v13 := D.Check(Int64(v11)+Int64(v12)*296);
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Store(v14);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1777;
    D.Invoke(D.Target(1),5);
    Exit;
  B1777:
    D.Release(3);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord((Cardinal(0)<32) and Odd(Cardinal(v4) shr (0 and 31)));
    if v5=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1793); goto B1793 end;
  B1793:
    v1 := D.Pool()+39;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1803;
    D.Invoke(D.Target(1),5);
    Exit;
  B1803:
    begin D.Step(1815); goto B1815 end;
  B1805:
    v1 := D.Pool()+40;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1815;
    D.Invoke(D.Target(1),5);
    Exit;
  B1815:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord((Cardinal(1)<32) and Odd(Cardinal(v4) shr (1 and 31)));
    if v5=0 then begin D.Step(1841); goto B1841 end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Pool()+41;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1839;
    D.Invoke(D.Target(1),5);
    Exit;
  B1839:
    begin D.Step(1851); goto B1851 end;
  B1841:
    v1 := D.Pool()+43;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1851;
    D.Invoke(D.Target(1),5);
    Exit;
  B1851:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord((Cardinal(2)<32) and Odd(Cardinal(v4) shr (2 and 31)));
    if v5=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1865); goto B1865 end;
  B1865:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1875;
    D.Invoke(D.Target(1),5);
    Exit;
  B1875:
    v1 := D.Pool()+48;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1885;
    D.Invoke(D.Target(1),5);
    Exit;
  B1885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1731); goto B1731 end else begin D.Step(1894); goto B1894 end;
  B1894:
    v1 := D.Pool()+49;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1907;
    D.Invoke(D.Target(1),5);
    Exit;
  B1907:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1910, B1961, B1963, B2005, B2007, B2009;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1910: goto B1910;
      1961: goto B1961;
      1963: goto B1963;
      2005: goto B2005;
      2007: goto B2007;
      2009: goto B2009;
    else D.Trap('invalid continuation') end;
  B1910:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := SarLongInt(v4,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := SarLongInt(v5,3 and 31);
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := v7 and (7);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := v9 and (15);
    D.Words[D.Check(D.Frame^+5)] := v10;
    D.Words[D.Check(D.Frame^+10)] := 8;
    D.Words[D.Check(D.Frame^+11)] := 2;
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>99) then D.Trap('range');
    v13 := D.Check(Int64(v11)+Int64(v12)*296);
    v14 := LongInt(Int64(v13) + (8));
    v15 := D.Words[D.Check(D.Frame^+8)];
    if (v15<0) or (v15>31) then D.Trap('range');
    v16 := D.Check(Int64(v14)+Int64(v15)*9);
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := LongInt(Cardinal(v18) shl (4 and 31));
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := LongInt(Int64(v19) + (v20));
    v22 := Ord(v17 <= v21);
    if v22=0 then begin D.Step(1963); goto B1963 end else begin D.Step(1961); goto B1961 end;
  B1961:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1963:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>99) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*296);
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*9);
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    if (v8<0) or (v8>7) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v12,v13,kdDiv);
    v15 := LongInt(Int64(v11) + (v14));
    D.Words[D.Check(D.Frame^+9)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    if v18=0 then D.Trap('division by zero');
    v19 := KronosDivide(v17,v18,kdMod);
    v20 := LongInt(Cardinal(v19) shl (7 and 31));
    D.Words[D.Check(Int64(v16)+0)] := v20;
    v21 := D.Words[D.Global(6)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := Ord(v21 <> v22);
    if v23=0 then begin D.Step(2009); goto B2009 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2007;
    D.Enter(2,D.Frame^);
    Exit;
  B2007:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(2009); goto B2009 end;
  B2009:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2011, B2068, B2082, B2098, B2101, B2109, B2110, B2115, B2120, B2124, B2135, B2136, B2141, B2146, B2147;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2011: goto B2011;
      2068: goto B2068;
      2082: goto B2082;
      2098: goto B2098;
      2101: goto B2101;
      2109: goto B2109;
      2110: goto B2110;
      2115: goto B2115;
      2120: goto B2120;
      2124: goto B2124;
      2135: goto B2135;
      2136: goto B2136;
      2141: goto B2141;
      2146: goto B2146;
      2147: goto B2147;
    else D.Trap('invalid continuation') end;
  B2011:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v6 := D.Pool()+54;
    D.ResultWord(v6);
    D.ResultWord(5);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    if (v9<0) or (v9>99) then D.Trap('range');
    v10 := D.Check(Int64(v8)+Int64(v9)*296);
    v11 := LongInt(Int64(v10) + (2));
    D.Words[D.Check(Int64(v7)+0)] := v11;
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    if (v13<0) or (v13>99) then D.Trap('range');
    v14 := D.Check(Int64(v12)+Int64(v13)*296);
    v15 := LongInt(Int64(v14) + (5));
    D.Words[D.Check(Int64(v7)+1)] := v15;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 2068;
    D.Invoke(D.Target(3),4);
    Exit;
  B2068:
    D.Release(4);
    v1 := D.Pool()+56;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2082;
    D.Invoke(D.Target(1),5);
    Exit;
  B2082:
    D.Release(1);
    v1 := D.Check(D.Frame^+8);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+58;
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 2098;
    D.Invoke(D.Target(2),2);
    Exit;
  B2098:
    D.Release(1);
    PC := 2101;
    D.Enter(1,D.Frame^);
    Exit;
  B2101:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4096);
    PC := 2109;
    D.Invoke(D.Target(2),28);
    Exit;
  B2109:
    PC := 2110;
    D.Enter(1,D.Frame^);
    Exit;
  B2110:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    begin D.Step(2115); goto B2115 end;
  B2115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2120;
    D.Enter(10,D.Frame^);
    Exit;
  B2120:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2141); goto B2141 end else begin D.Step(2124); goto B2124 end;
  B2124:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    D.ResultWord(128);
    PC := 2135;
    D.Invoke(D.Target(2),31);
    Exit;
  B2135:
    PC := 2136;
    D.Enter(1,D.Frame^);
    Exit;
  B2136:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2115); goto B2115 end;
  B2141:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 2146;
    D.Invoke(D.Target(2),3);
    Exit;
  B2146:
    PC := 2147;
    D.Enter(1,D.Frame^);
    Exit;
  B2147:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2148, B2163, B2164, B2165, B2176, B2178, B2187;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2148: goto B2148;
      2163: goto B2163;
      2164: goto B2164;
      2165: goto B2165;
      2176: goto B2176;
      2178: goto B2178;
      2187: goto B2187;
    else D.Trap('invalid continuation') end;
  B2148:
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Global(4);
    v2 := D.Pool()+59;
    v3 := D.Pool()+62;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 2163;
    D.Invoke(D.Target(2),1);
    Exit;
  B2163:
    PC := 2164;
    D.Enter(1,D.Frame^);
    Exit;
  B2164:
    PC := 2165;
    D.Enter(4,D.Frame^);
    Exit;
  B2165:
    D.Words[D.Global(7)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2187); goto B2187 end else begin D.Step(2176); goto B2176 end;
  B2176:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 2178;
    D.Enter(11,D.Frame^);
    Exit;
  B2178:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2176); goto B2176 end else begin D.Step(2187); goto B2187 end;
  B2187:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..67: Routine1;
    68..105: Routine2;
    106..187: Routine3;
    190..786: Routine4;
    787..1430: Routine6;
    1431..1529: Routine5;
    1530..1596: Routine7;
    1597..1704: Routine8;
    1707..1907: Routine9;
    1910..2009: Routine10;
    2011..2147: Routine11;
    2148..2187: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
