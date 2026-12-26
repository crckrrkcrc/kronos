unit ExAot148_udp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from net/udp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init148(var Image: TCodeModule);
procedure Run148(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init148(var Image: TCodeModule);
  const DataBytes: array[0..59] of Byte = (
    117,100,112,0,160,2,0,0,53,0,0,0,192,1,0,0,234,1,0,0,40,0,0,0,192,0,0,0,102,1,0,0,
    93,2,0,0,100,2,0,0,119,2,0,0,3,0,0,0,4,0,0,0,2,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'udp'; Path := Name+'.pas';
    Pool := 1; Procs := 10; Code := Procs;
    Multi := 2; Extra := 260;
    Globals := 10; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 56;
    Imports[2].Target := 142;
    Imports[3].Target := 139;
    Imports[4].Target := 141;
  end end;

procedure Run148(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B40, B52;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      40: goto B40;
      52: goto B52;
    else D.Trap('invalid continuation') end;
  B40:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+17)];
    D.Words[D.Check(Int64(v2)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+10)];
    D.Store(v5);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.ResultWord(v7);
    PC := 52;
    D.IndirectCall();
    Exit;
  B52:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B53, B69, B76, B183, B187, B190;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48: LongInt;
  begin
    case PC of
      53: goto B53;
      69: goto B69;
      76: goto B76;
      183: goto B183;
      187: goto B187;
      190: goto B190;
    else D.Trap('invalid continuation') end;
  B53:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := Ord(v5 > 65535);
    if v6=0 then begin D.Step(76); goto B76 end else begin D.Step(69); goto B69 end;
  B69:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+8)] := 132;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B76:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (12));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := v4 and (65535);
    v6 := LongInt(RolDWord(Cardinal(v5),16 and 31));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := v8 and (65535);
    v10 := v6 or (v9);
    D.Words[D.Check(Int64(v2)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (12));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+7)];
    v15 := LongInt(Int64(v14) + (8));
    v16 := v15 and (65535);
    D.Words[D.Check(Int64(v12)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Check(Int64(v17)+35);
    D.Words[D.Check(D.Frame^+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := LongInt(Int64(v19) + (12));
    D.Words[D.Check(Int64(v18)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v21)+1)] := 0;
    v22 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v22)+2)] := 8;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(D.Frame^+4)];
    v25 := LongInt(Int64(v24) + (3));
    D.Words[D.Check(Int64(v23)+3)] := v25;
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Int64(v26) + (14));
    D.Words[D.Check(D.Frame^+6)] := v27;
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := D.Words[D.Check(Int64(v28)+0)];
    D.Words[D.Check(Int64(v27)+20)] := v29;
    v30 := D.Words[D.Check(D.Frame^+6)];
    v31 := D.Words[D.Check(D.Frame^+4)];
    v32 := D.Words[D.Check(Int64(v31)+7)];
    v33 := LongInt(Int64(v32) + (8));
    D.Words[D.Check(Int64(v30)+25)] := v33;
    v34 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v34)+2)] := 17;
    v35 := D.Words[D.Check(D.Frame^+6)];
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(Int64(v36)+9)];
    D.Words[D.Check(Int64(v35)+28)] := v37;
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := D.Words[D.Check(Int64(v38)+28)];
    v40 := D.Check(Int64(v39)+49);
    v41 := KronosDivide(v40,50,kdDiv);
    D.Words[D.Check(Int64(v38)+27)] := v41;
    v42 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v42)+26)] := 0;
    v43 := D.Words[D.Check(D.Frame^+6)];
    v44 := D.Token(0,4);
    D.Words[D.Check(Int64(v43)+29)] := v44;
    v45 := D.Words[D.Check(D.Frame^+6)];
    v46 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v45)+5)] := v46;
    v47 := D.Words[D.Check(D.Frame^+4)];
    v48 := LongInt(Int64(v47) + (14));
    D.ResultWord(v48);
    PC := 183;
    D.Invoke(D.Target(2),2);
    Exit;
  B183:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(190); goto B190 end else begin D.Step(187); goto B187 end;
  B187:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+8)] := v2;
    begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B192, B207, B208, B217, B218, B273, B276, B278, B279, B295, B302, B307, B313, B318, B323, B353, B357;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      192: goto B192;
      207: goto B207;
      208: goto B208;
      217: goto B217;
      218: goto B218;
      273: goto B273;
      276: goto B276;
      278: goto B278;
      279: goto B279;
      295: goto B295;
      302: goto B302;
      307: goto B307;
      313: goto B313;
      318: goto B318;
      323: goto B323;
      353: goto B353;
      357: goto B357;
    else D.Trap('invalid continuation') end;
  B192:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <= 8);
    if v4=0 then begin D.Step(208); goto B208 end else begin D.Step(207); goto B207 end;
  B207:
    D.ReturnFrame();
    Exit;
  B208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v3 < 8);
    if v4=0 then begin D.Step(218); goto B218 end else begin D.Step(217); goto B217 end;
  B217:
    D.ReturnFrame();
    Exit;
  B218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := LongInt(Int64(v8) + (1));
    v10 := D.Bytes[D.ByteIndex(v6,v9)];
    v11 := LongInt(Cardinal(v10) shl (8 and 31));
    v12 := LongInt(Int64(v5) + (v11));
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := LongInt(Int64(v15) + (2));
    v17 := D.Bytes[D.ByteIndex(v13,v16)];
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+6)];
    v21 := LongInt(Int64(v20) + (3));
    v22 := D.Bytes[D.ByteIndex(v18,v21)];
    v23 := LongInt(Cardinal(v22) shl (8 and 31));
    v24 := LongInt(Int64(v17) + (v23));
    D.Words[D.Check(D.Frame^+6)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := D.Words[D.Check(D.Frame^+5)];
    v27 := D.Words[D.Check(Int64(v26)+6)];
    v28 := LongInt(Int64(v27) + (4));
    v29 := D.Bytes[D.ByteIndex(v25,v28)];
    v30 := D.Words[D.Check(D.Frame^+11)];
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(Int64(v31)+6)];
    v33 := LongInt(Int64(v32) + (5));
    v34 := D.Bytes[D.ByteIndex(v30,v33)];
    v35 := LongInt(Cardinal(v34) shl (8 and 31));
    v36 := LongInt(Int64(v29) + (v35));
    D.Words[D.Check(D.Frame^+8)] := v36;
    v37 := D.Words[D.Check(D.Frame^+4)];
    v38 := D.Words[D.Check(Int64(v37)+8)];
    v39 := Ord(v36 > v38);
    if v39<>0 then begin D.ResultWord(1); begin D.Step(276); goto B276 end end else begin D.Step(273); goto B273 end;
  B273:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 8);
    D.ResultWord(v2);
    begin D.Step(276); goto B276 end;
  B276:
    v1 := D.Argument();
    if v1=0 then begin D.Step(279); goto B279 end else begin D.Step(278); goto B278 end;
  B278:
    D.ReturnFrame();
    Exit;
  B279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (255);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := SarLongInt(v3,8 and 31);
    v5 := LongInt(Int64(v2) + (v4));
    v6 := v5 and (255);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Global(3)];
    D.ResultWord(v7);
    PC := 295;
    D.Invoke(D.Target(5),15);
    Exit;
  B295:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(318); goto B318 end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(318); goto B318 end else begin D.Step(313); goto B313 end;
  B313:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(302); goto B302 end;
  B318:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(353); goto B353 end else begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    Inc(D.Words[D.Check(v2)],8);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (8));
    Dec(D.Words[D.Check(v4)],8);
    v5 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v5)],8);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (7));
    Dec(D.Words[D.Check(v7)],8);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 353;
    D.IndirectCall();
    Exit;
  B353:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 357;
    D.Invoke(D.Target(5),12);
    Exit;
  B357:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B358, B384, B389, B395, B400, B405, B408, B414, B419, B422;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      358: goto B358;
      384: goto B384;
      389: goto B389;
      395: goto B395;
      400: goto B400;
      405: goto B405;
      408: goto B408;
      414: goto B414;
      419: goto B419;
      422: goto B422;
    else D.Trap('invalid continuation') end;
  B358:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := v4 and (255);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := SarLongInt(v6,8 and 31);
    v8 := LongInt(Int64(v5) + (v7));
    v9 := v8 and (255);
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    if (v11<0) or (v11>255) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    D.Words[D.Check(D.Frame^+8)] := v12;
    begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(400); goto B400 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(400); goto B400 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(384); goto B384 end;
  B400:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(408); goto B408 end else begin D.Step(405); goto B405 end;
  B405:
    D.ResultWord(141);
    D.ReturnFrame();
    Exit;
  B408:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 414;
    D.Invoke(D.Target(1),4);
    Exit;
  B414:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(422); goto B422 end else begin D.Step(419); goto B419 end;
  B419:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B422:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+(v6))] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B448, B458, B463, B465, B468, B474, B476, B479, B483, B488;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      448: goto B448;
      458: goto B458;
      463: goto B463;
      465: goto B465;
      468: goto B468;
      474: goto B474;
      476: goto B476;
      479: goto B479;
      483: goto B483;
      488: goto B488;
    else D.Trap('invalid continuation') end;
  B448:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 < 0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(463); goto B463 end end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 65535);
    D.ResultWord(v2);
    begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Argument();
    if v1=0 then begin D.Step(468); goto B468 end else begin D.Step(465); goto B465 end;
  B465:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B468:
    v1 := -(1);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 474;
    D.Invoke(D.Target(5),16);
    Exit;
  B474:
    v1 := D.Argument();
    if v1=0 then begin D.Step(479); goto B479 end else begin D.Step(476); goto B476 end;
  B476:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 483;
    D.Enter(6,D.Frame^);
    Exit;
  B483:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    PC := 488;
    D.Invoke(D.Target(5),12);
    Exit;
  B488:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B490, B504, B509, B511, B514, B532, B534, B537, B546, B551, B557, B564, B569, B574, B579, B589, B593, B599, B603;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      490: goto B490;
      504: goto B504;
      509: goto B509;
      511: goto B511;
      514: goto B514;
      532: goto B532;
      534: goto B534;
      537: goto B537;
      546: goto B546;
      551: goto B551;
      557: goto B557;
      564: goto B564;
      569: goto B569;
      574: goto B574;
      579: goto B579;
      589: goto B589;
      593: goto B593;
      599: goto B599;
      603: goto B603;
    else D.Trap('invalid continuation') end;
  B490:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(509); goto B509 end end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 65535);
    D.ResultWord(v2);
    begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Argument();
    if v1=0 then begin D.Step(514); goto B514 end else begin D.Step(511); goto B511 end;
  B511:
    D.ResultWord(132);
    D.ReturnFrame();
    Exit;
  B514:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (255);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,8 and 31);
    v5 := LongInt(Int64(v2) + (v4));
    v6 := v5 and (255);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := -(1);
    v8 := D.Words[D.Global(3)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 532;
    D.Invoke(D.Target(5),16);
    Exit;
  B532:
    v1 := D.Argument();
    if v1=0 then begin D.Step(537); goto B537 end else begin D.Step(534); goto B534 end;
  B534:
    D.ResultWord(134);
    D.ReturnFrame();
    Exit;
  B537:
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(564); goto B564 end else begin D.Step(551); goto B551 end;
  B551:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(564); goto B564 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(546); goto B546 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(574); goto B574 end else begin D.Step(569); goto B569 end;
  B569:
    D.Words[D.Check(D.Frame^+8)] := 143;
    begin D.Step(599); goto B599 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(589); goto B589 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(593); goto B593 end;
  B589:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(593); goto B593 end;
  B593:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 599;
    D.Invoke(D.Target(1),5);
    Exit;
  B599:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 603;
    D.Invoke(D.Target(5),12);
    Exit;
  B603:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B605, B610;
  var v1: LongInt;
  begin
    case PC of
      605: goto B605;
      610: goto B610;
    else D.Trap('invalid continuation') end;
  B605:
    D.ResultWord(17);
    PC := 610;
    D.Invoke(D.Target(2),4);
    Exit;
  B610:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B612, B622, B626, B630;
  var v1: LongInt;
  begin
    case PC of
      612: goto B612;
      622: goto B622;
      626: goto B626;
      630: goto B630;
    else D.Trap('invalid continuation') end;
  B612:
    D.Reserve(1);
    v1 := D.Token(0,5);
    D.ResultWord(17);
    D.ResultWord(v1);
    PC := 622;
    D.Invoke(D.Target(2),3);
    Exit;
  B622:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(630); goto B630 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B630:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B631, B639, B644, B660, B663, B669, B671;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      631: goto B631;
      639: goto B639;
      644: goto B644;
      660: goto B660;
      663: goto B663;
      669: goto B669;
      671: goto B671;
    else D.Trap('invalid continuation') end;
  B631:
    D.Reserve(2);
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 639;
    D.Invoke(D.Target(5),11);
    Exit;
  B639:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(644); goto B644 end else begin D.Step(660); goto B660 end;
  B660:
    PC := 663;
    D.Invoke(D.Target(5),33);
    Exit;
  B663:
    v1 := D.Token(0,7);
    D.ResultWord(v1);
    PC := 669;
    D.Invoke(D.Target(5),40);
    Exit;
  B669:
    v1 := D.Argument();
    PC := 671;
    D.Enter(8,D.Frame^);
    Exit;
  B671:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B672, B673;
  begin
    case PC of
      672: goto B672;
      673: goto B673;
    else D.Trap('invalid continuation') end;
  B672:
    PC := 673;
    D.Enter(9,D.Frame^);
    Exit;
  B673:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..52: Routine4;
    53..190: Routine1;
    192..357: Routine5;
    358..422: Routine6;
    448..488: Routine2;
    490..603: Routine3;
    605..610: Routine7;
    612..630: Routine8;
    631..671: Routine9;
    672..673: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
