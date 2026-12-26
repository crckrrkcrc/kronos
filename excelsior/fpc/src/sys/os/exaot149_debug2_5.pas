unit ExAot149_deBug2_5;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from os/deBug2_5.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init149(var Image: TCodeModule);
procedure Run149(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init149(var Image: TCodeModule);
  const DataBytes: array[0..83] of Byte = (
    100,101,66,117,103,0,0,0,9,0,0,0,14,0,0,0,12,0,0,0,13,0,0,0,2,0,0,0,255,255,255,255,
    255,255,255,255,255,255,255,255,11,0,0,0,10,0,0,0,100,101,66,117,103,50,95,53,92,110,0,0,181,1,0,0,
    165,1,0,0,24,0,0,0,139,0,0,0,213,0,0,0,152,1,0,0);

  begin with Image do begin
    Name := 'deBug'; Path := Name+'.pas';
    Pool := 15; Procs := 6; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 22; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 33;
    Imports[1].Target := 55;
  end end;

procedure Run149(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B24, B40, B43;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52: LongInt;
  begin
    case PC of
      24: goto B24;
      40: goto B40;
      43: goto B43;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>9) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(43); goto B43 end else begin D.Step(40); goto B40 end;
  B40:
    D.Trap('TRAP 74');
    Exit;
  B43:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    v3 := LongInt(Int64(1015824) + (v2));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(524288) + (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Global(9)];
    v8 := v6 and (v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Global(16)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := SarLongInt(v10,2 and 31);
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Global(14)] := v12;
    D.Words[D.Global(15)] := v12;
    v13 := D.Words[D.Global(14)];
    v14 := LongInt(Cardinal(v13) shl (2 and 31));
    D.Words[D.Global(17)] := v14;
    v15 := D.Words[D.Global(14)];
    v16 := LongInt(Cardinal(v15) shl (2 and 31));
    v17 := LongInt(Int64(v16) + (12));
    D.Words[D.Global(18)] := v17;
    v18 := D.Words[D.Global(15)];
    v19 := D.Words[D.Check(Int64(v18)+5)];
    v20 := LongInt(RorDWord(Cardinal(v19),16 and 31));
    v21 := D.Words[D.Global(9)];
    v22 := v20 and (v21);
    D.Words[D.Global(4)] := v22;
    v23 := D.Words[D.Global(15)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    v25 := D.Words[D.Global(9)];
    v26 := v24 and (v25);
    D.Words[D.Global(5)] := v26;
    v27 := D.Words[D.Global(15)];
    v28 := D.Words[D.Check(Int64(v27)+2)];
    v29 := LongInt(RorDWord(Cardinal(v28),16 and 31));
    v30 := D.Words[D.Global(9)];
    v31 := v29 and (v30);
    D.Words[D.Global(10)] := v31;
    v32 := D.Words[D.Global(15)];
    v33 := D.Words[D.Check(Int64(v32)+2)];
    v34 := D.Words[D.Global(9)];
    v35 := v33 and (v34);
    D.Words[D.Global(11)] := v35;
    v36 := D.Words[D.Global(15)];
    v37 := D.Words[D.Check(Int64(v36)+3)];
    v38 := LongInt(RorDWord(Cardinal(v37),16 and 31));
    v39 := D.Words[D.Global(9)];
    v40 := v38 and (v39);
    D.Words[D.Global(2)] := v40;
    v41 := D.Words[D.Global(15)];
    v42 := D.Words[D.Check(Int64(v41)+1)];
    v43 := D.Words[D.Global(9)];
    v44 := v42 and (v43);
    D.Words[D.Global(12)] := v44;
    v45 := D.Words[D.Global(4)];
    v46 := D.Words[D.Global(5)];
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v47) + (1));
    D.Words[D.Global(7)] := v48;
    v49 := D.Words[D.Global(10)];
    v50 := D.Words[D.Global(11)];
    v51 := LongInt(Int64(v49) - (v50));
    v52 := LongInt(Int64(v51) + (1));
    D.Words[D.Global(13)] := v52;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B139, B144, B152, B156, B180, B184;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      139: goto B139;
      144: goto B144;
      152: goto B152;
      156: goto B156;
      180: goto B180;
      184: goto B184;
    else D.Trap('invalid continuation') end;
  B139:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 144;
    D.Enter(2,D.Frame^);
    Exit;
  B144:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v3 := D.Words[D.Global(18)];
    D.ResultWord(v3);
    begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(152); goto B152 end else begin D.Step(156); goto B156 end;
  B156:
    v1 := D.Argument();
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Global(9)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(5)];
    v8 := v6 or (v7);
    D.Words[D.Check(Int64(v2)+4)] := v8;
    v9 := D.Words[D.Global(15)];
    v10 := D.Words[D.Global(15)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := D.Words[D.Global(9)];
    v13 := v11 and (v12);
    v14 := D.Words[D.Global(5)];
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := v13 or (v15);
    v17 := v16 or (1);
    D.Words[D.Check(Int64(v9)+3)] := v17;
    v18 := D.Words[D.Global(17)];
    D.ResultWord(v18);
    begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(180); goto B180 end else begin D.Step(184); goto B184 end;
  B184:
    v1 := D.Argument();
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(9)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(11)];
    v8 := v6 or (v7);
    D.Words[D.Check(Int64(v2)+1)] := v8;
    v9 := D.Words[D.Global(15)];
    v10 := D.Words[D.Global(15)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Global(9)];
    v13 := v11 and (v12);
    v14 := D.Words[D.Global(11)];
    v15 := LongInt(RolDWord(Cardinal(v14),16 and 31));
    v16 := v13 or (v15);
    v17 := v16 or (1);
    D.Words[D.Check(Int64(v9)+0)] := v17;
    v18 := D.Words[D.Global(5)];
    D.Words[D.Global(2)] := v18;
    v19 := D.Words[D.Global(11)];
    D.Words[D.Global(12)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.Mask^ := v20;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B213, B222, B223, B231, B235, B258, B268, B274, B283, B286, B291, B295, B299, B304, B306, B309, B321, B326, B330, B334, B340, B355, B376, B387, B391;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      213: goto B213;
      222: goto B222;
      223: goto B223;
      231: goto B231;
      235: goto B235;
      258: goto B258;
      268: goto B268;
      274: goto B274;
      283: goto B283;
      286: goto B286;
      291: goto B291;
      295: goto B295;
      299: goto B299;
      304: goto B304;
      306: goto B306;
      309: goto B309;
      321: goto B321;
      326: goto B326;
      330: goto B330;
      334: goto B334;
      340: goto B340;
      355: goto B355;
      376: goto B376;
      387: goto B387;
      391: goto B391;
    else D.Trap('invalid continuation') end;
  B213:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(223); goto B223 end else begin D.Step(222); goto B222 end;
  B222:
    D.ReturnFrame();
    Exit;
  B223:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+13)] := v1;
    v3 := D.Words[D.Global(18)];
    D.ResultWord(v3);
    begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(231); goto B231 end else begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Argument();
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(9)];
    v5 := v3 and (v4);
    D.Words[D.Global(6)] := v5;
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(RorDWord(Cardinal(v7),16 and 31));
    v9 := D.Words[D.Global(9)];
    v10 := v8 and (v9);
    D.Words[D.Global(2)] := v10;
    v11 := D.Words[D.Global(14)];
    D.Bytes[D.ByteIndex(v11,12)] := Byte(1);
    v12 := D.Words[D.Global(2)];
    v13 := D.Words[D.Global(6)];
    v14 := Ord(v12 >= v13);
    if v14=0 then begin D.Step(268); goto B268 end else begin D.Step(258); goto B258 end;
  B258:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(6)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v2) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    begin D.Step(274); goto B274 end;
  B268:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(286); goto B286 end else begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(295); goto B295 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(299); goto B299 end;
  B295:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 = v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(306); goto B306 end end else begin D.Step(304); goto B304 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(376); goto B376 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := Ord(v4 = 30);
    if v5=0 then begin D.Step(355); goto B355 end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(330); goto B330 end else begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(334); goto B334 end;
  B330:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(376); goto B376 end else begin D.Step(340); goto B340 end;
  B340:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(2)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(13);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+12)] := 10;
    begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(2)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Global(2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(286); goto B286 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Global(18)];
    D.ResultWord(v8);
    begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(387); goto B387 end else begin D.Step(391); goto B391 end;
  B391:
    v1 := D.Argument();
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Global(3)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(2)];
    v8 := LongInt(RolDWord(Cardinal(v7),16 and 31));
    v9 := v6 or (v8);
    v10 := v9 or (1);
    D.Words[D.Check(Int64(v2)+3)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    D.Mask^ := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B408, B409, B416, B420;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      408: goto B408;
      409: goto B409;
      416: goto B416;
      420: goto B420;
    else D.Trap('invalid continuation') end;
  B408:
    D.SaveValues();
    begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 416;
    D.Enter(4,D.Frame^);
    Exit;
  B416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(409); goto B409 end else begin D.Step(420); goto B420 end;
  B420:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B421, B434;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      421: goto B421;
      434: goto B434;
    else D.Trap('invalid continuation') end;
  B421:
    D.SaveValues();
    D.Store(0);
    v1 := D.Token(0,5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 434;
    D.Invoke(D.Target(2),1);
    Exit;
  B434:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B437, B463, B471;
  var v1, v2: LongInt;
  begin
    case PC of
      437: goto B437;
      463: goto B463;
      471: goto B471;
    else D.Trap('invalid continuation') end;
  B437:
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(16)] := 2147483520;
    D.Words[D.Global(3)] := -65536;
    D.Words[D.Global(9)] := 65535;
    D.Words[D.Global(16)] := 770048;
    D.ResultWord(0);
    PC := 463;
    D.Enter(3,D.Frame^);
    Exit;
  B463:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 471;
    D.Enter(1,D.Frame^);
    Exit;
  B471:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..43: Routine2;
    139..184: Routine3;
    213..391: Routine4;
    408..420: Routine5;
    421..434: Routine1;
    437..471: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
