unit ExAot229_run;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/run.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init229(var Image: TCodeModule);
procedure Run229(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init229(var Image: TCodeModule);
  const DataBytes: array[0..243] of Byte = (
    114,117,110,0,73,47,79,32,101,114,114,111,114,44,32,102,105,108,101,32,34,37,115,34,58,32,37,37,115,46,92,110,
    0,0,0,0,73,110,118,97,108,105,100,32,101,120,101,32,102,105,108,101,32,34,37,115,34,46,92,110,0,0,0,0,
    37,115,46,101,120,101,0,0,114,0,0,0,84,111,111,32,108,111,110,103,32,99,111,100,101,46,92,110,0,0,0,0,
    30,6,140,200,142,216,137,38,56,0,140,22,58,0,250,139,38,48,0,142,22,50,0,251,30,255,30,52,0,31,250,139,
    38,56,0,142,22,58,0,251,7,31,203,0,86,68,85,32,98,117,102,102,101,114,32,110,111,116,32,102,111,117,110,100,
    46,92,110,0,73,56,48,56,54,32,98,117,102,102,101,114,32,110,111,116,32,102,111,117,110,100,46,92,110,0,0,0,
    114,117,110,32,60,102,105,108,101,32,110,97,109,101,62,92,110,0,0,0,60,3,0,0,32,0,0,0,132,0,0,0,
    79,0,0,0,112,0,0,0,20,2,0,0,68,2,0,0,251,2,0,0);

  begin with Image do begin
    Name := 'run'; Path := Name+'.pas';
    Pool := 53; Procs := 8; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 18; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 0;
    Imports[2].Target := 55;
    Imports[3].Target := 34;
    Imports[4].Target := 36;
    Imports[5].Target := 45;
    Imports[6].Target := 7;
  end end;

procedure Run229(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B32, B63, B65, B68, B72, B78;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      32: goto B32;
      63: goto B63;
      65: goto B65;
      68: goto B68;
      72: goto B72;
      78: goto B78;
    else D.Trap('invalid continuation') end;
  B32:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v3,4)] := Byte(v4);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    D.Bytes[D.ByteIndex(v5,5)] := Byte(v7);
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v8,6)] := Byte(v9);
    v10 := D.Words[D.Global(2)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(RorDWord(Cardinal(v11),8 and 31));
    D.Bytes[D.ByteIndex(v10,7)] := Byte(v12);
    D.ResultWord(45);
    D.ResultWord(120);
    PC := 63;
    D.Invoke(D.Target(2),3);
    Exit;
  B63:
    v1 := D.Argument();
    if v1=0 then begin D.Step(68); goto B68 end else begin D.Step(65); goto B65 end;
  B65:
    D.Finished^ := True;
    Exit;
  B68:
    v1 := D.Words[D.Global(2)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(1);
    begin D.Step(72); goto B72 end;
  B72:
    v1 := D.Words[D.Global(2)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(72); goto B72 end else begin D.Step(78); goto B78 end;
  B78:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B79, B84, B85, B106, B111;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      79: goto B79;
      84: goto B84;
      85: goto B85;
      106: goto B106;
      111: goto B111;
    else D.Trap('invalid continuation') end;
  B79:
    v1 := D.ExternalWord(D.Target(3),8);
    if v1=0 then begin D.Step(85); goto B85 end else begin D.Step(84); goto B84 end;
  B84:
    D.ReturnFrame();
    Exit;
  B85:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Pool()+1;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 106;
    D.Invoke(D.Target(1),7);
    Exit;
  B106:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B111:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B112, B126, B131;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      112: goto B112;
      126: goto B126;
      131: goto B131;
    else D.Trap('invalid continuation') end;
  B112:
    v1 := D.Pool()+9;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 126;
    D.Invoke(D.Target(1),5);
    Exit;
  B126:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B131:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B132, B181, B195, B196, B203, B204, B212, B218, B220, B221, B242, B258, B259, B269, B270, B303, B314, B317, B323, B324, B330, B331, B336, B337, B356, B422, B431;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46: LongInt;
  begin
    case PC of
      132: goto B132;
      181: goto B181;
      195: goto B195;
      196: goto B196;
      203: goto B203;
      204: goto B204;
      212: goto B212;
      218: goto B218;
      220: goto B220;
      221: goto B221;
      242: goto B242;
      258: goto B258;
      259: goto B259;
      269: goto B269;
      270: goto B270;
      303: goto B303;
      314: goto B314;
      317: goto B317;
      323: goto B323;
      324: goto B324;
      330: goto B330;
      331: goto B331;
      336: goto B336;
      337: goto B337;
      356: goto B356;
      422: goto B422;
      431: goto B431;
    else D.Trap('invalid continuation') end;
  B132:
    D.Reserve(14);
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
    v7 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v8 := D.Reserve(7);
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v9 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+17)] := v10;
    v11 := D.Reserve(2);
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+1)] := v12;
    D.Words[D.Check(Int64(v11)+0)] := 79;
    v13 := D.Pool()+16;
    D.ResultWord(v13);
    D.ResultWord(6);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+17)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.RestoreValues(v14);
    D.ResultWord(0);
    PC := 181;
    D.Invoke(D.Target(4),4);
    Exit;
  B181:
    D.Release(3);
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 195;
    D.Invoke(D.Target(3),1);
    Exit;
  B195:
    PC := 196;
    D.Enter(3,D.Frame^);
    Exit;
  B196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(28);
    PC := 203;
    D.Invoke(D.Target(3),30);
    Exit;
  B203:
    PC := 204;
    D.Enter(3,D.Frame^);
    Exit;
  B204:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 90);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(218); goto B218 end end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 77);
    D.ResultWord(v3);
    begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Argument();
    if v1=0 then begin D.Step(221); goto B221 end else begin D.Step(220); goto B220 end;
  B220:
    PC := 221;
    D.Enter(4,D.Frame^);
    Exit;
  B221:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Bytes[D.ByteIndex(v4,6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Bytes[D.ByteIndex(v6,7)];
    v8 := LongInt(Cardinal(v7) shl (8 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v9);
    D.ResultWord(4);
    PC := 242;
    D.Invoke(D.Target(7),3);
    Exit;
  B242:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v2,24)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Bytes[D.ByteIndex(v4,25)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 258;
    D.Invoke(D.Target(3),16);
    Exit;
  B258:
    PC := 259;
    D.Enter(3,D.Frame^);
    Exit;
  B259:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := LongInt(Cardinal(v4) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 269;
    D.Invoke(D.Target(3),30);
    Exit;
  B269:
    PC := 270;
    D.Enter(3,D.Frame^);
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Bytes[D.ByteIndex(v4,9)];
    v6 := LongInt(Cardinal(v5) shl (12 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Bytes[D.ByteIndex(v8,4)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Bytes[D.ByteIndex(v10,5)];
    v12 := LongInt(Cardinal(v11) shl (8 and 31));
    v13 := LongInt(Int64(v9) + (v12));
    v14 := LongInt(Cardinal(v13) shl (9 and 31));
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Check(D.Frame^+15)] := v16;
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v17) + (1));
    v19 := Ord(v16 > v18);
    if v19=0 then begin D.Step(317); goto B317 end else begin D.Step(303); goto B303 end;
  B303:
    v1 := D.Pool()+19;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 314;
    D.Invoke(D.Target(1),5);
    Exit;
  B314:
    D.Finished^ := True;
    Exit;
  B317:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 323;
    D.Invoke(D.Target(3),16);
    Exit;
  B323:
    PC := 324;
    D.Enter(3,D.Frame^);
    Exit;
  B324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 330;
    D.Invoke(D.Target(3),30);
    Exit;
  B330:
    PC := 331;
    D.Enter(3,D.Frame^);
    Exit;
  B331:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 336;
    D.Invoke(D.Target(3),3);
    Exit;
  B336:
    PC := 337;
    D.Enter(3,D.Frame^);
    Exit;
  B337:
    v1 := D.Words[D.Global(3)];
    v2 := SarLongInt(v1,2 and 31);
    v3 := v2 and (65535);
    D.Words[D.Check(D.Frame^+16)] := v3;
    D.Words[D.Check(D.Frame^+11)] := 0;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+17)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(422); goto B422 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := v4 and (65535);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v7))];
    v10 := SarLongInt(v9,16 and 31);
    v11 := LongInt(Cardinal(v10) shl (4 and 31));
    v12 := LongInt(Int64(v5) + (v11));
    D.Words[D.Check(D.Frame^+13)] := v12;
    v13 := D.Words[D.Global(3)];
    v14 := D.Words[D.Check(D.Frame^+13)];
    v15 := D.Words[D.Global(4)];
    if (v14<0) or (v14>v15) then D.Trap('range');
    v16 := D.Bytes[D.ByteIndex(v13,v14)];
    v17 := D.Words[D.Global(3)];
    v18 := D.Words[D.Check(D.Frame^+13)];
    v19 := LongInt(Int64(v18) + (1));
    v20 := D.Words[D.Global(4)];
    if (v19<0) or (v19>v20) then D.Trap('range');
    v21 := D.Bytes[D.ByteIndex(v17,v19)];
    v22 := LongInt(Cardinal(v21) shl (8 and 31));
    v23 := LongInt(Int64(v16) + (v22));
    v24 := D.Words[D.Check(D.Frame^+16)];
    v25 := LongInt(Int64(v23) + (v24));
    D.Words[D.Check(D.Frame^+12)] := v25;
    v26 := D.Words[D.Global(3)];
    v27 := D.Words[D.Check(D.Frame^+13)];
    v28 := D.Words[D.Global(4)];
    if (v27<0) or (v27>v28) then D.Trap('range');
    v29 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v26,v27)] := Byte(v29);
    v30 := D.Words[D.Global(3)];
    v31 := D.Words[D.Check(D.Frame^+13)];
    v32 := LongInt(Int64(v31) + (1));
    v33 := D.Words[D.Global(4)];
    if (v32<0) or (v32>v33) then D.Trap('range');
    v34 := D.Words[D.Check(D.Frame^+12)];
    v35 := LongInt(RorDWord(Cardinal(v34),8 and 31));
    D.Bytes[D.ByteIndex(v30,v32)] := Byte(v35);
    v36 := D.Words[D.Check(D.Frame^+11)];
    v37 := LongInt(Int64(v36) + (1));
    D.Words[D.Check(D.Frame^+11)] := v37;
    v38 := D.Words[D.Check(D.Frame^+17)];
    v39 := Ord(v37 > v38);
    if v39=0 then begin D.Step(356); goto B356 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 431;
    D.Invoke(D.Target(7),3);
    Exit;
  B431:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    if (48<0) or (48>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Bytes[D.ByteIndex(v3,16)];
    D.Bytes[D.ByteIndex(v1,48)] := Byte(v4);
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(6)];
    if (49<0) or (49>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Bytes[D.ByteIndex(v7,17)];
    D.Bytes[D.ByteIndex(v5,49)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Bytes[D.ByteIndex(v9,14)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Bytes[D.ByteIndex(v11,15)];
    v13 := LongInt(Cardinal(v12) shl (8 and 31));
    v14 := LongInt(Int64(v10) + (v13));
    v15 := D.Words[D.Check(D.Frame^+16)];
    v16 := LongInt(Int64(v14) + (v15));
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := D.Words[D.Global(5)];
    v18 := D.Words[D.Global(6)];
    if (50<0) or (50>v18) then D.Trap('range');
    v19 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v17,50)] := Byte(v19);
    v20 := D.Words[D.Global(5)];
    v21 := D.Words[D.Global(6)];
    if (51<0) or (51>v21) then D.Trap('range');
    v22 := D.Words[D.Check(D.Frame^+12)];
    v23 := LongInt(RorDWord(Cardinal(v22),8 and 31));
    D.Bytes[D.ByteIndex(v20,51)] := Byte(v23);
    v24 := D.Words[D.Global(5)];
    v25 := D.Words[D.Global(6)];
    if (52<0) or (52>v25) then D.Trap('range');
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Bytes[D.ByteIndex(v26,20)];
    D.Bytes[D.ByteIndex(v24,52)] := Byte(v27);
    v28 := D.Words[D.Global(5)];
    v29 := D.Words[D.Global(6)];
    if (53<0) or (53>v29) then D.Trap('range');
    v30 := D.Words[D.Check(D.Frame^+8)];
    v31 := D.Bytes[D.ByteIndex(v30,21)];
    D.Bytes[D.ByteIndex(v28,53)] := Byte(v31);
    v32 := D.Words[D.Check(D.Frame^+8)];
    v33 := D.Bytes[D.ByteIndex(v32,22)];
    v34 := D.Words[D.Check(D.Frame^+8)];
    v35 := D.Bytes[D.ByteIndex(v34,23)];
    v36 := LongInt(Cardinal(v35) shl (8 and 31));
    v37 := LongInt(Int64(v33) + (v36));
    v38 := D.Words[D.Check(D.Frame^+16)];
    v39 := LongInt(Int64(v37) + (v38));
    D.Words[D.Check(D.Frame^+12)] := v39;
    v40 := D.Words[D.Global(5)];
    v41 := D.Words[D.Global(6)];
    if (54<0) or (54>v41) then D.Trap('range');
    v42 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v40,54)] := Byte(v42);
    v43 := D.Words[D.Global(5)];
    v44 := D.Words[D.Global(6)];
    if (55<0) or (55>v44) then D.Trap('range');
    v45 := D.Words[D.Check(D.Frame^+12)];
    v46 := LongInt(RorDWord(Cardinal(v45),8 and 31));
    D.Bytes[D.ByteIndex(v43,55)] := Byte(v46);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B532, B543, B549, B557, B570, B579;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      532: goto B532;
      543: goto B543;
      549: goto B549;
      557: goto B557;
      570: goto B570;
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B532:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(579); goto B579 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 43);
    if v2=0 then begin D.Step(557); goto B557 end else begin D.Step(549); goto B549 end;
  B549:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    begin D.Step(570); goto B570 end;
  B557:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Pool()+24;
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>43) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(543); goto B543 end else begin D.Step(579); goto B579 end;
  B579:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B580, B594, B601, B603, B613, B625, B637, B643, B645, B654, B664, B668, B676, B678, B680, B689, B699, B703, B705, B710, B720, B729, B735, B737, B746, B754, B762;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      580: goto B580;
      594: goto B594;
      601: goto B601;
      603: goto B603;
      613: goto B613;
      625: goto B625;
      637: goto B637;
      643: goto B643;
      645: goto B645;
      654: goto B654;
      664: goto B664;
      668: goto B668;
      676: goto B676;
      678: goto B678;
      680: goto B680;
      689: goto B689;
      699: goto B699;
      703: goto B703;
      705: goto B705;
      710: goto B710;
      720: goto B720;
      729: goto B729;
      735: goto B735;
      737: goto B737;
      746: goto B746;
      754: goto B754;
      762: goto B762;
    else D.Trap('invalid continuation') end;
  B580:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 594;
    D.Invoke(D.Target(4),12);
    Exit;
  B594:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(603); goto B603 end else begin D.Step(601); goto B601 end;
  B601:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B603:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 86);
    if v5=0 then begin D.Step(643); goto B643 end else begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 68);
    if v6=0 then begin D.Step(643); goto B643 end else begin D.Step(625); goto B625 end;
  B625:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 85);
    if v6=0 then begin D.Step(643); goto B643 end else begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(645); goto B645 end;
  B643:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B645:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 654;
    D.Invoke(D.Target(4),12);
    Exit;
  B654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 664;
    D.Invoke(D.Target(4),15);
    Exit;
  B664:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(676); goto B676 end end else begin D.Step(668); goto B668 end;
  B668:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    D.ResultWord(v5);
    begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Argument();
    if v1=0 then begin D.Step(680); goto B680 end else begin D.Step(678); goto B678 end;
  B678:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 689;
    D.Invoke(D.Target(4),12);
    Exit;
  B689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+8);
    v5 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 699;
    D.Invoke(D.Target(4),15);
    Exit;
  B699:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(705); goto B705 end else begin D.Step(703); goto B703 end;
  B703:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(729); goto B729 end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 75);
    if v5=0 then begin D.Step(729); goto B729 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Cardinal(v2) shl (10 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(737); goto B737 end else begin D.Step(735); goto B735 end;
  B735:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B737:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    PC := 746;
    D.Invoke(D.Target(4),12);
    Exit;
  B746:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(762); goto B762 end end else begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 37);
    D.ResultWord(v5);
    begin D.Step(762); goto B762 end;
  B762:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B763, B772, B779, B781, B788, B790, B795, B798, B813, B824, B827;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      763: goto B763;
      772: goto B772;
      779: goto B779;
      781: goto B781;
      788: goto B788;
      790: goto B790;
      795: goto B795;
      798: goto B798;
      813: goto B813;
      824: goto B824;
      827: goto B827;
    else D.Trap('invalid continuation') end;
  B763:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 779;
    D.Invoke(D.Target(6),52);
    Exit;
  B779:
    v1 := D.Argument();
    if v1=0 then begin D.Step(813); goto B813 end else begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 788;
    D.Enter(6,D.Frame^);
    Exit;
  B788:
    v1 := D.Argument();
    if v1=0 then begin D.Step(772); goto B772 end else begin D.Step(790); goto B790 end;
  B790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(798); goto B798 end else begin D.Step(795); goto B795 end;
  B795:
    D.Trap('TRAP 72');
    Exit;
  B798:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(5)] := v1;
    D.Words[D.Global(6)] := 63;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v2)+16);
    D.Words[D.Global(3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) - (65));
    D.Words[D.Global(4)] := v5;
    D.ReturnFrame();
    Exit;
  B813:
    v1 := D.Pool()+35;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 824;
    D.Invoke(D.Target(1),5);
    Exit;
  B824:
    D.Finished^ := True;
    Exit;
  B827:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B828, B853, B864, B867, B874, B877, B910, B921, B924, B925, B926, B942, B965, B971, B980, B986, B999, B1003, B1005, B1008, B1010, B1014;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      828: goto B828;
      853: goto B853;
      864: goto B864;
      867: goto B867;
      874: goto B874;
      877: goto B877;
      910: goto B910;
      921: goto B921;
      924: goto B924;
      925: goto B925;
      926: goto B926;
      942: goto B942;
      965: goto B965;
      971: goto B971;
      980: goto B980;
      986: goto B986;
      999: goto B999;
      1003: goto B1003;
      1005: goto B1005;
      1008: goto B1008;
      1010: goto B1010;
      1014: goto B1014;
    else D.Trap('invalid continuation') end;
  B828:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(4)] := v1;
    D.Words[D.Global(5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(6)] := v2;
    D.Words[D.Global(2)] := 15982604;
    v3 := D.Bytes[D.ByteIndex(15982604,2)];
    v4 := Ord(v3 <> 3);
    if v4=0 then begin D.Step(867); goto B867 end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Pool()+41;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 864;
    D.Invoke(D.Target(1),5);
    Exit;
  B864:
    D.Finished^ := True;
    Exit;
  B867:
    v1 := D.Words[D.Global(2)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := v2 and (3);
    if v3=0 then begin D.Step(877); goto B877 end else begin D.Step(874); goto B874 end;
  B874:
    D.Trap('TRAP 72');
    Exit;
  B877:
    v1 := D.Words[D.Global(2)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(983040) + (v2));
    v4 := D.Words[D.Global(2)];
    v5 := D.Bytes[D.ByteIndex(v4,1)];
    v6 := LongInt(Cardinal(v5) shl (8 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := SarLongInt(v7,2 and 31);
    v9 := LongInt(Int64(15728640) + (v8));
    D.Words[D.Global(2)] := v9;
    v10 := D.ExternalWord(D.Target(2),3);
    v11 := LongInt(Int64(v10) + (1));
    v12 := Ord(v11 <> 1);
    if v12=0 then begin D.Step(924); goto B924 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Pool()+48;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 921;
    D.Invoke(D.Target(1),5);
    Exit;
  B921:
    D.Finished^ := True;
    Exit;
  B924:
    PC := 925;
    D.Enter(7,D.Frame^);
    Exit;
  B925:
    PC := 926;
    D.Enter(5,D.Frame^);
    Exit;
  B926:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := D.ExternalWord(D.Target(2),3);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := LongInt(Int64(0) + (0));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 942;
    D.Enter(2,D.Frame^);
    Exit;
  B942:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (15728640));
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Global(7)] := v3;
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    D.Words[D.Global(8)] := v4;
    v6 := D.Words[D.Global(7)];
    v7 := v6 and (15);
    v8 := D.Words[D.Global(7)];
    v9 := SarLongInt(v8,4 and 31);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 965;
    D.Enter(1,D.Frame^);
    Exit;
  B965:
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(9)] := 10000;
    begin D.Step(971); goto B971 end;
  B971:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(971); goto B971 end else begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Words[D.Global(2)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(965); goto B965 end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.Words[D.Global(8)];
    D.Mask^ := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(6)];
    if (60<0) or (60>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,60)];
    D.Words[D.Global(7)] := v4;
    v5 := Ord(v4=0);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1003); goto B1003 end end else begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 71);
    D.ResultWord(v2);
    begin D.Step(1003); goto B1003 end;
  B1003:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1005); goto B1005 end;
  B1005:
    D.Finished^ := True;
    Exit;
  B1008:
    begin D.Step(1014); goto B1014 end;
  B1010:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1014:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    32..78: Routine1;
    79..111: Routine3;
    112..131: Routine4;
    132..431: Routine2;
    532..579: Routine5;
    580..762: Routine6;
    763..827: Routine7;
    828..1014: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
