unit ExAot131_pmCrs;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from graph/pmCrs.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init131(var Image: TCodeModule);
procedure Run131(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init131(var Image: TCodeModule);
  const DataBytes: array[0..523] of Byte = (
    112,109,67,114,115,0,0,0,0,0,0,0,1,0,0,0,3,0,0,0,7,0,0,0,15,0,0,0,31,0,0,0,
    63,0,0,0,127,0,0,0,255,0,0,0,255,1,0,0,255,3,0,0,255,7,0,0,255,15,0,0,255,31,0,0,
    255,63,0,0,255,127,0,0,255,255,0,0,255,255,1,0,255,255,3,0,255,255,7,0,255,255,15,0,255,255,31,0,
    255,255,63,0,255,255,127,0,255,255,255,0,255,255,255,1,255,255,255,3,255,255,255,7,255,255,255,15,255,255,255,31,
    255,255,255,63,255,255,255,127,255,255,255,255,255,0,0,0,127,0,0,0,63,0,0,0,63,0,0,0,127,0,0,0,
    255,0,0,0,243,1,0,0,225,3,0,0,192,7,0,0,128,15,0,0,0,31,0,0,0,14,0,0,0,4,0,0,
    1,0,0,0,6,0,0,0,30,0,0,0,124,0,0,0,252,1,0,0,248,7,0,0,248,3,0,0,240,3,0,0,
    240,7,0,0,224,15,0,0,32,31,0,0,0,14,0,0,0,4,0,0,64,0,0,0,64,0,0,0,64,0,0,0,
    64,0,0,0,0,0,0,0,0,0,0,0,79,30,0,0,0,0,0,0,0,0,0,0,64,0,0,0,64,0,0,0,
    64,0,0,0,64,0,0,0,1,16,0,0,2,8,0,0,4,4,0,0,8,2,0,0,16,1,0,0,0,0,0,0,
    64,0,0,0,0,0,0,0,16,1,0,0,8,2,0,0,4,4,0,0,2,8,0,0,1,16,0,0,252,255,7,0,
    16,0,1,0,16,0,1,0,16,0,1,0,48,21,1,0,32,138,0,0,32,128,0,0,64,64,0,0,128,36,0,0,
    128,32,0,0,128,49,0,0,128,32,0,0,128,36,0,0,64,64,0,0,32,128,0,0,32,138,0,0,48,21,1,0,
    144,42,1,0,80,85,1,0,176,170,1,0,252,255,7,0,144,8,0,0,118,6,0,0,224,6,0,0,154,5,0,0,
    163,4,0,0,93,6,0,0,227,7,0,0,199,4,0,0,8,5,0,0,68,0,0,0,252,1,0,0,74,0,0,0,
    93,4,0,0,141,5,0,0,235,6,0,0,74,7,0,0,27,8,0,0,13,0,0,0,54,1,0,0,12,0,0,0,
    10,0,0,0,8,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pmCrs'; Path := Name+'.pas';
    Pool := 108; Procs := 17; Code := Procs;
    Multi := 3; Extra := 324;
    Globals := 29; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 130;
    Imports[2].Target := 6;
    Imports[3].Target := 72;
    Imports[4].Target := 35;
    Imports[5].Target := 66;
    Imports[6].Target := 56;
    Imports[7].Target := 55;
    Imports[8].Target := 68;
  end end;

procedure Run131(var PC: Integer; const D: TDirectContext);
  procedure Routine9;
  label B68;
  begin
    case PC of
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B68:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 132;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B74, B157, B163, B173, B178, B182, B188, B209, B245, B262, B285, B304, B308, B314, B335, B379, B396, B424, B447, B451, B457, B462, B488, B507;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47: LongInt;
  begin
    case PC of
      74: goto B74;
      157: goto B157;
      163: goto B163;
      173: goto B173;
      178: goto B178;
      182: goto B182;
      188: goto B188;
      209: goto B209;
      245: goto B245;
      262: goto B262;
      285: goto B285;
      304: goto B304;
      308: goto B308;
      314: goto B314;
      335: goto B335;
      379: goto B379;
      396: goto B396;
      424: goto B424;
      447: goto B447;
      451: goto B451;
      457: goto B457;
      462: goto B462;
      488: goto B488;
      507: goto B507;
    else D.Trap('invalid continuation') end;
  B74:
    D.SaveValues();
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-9)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+19)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v5 < 0);
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^-8)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Global(12)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := Ord(v11 > v13);
    v15 := LongInt(Int64(v7) - (v14));
    D.Words[D.Check(D.Frame^+5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+10)];
    v19 := Ord(v18 < 0);
    v20 := LongInt(Int64(v16) + (v19));
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+10)];
    v23 := D.Words[D.Check(D.Frame^-8)];
    v24 := LongInt(Int64(v22) + (v23));
    v25 := D.Words[D.Global(12)];
    v26 := D.Words[D.Check(Int64(v25)+6)];
    v27 := Ord(v24 > v26);
    v28 := LongInt(Int64(v20) - (v27));
    D.Words[D.Check(D.Frame^+6)] := v28;
    v29 := D.Pool()+2;
    v30 := D.Words[D.Check(D.Frame^-8)];
    if (v30<0) or (v30>32) then D.Trap('range');
    v31 := D.Words[D.Check(Int64(v29)+(v30))];
    v32 := D.Words[D.Check(D.Frame^)];
    v33 := D.Words[D.Check(Int64(v32)+7)];
    v34 := LongInt(RolDWord(Cardinal(v31),v33 and 31));
    D.Words[D.Check(D.Frame^+13)] := v34;
    v35 := D.Pool()+2;
    v36 := D.Words[D.Check(D.Frame^)];
    v37 := D.Words[D.Check(Int64(v36)+7)];
    if (v37<0) or (v37>32) then D.Trap('range');
    v38 := D.Words[D.Check(Int64(v35)+(v37))];
    D.Words[D.Check(D.Frame^+14)] := v38;
    v39 := D.Words[D.Check(D.Frame^+13)];
    v40 := D.Words[D.Check(D.Frame^+14)];
    v41 := v39 and not (v40);
    D.Words[D.Check(D.Frame^+15)] := v41;
    v42 := D.Words[D.Check(D.Frame^+13)];
    v43 := D.Words[D.Check(D.Frame^+14)];
    v44 := v42 and (v43);
    D.Words[D.Check(D.Frame^+16)] := v44;
    v45 := D.Words[D.Check(D.Frame^)];
    v46 := D.Words[D.Check(Int64(v45)+8)];
    v47 := Ord(v46 < 0);
    if v47=0 then begin D.Step(163); goto B163 end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    D.Words[D.Check(D.Frame^+16)] := 0;
    begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^-8)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(12)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(178); goto B178 end else begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+16)] := v1;
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(178); goto B178 end;
  B178:
    v1 := D.Words[D.Check(D.Frame^-7)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(304); goto B304 end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(RolDWord(Cardinal(v5),v7 and 31));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := LongInt(RolDWord(Cardinal(v10),v12 and 31));
    D.Words[D.Check(D.Frame^+14)] := v13;
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^-3)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v6,v7,2);
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(D.Frame^+15)];
    v12 := v10 and (v11);
    v13 := v9 and not (v12);
    D.Words[D.Check(Int64(v8)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(D.Frame^+13)];
    v17 := D.Words[D.Check(D.Frame^+16)];
    v18 := v16 and (v17);
    v19 := v15 and not (v18);
    D.Words[D.Check(Int64(v14)+0)] := v19;
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := v20 and (1);
    if v21=0 then begin D.Step(262); goto B262 end else begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := v3 and (v4);
    v6 := v2 or (v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := v9 and (v10);
    v12 := v8 or (v11);
    D.Words[D.Check(Int64(v7)+0)] := v12;
    begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Check(D.Frame^-3);
    v2 := D.Words[D.Check(D.Frame^+19)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^-9)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^-9)];
    v7 := LongInt(RorDWord(Cardinal(v5),v6 and 31));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Check(D.Frame^+17);
    Dec(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(209); goto B209 end else begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^-2);
    v4 := D.Words[D.Check(D.Frame^-9)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^-1);
    v6 := D.Words[D.Check(D.Frame^-9)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^+18);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(182); goto B182 end;
  B304:
    v1 := D.Words[D.Check(D.Frame^-6)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(308); goto B308 end;
  B308:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(447); goto B447 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := LongInt(RolDWord(Cardinal(v5),v7 and 31));
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := LongInt(RolDWord(Cardinal(v10),v12 and 31));
    D.Words[D.Check(D.Frame^+14)] := v13;
    begin D.Step(335); goto B335 end;
  B335:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^-4)];
    D.ForwardWords(v4,v5,2);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+11)] := v9;
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+12)] := v10;
    v11 := D.Words[D.Check(D.Frame^-3)];
    v12 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v11,v12,2);
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := v15 and (v16);
    v18 := v14 and not (v17);
    D.Words[D.Check(Int64(v13)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+12)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+13)];
    v22 := D.Words[D.Check(D.Frame^+16)];
    v23 := v21 and (v22);
    v24 := v20 and not (v23);
    D.Words[D.Check(Int64(v19)+0)] := v24;
    v25 := D.Words[D.Check(D.Frame^+10)];
    v26 := v25 and (1);
    if v26=0 then begin D.Step(396); goto B396 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    v5 := v3 and (v4);
    v6 := v2 or (v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(D.Frame^+16)];
    v11 := v9 and (v10);
    v12 := v8 or (v11);
    D.Words[D.Check(Int64(v7)+0)] := v12;
    begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Check(D.Frame^-3);
    v2 := D.Words[D.Check(D.Frame^+19)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^-4);
    v4 := D.Words[D.Check(D.Frame^+19)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^+9);
    v6 := D.Words[D.Check(D.Frame^-9)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^-9)];
    v9 := LongInt(RorDWord(Cardinal(v7),v8 and 31));
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Check(D.Frame^+17);
    Dec(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(335); goto B335 end else begin D.Step(424); goto B424 end;
  B424:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^-2);
    v6 := D.Words[D.Check(D.Frame^-9)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^-1);
    v8 := D.Words[D.Check(D.Frame^-9)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Check(D.Frame^+18);
    Dec(D.Words[D.Check(v9)],1);
    begin D.Step(308); goto B308 end;
  B447:
    v1 := D.Words[D.Check(D.Frame^-5)];
    D.Words[D.Check(D.Frame^+18)] := v1;
    begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(507); goto B507 end else begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(D.Frame^+17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^-4)];
    D.ForwardWords(v4,v5,2);
    v6 := D.Check(D.Frame^-4);
    v7 := D.Words[D.Check(D.Frame^+19)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Check(D.Frame^+9);
    v9 := D.Words[D.Check(D.Frame^-9)];
    Inc(D.Words[D.Check(v8)],v9);
    v10 := D.Check(D.Frame^+17);
    Dec(D.Words[D.Check(v10)],1);
    v11 := D.Words[D.Check(D.Frame^+17)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(462); goto B462 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^-2);
    v4 := D.Words[D.Check(D.Frame^-9)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Check(D.Frame^-1);
    v6 := D.Words[D.Check(D.Frame^-9)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Check(D.Frame^+18);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(451); goto B451 end;
  B507:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B508, B584, B590, B599, B621, B630, B636, B645, B651, B689, B730, B735, B741, B782, B787, B792, B800, B925, B929, B934, B942, B1007, B1011, B1016, B1057, B1061, B1103, B1105;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56: LongInt;
  begin
    case PC of
      508: goto B508;
      584: goto B584;
      590: goto B590;
      599: goto B599;
      621: goto B621;
      630: goto B630;
      636: goto B636;
      645: goto B645;
      651: goto B651;
      689: goto B689;
      730: goto B730;
      735: goto B735;
      741: goto B741;
      782: goto B782;
      787: goto B787;
      792: goto B792;
      800: goto B800;
      925: goto B925;
      929: goto B929;
      934: goto B934;
      942: goto B942;
      1007: goto B1007;
      1011: goto B1011;
      1016: goto B1016;
      1057: goto B1057;
      1061: goto B1061;
      1103: goto B1103;
      1105: goto B1105;
    else D.Trap('invalid continuation') end;
  B508:
    D.Reserve(22);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Global(5)];
    v8 := LongInt(Int64(v7) + (15));
    if (v8<0) or (v8>30) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v8)*10);
    D.Words[D.Check(D.Frame^+25)] := v9;
    v10 := D.Words[D.Global(6)];
    v11 := D.Words[D.Check(D.Frame^+25)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(D.Frame^+10)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+25)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v14) - (v16));
    D.Words[D.Check(D.Frame^+8)] := v17;
    v18 := D.Words[D.Check(D.Frame^+25)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    D.Words[D.Check(D.Frame^+17)] := v19;
    v20 := D.Words[D.Global(7)];
    v21 := D.Words[D.Check(D.Frame^+25)];
    v22 := D.Words[D.Check(Int64(v21)+4)];
    v23 := LongInt(Int64(v20) - (v22));
    D.Words[D.Check(D.Frame^+11)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := D.Words[D.Check(D.Frame^+25)];
    v26 := D.Words[D.Check(Int64(v25)+4)];
    v27 := LongInt(Int64(v24) - (v26));
    D.Words[D.Check(D.Frame^+9)] := v27;
    v28 := D.Words[D.Check(D.Frame^+25)];
    v29 := D.Words[D.Check(Int64(v28)+2)];
    D.Words[D.Check(D.Frame^+18)] := v29;
    v30 := D.Words[D.Check(D.Frame^+25)];
    v31 := D.Words[D.Check(Int64(v30)+0)];
    D.Words[D.Check(D.Frame^+19)] := v31;
    v32 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+14)] := v32;
    v33 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+16)] := v33;
    v34 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+21)] := v34;
    v35 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+20)] := v35;
    v36 := D.Words[D.Check(D.Frame^+9)];
    v37 := Ord(v36 < 0);
    if v37=0 then begin D.Step(590); goto B590 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Check(D.Frame^+21);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+21)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(621); goto B621 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+21)] := v4;
    v5 := D.Check(D.Frame^+17);
    v6 := D.Words[D.Check(D.Frame^+19)];
    v7 := D.Words[D.Check(D.Frame^+21)];
    v8 := LongInt(Int64(v6) - (v7));
    Inc(D.Words[D.Check(v5)],v8);
    v9 := D.Check(D.Frame^+18);
    v10 := D.Words[D.Check(D.Frame^+19)];
    v11 := D.Words[D.Check(D.Frame^+21)];
    v12 := LongInt(Int64(v10) - (v11));
    Inc(D.Words[D.Check(v9)],v12);
    begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(636); goto B636 end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Check(D.Frame^+20);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    D.Words[D.Check(D.Frame^+11)] := 0;
    begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(651); goto B651 end else begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+20)] := v4;
    begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (31);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+21)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := SarLongInt(v11,5 and 31);
    v13 := LongInt(Int64(v10) + (v12));
    D.Words[D.Check(D.Frame^+15)] := v13;
    v14 := D.Words[D.Global(11)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := D.Words[D.Check(D.Frame^+20)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := SarLongInt(v22,5 and 31);
    v24 := LongInt(Int64(v21) + (v23));
    D.Words[D.Check(D.Frame^+13)] := v24;
    v25 := D.Words[D.Check(D.Frame^+4)];
    v26 := Ord(v25 = 1);
    if v26=0 then begin D.Step(735); goto B735 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Reserve(9);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+8)] := v7;
    v8 := D.Words[D.Global(11)];
    v9 := LongInt(Int64(v8) + (6));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Global(9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 730;
    D.Enter(11,D.Frame^);
    Exit;
  B730:
    D.Release(9);
    begin D.Step(1105); goto B1105 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(787); goto B787 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Reserve(9);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+8)] := v7;
    v8 := D.Words[D.Global(11)];
    v9 := LongInt(Int64(v8) + (6));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Global(9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 782;
    D.Enter(11,D.Frame^);
    Exit;
  B782:
    D.Release(9);
    begin D.Step(1105); goto B1105 end;
  B787:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(929); goto B929 end else begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(929); goto B929 end else begin D.Step(800); goto B800 end;
  B800:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) * (v4));
    Inc(D.Words[D.Check(v1)],v5);
    v6 := D.Check(D.Frame^+14);
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    v9 := LongInt(Int64(v8) - (2));
    Inc(D.Words[D.Check(v6)],v9);
    v10 := D.Check(D.Frame^+17);
    v11 := D.Words[D.Check(D.Frame^+21)];
    v12 := LongInt(Int64(v11) - (1));
    Inc(D.Words[D.Check(v10)],v12);
    v13 := D.Check(D.Frame^+15);
    v14 := D.Words[D.Check(D.Frame^+21)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) * (v16));
    Inc(D.Words[D.Check(v13)],v17);
    v18 := D.Check(D.Frame^+16);
    v19 := D.Words[D.Check(D.Frame^+21)];
    v20 := LongInt(Cardinal(v19) shl (3 and 31));
    v21 := LongInt(Int64(v20) - (2));
    Inc(D.Words[D.Check(v18)],v21);
    v22 := D.Check(D.Frame^+18);
    v23 := D.Words[D.Check(D.Frame^+21)];
    v24 := LongInt(Int64(v23) - (1));
    Inc(D.Words[D.Check(v22)],v24);
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := D.Words[D.Check(D.Frame^+21)];
    v27 := LongInt(Int64(v25) + (v26));
    v28 := D.Words[D.Check(D.Frame^+11)];
    v29 := LongInt(Int64(v27) - (v28));
    D.Words[D.Check(D.Frame^+23)] := v29;
    v30 := D.Words[D.Check(D.Frame^+21)];
    v31 := D.Words[D.Check(D.Frame^+23)];
    v32 := LongInt(Int64(v30) - (v31));
    D.Words[D.Check(D.Frame^+22)] := v32;
    v33 := D.Words[D.Check(D.Frame^+20)];
    v34 := D.Words[D.Check(D.Frame^+23)];
    v35 := LongInt(Int64(v33) - (v34));
    D.Words[D.Check(D.Frame^+24)] := v35;
    v36 := D.Reserve(9);
    v37 := -(1);
    D.Words[D.Check(Int64(v36)+0)] := v37;
    v38 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v36)+1)] := v38;
    v39 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(Int64(v36)+2)] := v39;
    v40 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v36)+3)] := v40;
    v41 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v36)+4)] := v41;
    v42 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v36)+5)] := v42;
    v43 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v36)+6)] := v43;
    v44 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v36)+7)] := v44;
    v45 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v36)+8)] := v45;
    v46 := D.Words[D.Global(11)];
    v47 := LongInt(Int64(v46) + (6));
    v48 := D.Words[D.Global(10)];
    v49 := LongInt(Int64(v48) - (1));
    if (v49<0) or (v49>7) then D.Trap('range');
    v50 := LongInt(Int64(v47) + (v49));
    v51 := D.Words[D.Check(D.Frame^+12)];
    v52 := -(v51);
    v53 := D.Words[D.Check(D.Frame^+13)];
    v54 := D.Words[D.Check(D.Frame^+15)];
    v55 := D.Words[D.Global(9)];
    v56 := LongInt(RorDWord(Cardinal(v55),3 and 31));
    D.ResultWord(v50);
    D.ResultWord(v52);
    D.ResultWord(v53);
    D.ResultWord(v54);
    D.ResultWord(v56);
    PC := 925;
    D.Enter(11,D.Frame^);
    Exit;
  B925:
    D.Release(9);
    begin D.Step(1105); goto B1105 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1011); goto B1011 end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(1011); goto B1011 end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+23)] := v5;
    v6 := D.Words[D.Check(D.Frame^+21)];
    v7 := D.Words[D.Check(D.Frame^+23)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+22)] := v8;
    v9 := D.Words[D.Check(D.Frame^+20)];
    v10 := D.Words[D.Check(D.Frame^+23)];
    v11 := LongInt(Int64(v9) - (v10));
    D.Words[D.Check(D.Frame^+24)] := v11;
    v12 := D.Reserve(9);
    D.Words[D.Check(Int64(v12)+0)] := 1;
    v13 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(Int64(v12)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+23)];
    D.Words[D.Check(Int64(v12)+3)] := v15;
    v16 := D.Words[D.Check(D.Frame^+24)];
    D.Words[D.Check(Int64(v12)+4)] := v16;
    v17 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v12)+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v12)+6)] := v18;
    v19 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v12)+7)] := v19;
    v20 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v12)+8)] := v20;
    v21 := D.Words[D.Global(11)];
    v22 := LongInt(Int64(v21) + (6));
    v23 := D.Words[D.Check(D.Frame^+12)];
    v24 := D.Words[D.Check(D.Frame^+13)];
    v25 := D.Words[D.Check(D.Frame^+15)];
    v26 := D.Words[D.Global(9)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    D.ResultWord(v24);
    D.ResultWord(v25);
    D.ResultWord(v26);
    PC := 1007;
    D.Enter(11,D.Frame^);
    Exit;
  B1007:
    D.Release(9);
    begin D.Step(1105); goto B1105 end;
  B1011:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1061); goto B1061 end else begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Reserve(9);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+2)] := 0;
    v3 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+8)] := v7;
    v8 := D.Words[D.Global(11)];
    v9 := LongInt(Int64(v8) + (6));
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Global(9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    PC := 1057;
    D.Enter(11,D.Frame^);
    Exit;
  B1057:
    D.Release(9);
    begin D.Step(1105); goto B1105 end;
  B1061:
    v1 := D.Reserve(9);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+19)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.Words[D.Check(Int64(v1)+3)] := 0;
    v4 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v1)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+8)] := v8;
    v9 := D.Words[D.Global(11)];
    v10 := LongInt(Int64(v9) + (6));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(D.Frame^+15)];
    v14 := D.Words[D.Global(9)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 1103;
    D.Enter(11,D.Frame^);
    Exit;
  B1103:
    D.Release(9);
    begin D.Step(1105); goto B1105 end;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Check(D.Frame^+19)];
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    D.ForwardWords(v3,v4,v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1117, B1130, B1136, B1146, B1155, B1162, B1167, B1177, B1186;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1117: goto B1117;
      1130: goto B1130;
      1136: goto B1136;
      1146: goto B1146;
      1155: goto B1155;
      1162: goto B1162;
      1167: goto B1167;
      1177: goto B1177;
      1186: goto B1186;
    else D.Trap('invalid continuation') end;
  B1117:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1155); goto B1155 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    if v8=0 then begin D.Step(1155); goto B1155 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(1167); goto B1167 end else begin D.Step(1162); goto B1162 end;
  B1162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := Ord(v2 >= v7);
    if v8=0 then begin D.Step(1186); goto B1186 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(1186); goto B1186 end;
  B1186:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1187, B1198, B1203, B1208, B1209, B1213, B1218, B1222;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1187: goto B1187;
      1198: goto B1198;
      1203: goto B1203;
      1208: goto B1208;
      1209: goto B1209;
      1213: goto B1213;
      1218: goto B1218;
      1222: goto B1222;
    else D.Trap('invalid continuation') end;
  B1187:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(2)] := 1;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1198;
    D.Enter(12,D.Frame^);
    Exit;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1203); goto B1203 end;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1208); goto B1208 end;
  B1208:
    D.ReturnFrame();
    Exit;
  B1209:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1218); goto B1218 end else begin D.Step(1213); goto B1213 end;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(7)] := v2;
    D.ReturnFrame();
    Exit;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1222;
    D.Enter(10,D.Frame^);
    Exit;
  B1222:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1223, B1233, B1238, B1240, B1242, B1243, B1244, B1247, B1252, B1257, B1273, B1275, B1278, B1283, B1287;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1223: goto B1223;
      1233: goto B1233;
      1238: goto B1238;
      1240: goto B1240;
      1242: goto B1242;
      1243: goto B1243;
      1244: goto B1244;
      1247: goto B1247;
      1252: goto B1252;
      1257: goto B1257;
      1273: goto B1273;
      1275: goto B1275;
      1278: goto B1278;
      1283: goto B1283;
      1287: goto B1287;
    else D.Trap('invalid continuation') end;
  B1223:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := -(15);
    v5 := Ord(v3 < v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1240); goto B1240 end end else begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 15);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1240); goto B1240 end end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1240); goto B1240 end;
  B1240:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1242); goto B1242 end;
  B1242:
    PC := 1243;
    D.Enter(9,D.Frame^);
    Exit;
  B1243:
    D.ReturnFrame();
    Exit;
  B1244:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1247); goto B1247 end;
  B1247:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1252); goto B1252 end;
  B1252:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1257;
    D.Enter(10,D.Frame^);
    Exit;
  B1257:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (15));
    if (v3<0) or (v3>30) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*10);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(5)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1275); goto B1275 end else begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(9)] := v1;
    begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1278); goto B1278 end;
  B1278:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1287;
    D.Enter(10,D.Frame^);
    Exit;
  B1287:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1288, B1304, B1313, B1319, B1328, B1338, B1345, B1355, B1362, B1368, B1372, B1374, B1375, B1376, B1379, B1384, B1389, B1406, B1411, B1416, B1420;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1288: goto B1288;
      1304: goto B1304;
      1313: goto B1313;
      1319: goto B1319;
      1328: goto B1328;
      1338: goto B1338;
      1345: goto B1345;
      1355: goto B1355;
      1362: goto B1362;
      1368: goto B1368;
      1372: goto B1372;
      1374: goto B1374;
      1375: goto B1375;
      1376: goto B1376;
      1379: goto B1379;
      1384: goto B1384;
      1389: goto B1389;
      1406: goto B1406;
      1411: goto B1411;
      1416: goto B1416;
      1420: goto B1420;
    else D.Trap('invalid continuation') end;
  B1288:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(1313); goto B1313 end else begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+0)] := 0;
    begin D.Step(1313); goto B1313 end;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    begin D.Step(1328); goto B1328 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1338); goto B1338 end;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v5 > v7);
    if v8=0 then begin D.Step(1362); goto B1362 end else begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(12)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.Check(Int64(v1)+3)] := v6;
    begin D.Step(1362); goto B1362 end;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <= 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1372); goto B1372 end end else begin D.Step(1368); goto B1368 end;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1374); goto B1374 end;
  B1374:
    PC := 1375;
    D.Enter(9,D.Frame^);
    Exit;
  B1375:
    D.ReturnFrame();
    Exit;
  B1376:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1384); goto B1384 end;
  B1384:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1389;
    D.Enter(10,D.Frame^);
    Exit;
  B1389:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (15));
    if (v3<0) or (v3>30) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*10);
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v5,v6,4);
    v7 := D.Words[D.Global(4)];
    if v7=0 then begin D.Step(1420); goto B1420 end else begin D.Step(1406); goto B1406 end;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1420); goto B1420 end else begin D.Step(1411); goto B1411 end;
  B1411:
    v1 := D.Global(6);
    v2 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1416;
    D.Enter(12,D.Frame^);
    Exit;
  B1416:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1420;
    D.Enter(10,D.Frame^);
    Exit;
  B1420:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1421, B1424, B1429, B1433;
  var v1, v2: LongInt;
  begin
    case PC of
      1421: goto B1421;
      1424: goto B1424;
      1429: goto B1429;
      1433: goto B1433;
    else D.Trap('invalid continuation') end;
  B1421:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1433); goto B1433 end else begin D.Step(1424); goto B1424 end;
  B1424:
    v1 := D.Global(6);
    v2 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1429;
    D.Enter(12,D.Frame^);
    Exit;
  B1429:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1433;
    D.Enter(10,D.Frame^);
    Exit;
  B1433:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1434, B1445, B1448, B1450, B1451, B1452, B1457, B1458, B1471, B1477, B1480, B1485, B1508, B1529, B1537, B1542, B1543, B1549, B1557, B1562, B1568, B1569, B1590, B1598, B1600, B1628;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1434: goto B1434;
      1445: goto B1445;
      1448: goto B1448;
      1450: goto B1450;
      1451: goto B1451;
      1452: goto B1452;
      1457: goto B1457;
      1458: goto B1458;
      1471: goto B1471;
      1477: goto B1477;
      1480: goto B1480;
      1485: goto B1485;
      1508: goto B1508;
      1529: goto B1529;
      1537: goto B1537;
      1542: goto B1542;
      1543: goto B1543;
      1549: goto B1549;
      1557: goto B1557;
      1562: goto B1562;
      1568: goto B1568;
      1569: goto B1569;
      1590: goto B1590;
      1598: goto B1598;
      1600: goto B1600;
      1628: goto B1628;
    else D.Trap('invalid continuation') end;
  B1434:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(15);
    v4 := Ord(v2 < v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1448); goto B1448 end end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 15);
    D.ResultWord(v2);
    begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1452); goto B1452 end else begin D.Step(1450); goto B1450 end;
  B1450:
    PC := 1451;
    D.Enter(9,D.Frame^);
    Exit;
  B1451:
    D.ReturnFrame();
    Exit;
  B1452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1458); goto B1458 end else begin D.Step(1457); goto B1457 end;
  B1457:
    D.ReturnFrame();
    Exit;
  B1458:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (15));
    if (v3<0) or (v3>30) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*10);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1477); goto B1477 end else begin D.Step(1471); goto B1471 end;
  B1471:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 144;
    D.ReturnFrame();
    Exit;
  B1477:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(1485); goto B1485 end else begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1485;
    D.Enter(10,D.Frame^);
    Exit;
  B1485:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (15));
    if (v3<0) or (v3>30) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*10);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Global(5)];
    v8 := LongInt(Int64(v7) + (15));
    if (v8<0) or (v8>30) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v8)*10);
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v5 <> v10);
    if v11=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1508); goto B1508 end;
  B1508:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (15));
    if (v3<0) or (v3>30) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*10);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := D.Words[D.Global(10)];
    v8 := LongInt(Int64(v6) * (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Check(D.Frame^+6);
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1529;
    D.Invoke(D.Target(9),4);
    Exit;
  B1529:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1537); goto B1537 end;
  B1537:
    v1 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Global(3)] := v1;
    PC := 1542;
    D.Enter(13,D.Frame^);
    Exit;
  B1542:
    D.ReturnFrame();
    Exit;
  B1543:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1549;
    D.Invoke(D.Target(9),4);
    Exit;
  B1549:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1569); goto B1569 end else begin D.Step(1557); goto B1557 end;
  B1557:
    v1 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Global(3)] := v1;
    PC := 1562;
    D.Enter(13,D.Frame^);
    Exit;
  B1562:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1568;
    D.Invoke(D.Target(9),5);
    Exit;
  B1568:
    D.ReturnFrame();
    Exit;
  B1569:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (15));
    if (v3<0) or (v3>30) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*10);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := D.Words[D.Global(10)];
    v8 := LongInt(Int64(v6) * (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Global(14);
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1590;
    D.Invoke(D.Target(9),5);
    Exit;
  B1590:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(14)] := v1;
    v2 := D.Global(15);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1598;
    D.Invoke(D.Target(9),5);
    Exit;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(15)] := v1;
    begin D.Step(1600); goto B1600 end;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (15));
    if (v4<0) or (v4>30) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*10);
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Global(9)] := v6;
    v7 := D.Words[D.Global(8)];
    v8 := D.Words[D.Global(13)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (15));
    if (v10<0) or (v10>30) then D.Trap('range');
    v11 := D.Check(Int64(v8)+Int64(v10)*10);
    v12 := LongInt(Int64(v11) + (6));
    D.ForwardWords(v7,v12,4);
    PC := 1628;
    D.Enter(13,D.Frame^);
    Exit;
  B1628:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1629, B1637, B1638, B1643, B1647, B1648, B1653;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1629: goto B1629;
      1637: goto B1637;
      1638: goto B1638;
      1643: goto B1643;
      1647: goto B1647;
      1648: goto B1648;
      1653: goto B1653;
    else D.Trap('invalid continuation') end;
  B1629:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(2)] := 1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1638); goto B1638 end else begin D.Step(1637); goto B1637 end;
  B1637:
    D.ReturnFrame();
    Exit;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v1;
    if v1=0 then begin D.Step(1648); goto B1648 end else begin D.Step(1643); goto B1643 end;
  B1643:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1647;
    D.Enter(10,D.Frame^);
    Exit;
  B1647:
    D.ReturnFrame();
    Exit;
  B1648:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(7)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1653;
    D.Enter(10,D.Frame^);
    Exit;
  B1653:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1654, B1661, B1678, B1687, B1692, B1698, B1701, B1705, B1708, B1710, B1712, B1716, B1719, B1724, B1729, B1732, B1736, B1745, B1750, B1756, B1759;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1654: goto B1654;
      1661: goto B1661;
      1678: goto B1678;
      1687: goto B1687;
      1692: goto B1692;
      1698: goto B1698;
      1701: goto B1701;
      1705: goto B1705;
      1708: goto B1708;
      1710: goto B1710;
      1712: goto B1712;
      1716: goto B1716;
      1719: goto B1719;
      1724: goto B1724;
      1729: goto B1729;
      1732: goto B1732;
      1736: goto B1736;
      1745: goto B1745;
      1750: goto B1750;
      1756: goto B1756;
      1759: goto B1759;
    else D.Trap('invalid continuation') end;
  B1654:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1661;
    D.Invoke(D.Target(6),2);
    Exit;
  B1661:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := Ord(v8 > 0);
    if v9=0 then begin D.Step(1712); goto B1712 end else begin D.Step(1678); goto B1678 end;
  B1678:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1687;
    D.Invoke(D.Target(6),1);
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1692); goto B1692 end;
  B1692:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(1698); goto B1698 end;
  B1698:
    PC := 1701;
    D.Invoke(D.Target(6),2);
    Exit;
  B1701:
    v1 := D.Argument();
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1708); goto B1708 end end else begin D.Step(1705); goto B1705 end;
  B1705:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1708); goto B1708 end;
  B1708:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1678); goto B1678 end else begin D.Step(1710); goto B1710 end;
  B1710:
    begin D.Step(1756); goto B1756 end;
  B1712:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1716); goto B1716 end;
  B1716:
    PC := 1719;
    D.Invoke(D.Target(7),5);
    Exit;
  B1719:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1756); goto B1756 end else begin D.Step(1724); goto B1724 end;
  B1724:
    D.ResultWord(20);
    PC := 1729;
    D.Invoke(D.Target(6),3);
    Exit;
  B1729:
    PC := 1732;
    D.Invoke(D.Target(6),2);
    Exit;
  B1732:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1716); goto B1716 end else begin D.Step(1736); goto B1736 end;
  B1736:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1745;
    D.Invoke(D.Target(6),1);
    Exit;
  B1745:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1756); goto B1756 end else begin D.Step(1750); goto B1750 end;
  B1750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(1756); goto B1756 end;
  B1756:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1759;
    D.Enter(12,D.Frame^);
    Exit;
  B1759:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1760, B1767, B1770;
  var v1, v2: LongInt;
  begin
    case PC of
      1760: goto B1760;
      1767: goto B1767;
      1770: goto B1770;
    else D.Trap('invalid continuation') end;
  B1760:
    D.Reserve(2);
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1767;
    D.Enter(1,D.Frame^);
    Exit;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1770;
    D.Enter(4,D.Frame^);
    Exit;
  B1770:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1771, B1791, B1823, B1834, B1865;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1771: goto B1771;
      1791: goto B1791;
      1823: goto B1823;
      1834: goto B1834;
      1865: goto B1865;
    else D.Trap('invalid continuation') end;
  B1771:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v5 >= 1);
    if v6=0 then begin D.Step(1823); goto B1823 end else begin D.Step(1791); goto B1791 end;
  B1791:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(RolDWord(Cardinal(v4),1 and 31));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(RorDWord(Cardinal(v10),1 and 31));
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := v11 or (v13);
    D.Words[D.Check(Int64(v8)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1823); goto B1823 end;
  B1823:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1865); goto B1865 end else begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := v8 or (v10);
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(RorDWord(Cardinal(v13),1 and 31));
    v15 := v11 or (v14);
    D.Words[D.Check(Int64(v7)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(D.Frame^+7)] := v17;
    v18 := D.Words[D.Check(D.Frame^+11)];
    v19 := Ord(v17 > v18);
    if v19=0 then begin D.Step(1834); goto B1834 end else begin D.Step(1865); goto B1865 end;
  B1865:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1866, B1890, B1898, B1903, B1909, B1917, B1927, B1928, B1933, B1938, B1944, B1952, B1960, B1991;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1866: goto B1866;
      1890: goto B1890;
      1898: goto B1898;
      1903: goto B1903;
      1909: goto B1909;
      1917: goto B1917;
      1927: goto B1927;
      1928: goto B1928;
      1933: goto B1933;
      1938: goto B1938;
      1944: goto B1944;
      1952: goto B1952;
      1960: goto B1960;
      1991: goto B1991;
    else D.Trap('invalid continuation') end;
  B1866:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := LongInt(Int64(v3) + (15));
    if (v4<0) or (v4>30) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Check(D.Frame^+9);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1890;
    D.Invoke(D.Target(9),4);
    Exit;
  B1890:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1903); goto B1903 end else begin D.Step(1898); goto B1898 end;
  B1898:
    v1 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1903:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1909;
    D.Invoke(D.Target(9),4);
    Exit;
  B1909:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1928); goto B1928 end else begin D.Step(1917); goto B1917 end;
  B1917:
    v1 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1927;
    D.Invoke(D.Target(9),5);
    Exit;
  B1927:
    D.ReturnFrame();
    Exit;
  B1928:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1933;
    D.Invoke(D.Target(5),3);
    Exit;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1938;
    D.Invoke(D.Target(5),3);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1960); goto B1960 end else begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1952;
    D.Invoke(D.Target(9),5);
    Exit;
  B1952:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1960;
    D.Invoke(D.Target(9),5);
    Exit;
  B1960:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(Int64(v7)+3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(Int64(v10)+4)] := v12;
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := LongInt(Int64(v16) - (2));
    D.ForwardWords(v14,v15,v17);
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 1991;
    D.Enter(14,D.Frame^);
    Exit;
  B1991:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v2) + (15));
    if (v3<0) or (v3>30) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*10);
    v5 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v4)+5)] := v5;
    v6 := D.Words[D.Global(13)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := LongInt(Int64(v7) + (15));
    if (v8<0) or (v8>30) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v8)*10);
    v10 := LongInt(Int64(v9) + (6));
    v11 := D.Words[D.Global(8)];
    D.ForwardWords(v10,v11,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2019, B2026, B2031, B2036, B2041, B2046, B2051, B2059, B2061, B2062, B2063, B2072;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2019: goto B2019;
      2026: goto B2026;
      2031: goto B2031;
      2036: goto B2036;
      2041: goto B2041;
      2046: goto B2046;
      2051: goto B2051;
      2059: goto B2059;
      2061: goto B2061;
      2062: goto B2062;
      2063: goto B2063;
      2072: goto B2072;
    else D.Trap('invalid continuation') end;
  B2019:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2059); goto B2059 end end else begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2059); goto B2059 end end else begin D.Step(2031); goto B2031 end;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2059); goto B2059 end end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2059); goto B2059 end end else begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2059); goto B2059 end end else begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2059); goto B2059 end end else begin D.Step(2051); goto B2051 end;
  B2051:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(2147483644) shr (v1 and 31)));
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(2059); goto B2059 end;
  B2059:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2063); goto B2063 end else begin D.Step(2061); goto B2061 end;
  B2061:
    PC := 2062;
    D.Enter(9,D.Frame^);
    Exit;
  B2062:
    D.ReturnFrame();
    Exit;
  B2063:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2072;
    D.Enter(15,D.Frame^);
    Exit;
  B2072:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2075, B2091, B2097, B2108, B2114, B2125, B2131, B2142, B2148, B2161, B2167, B2191;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2075: goto B2075;
      2091: goto B2091;
      2097: goto B2097;
      2108: goto B2108;
      2114: goto B2114;
      2125: goto B2125;
      2131: goto B2131;
      2142: goto B2142;
      2148: goto B2148;
      2161: goto B2161;
      2167: goto B2167;
      2191: goto B2191;
    else D.Trap('invalid continuation') end;
  B2075:
    D.Reserve(1);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := -(1);
    D.Store(v2);
    v3 := D.Pool()+48;
    D.ResultWord(0);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(v3);
    D.ResultWord(12);
    PC := 2091;
    D.Enter(15,D.Frame^);
    Exit;
  B2091:
    D.Release(1);
    v1 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2097;
    D.Enter(7,D.Frame^);
    Exit;
  B2097:
    v1 := -(2);
    D.Store(v1);
    v2 := D.Pool()+35;
    D.ResultWord(0);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 2108;
    D.Enter(15,D.Frame^);
    Exit;
  B2108:
    D.Release(1);
    v1 := -(2);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2114;
    D.Enter(7,D.Frame^);
    Exit;
  B2114:
    v1 := -(4);
    D.Store(v1);
    v2 := D.Pool()+61;
    D.ResultWord(6);
    D.ResultWord(6);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 2125;
    D.Enter(15,D.Frame^);
    Exit;
  B2125:
    D.Release(1);
    v1 := -(4);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 2131;
    D.Enter(7,D.Frame^);
    Exit;
  B2131:
    v1 := -(5);
    D.Store(v1);
    v2 := D.Pool()+74;
    D.ResultWord(6);
    D.ResultWord(6);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 2142;
    D.Enter(15,D.Frame^);
    Exit;
  B2142:
    D.Release(1);
    v1 := -(5);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 2148;
    D.Enter(7,D.Frame^);
    Exit;
  B2148:
    v1 := -(3);
    D.Store(v1);
    v2 := D.Pool()+87;
    D.ResultWord(9);
    D.ResultWord(10);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 2161;
    D.Enter(15,D.Frame^);
    Exit;
  B2161:
    D.Release(1);
    v1 := -(3);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 2167;
    D.Enter(7,D.Frame^);
    Exit;
  B2167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 10;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (16));
    D.Words[D.Check(Int64(v2)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := 11;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(8)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) - (16));
    D.Words[D.Check(Int64(v7)+3)] := v10;
    v11 := -(3);
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 2191;
    D.Enter(8,D.Frame^);
    Exit;
  B2191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2192, B2204, B2210, B2216, B2224, B2244, B2329, B2333, B2356, B2362, B2368, B2375, B2381, B2387;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      2192: goto B2192;
      2204: goto B2204;
      2210: goto B2210;
      2216: goto B2216;
      2224: goto B2224;
      2244: goto B2244;
      2329: goto B2329;
      2333: goto B2333;
      2356: goto B2356;
      2362: goto B2362;
      2368: goto B2368;
      2375: goto B2375;
      2381: goto B2381;
      2387: goto B2387;
    else D.Trap('invalid continuation') end;
  B2192:
    D.Words[D.Global(11)] := 2147483520;
    v1 := D.Global(11);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 2204;
    D.Invoke(D.Target(8),8);
    Exit;
  B2204:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2210); goto B2210 end;
  B2210:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2216:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(18)] := 7;
    begin D.Step(2224); goto B2224 end;
  B2224:
    v1 := D.Global(10);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v4) shr (v2 and 31)));
    Inc(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Global(17)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(17)] := v7;
    v8 := D.Words[D.Global(18)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2224); goto B2224 end else begin D.Step(2244); goto B2244 end;
  B2244:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    v2 := D.Words[D.Global(12)];
    v3 := D.ExternalWord(D.Target(8),4);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v5)+8)] := 0;
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v6)+5)] := 0;
    v7 := D.Words[D.Global(12)];
    v8 := D.ExternalWord(D.Target(8),4);
    v9 := D.Words[D.Check(Int64(v8)+3)];
    D.Words[D.Check(Int64(v7)+7)] := v9;
    v10 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v10)+9)] := 0;
    v11 := D.Words[D.Global(12)];
    v12 := D.Words[D.Global(11)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v11)+1)] := v13;
    v14 := D.Words[D.Global(12)];
    v15 := D.Words[D.Check(Int64(v14)+1)];
    D.Words[D.Check(Int64(v14)+2)] := v15;
    v16 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v16)+0)] := 0;
    v17 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v17)+3)] := 0;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    v18 := D.Words[D.Global(12)];
    v19 := D.Words[D.Check(Int64(v18)+6)];
    v20 := SarLongInt(v19,1 and 31);
    D.Words[D.Global(6)] := v20;
    v21 := -(1);
    D.Words[D.Global(5)] := v21;
    v22 := D.Words[D.Global(12)];
    v23 := D.Words[D.Check(Int64(v22)+7)];
    v24 := SarLongInt(v23,1 and 31);
    D.Words[D.Global(7)] := v24;
    v25 := D.Words[D.Global(8)];
    v26 := D.Words[D.Global(12)];
    v27 := LongInt(Int64(v26) + (4));
    D.ForwardWords(v25,v27,4);
    v28 := D.Words[D.Global(8)];
    v29 := LongInt(Int64(v28) + (2));
    Dec(D.Words[D.Check(v29)],6);
    D.Words[D.Global(9)] := 1;
    v30 := D.Words[D.Global(8)];
    v31 := LongInt(Int64(v30) + (3));
    Dec(D.Words[D.Check(v31)],6);
    v32 := D.Words[D.Global(8)];
    v33 := LongInt(Int64(v32) + (1));
    Inc(D.Words[D.Check(v33)],6);
    v34 := D.Words[D.Global(13)];
    D.ResultWord(v34);
    D.ResultWord(309);
    PC := 2329;
    D.Invoke(D.Target(5),5);
    Exit;
  B2329:
    D.Words[D.Global(4)] := 0;
    PC := 2333;
    D.Enter(16,D.Frame^);
    Exit;
  B2333:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (15));
    if (v3<0) or (v3>30) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*10);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := D.Words[D.Global(10)];
    v8 := LongInt(Int64(v6) * (v7));
    D.Words[D.Global(17)] := v8;
    v9 := D.Global(14);
    v10 := D.Words[D.Global(17)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2356;
    D.Invoke(D.Target(9),4);
    Exit;
  B2356:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2368); goto B2368 end else begin D.Step(2362); goto B2362 end;
  B2362:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2368:
    v1 := D.Global(15);
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2375;
    D.Invoke(D.Target(9),4);
    Exit;
  B2375:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2387); goto B2387 end else begin D.Step(2381); goto B2381 end;
  B2381:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2387:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    68..68: Routine9;
    74..507: Routine11;
    508..1105: Routine10;
    1117..1186: Routine12;
    1187..1222: Routine4;
    1223..1287: Routine7;
    1288..1420: Routine8;
    1421..1433: Routine13;
    1434..1628: Routine3;
    1629..1653: Routine5;
    1654..1759: Routine1;
    1760..1770: Routine2;
    1771..1865: Routine14;
    1866..1991: Routine15;
    2019..2072: Routine6;
    2075..2191: Routine16;
    2192..2387: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
