unit ExAot520_pmCrs;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wnd/pmCrs.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init520(var Image: TCodeModule);
procedure Run520(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init520(var Image: TCodeModule);
  const DataBytes: array[0..839] of Byte = (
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
    144,42,1,0,80,85,1,0,176,170,1,0,252,255,7,0,0,4,0,0,0,14,0,0,0,31,0,0,128,63,0,0,
    192,127,0,0,0,14,0,0,16,14,1,0,24,14,3,0,28,14,7,0,254,255,15,0,255,255,31,0,254,255,15,0,
    28,14,7,0,24,14,3,0,16,14,1,0,0,14,0,0,192,127,0,0,128,63,0,0,0,31,0,0,0,14,0,0,
    0,4,0,0,16,0,0,0,56,0,0,0,124,0,0,0,254,0,0,0,255,1,0,0,56,0,0,0,56,0,0,0,
    56,0,0,0,56,0,0,0,56,0,0,0,56,0,0,0,56,0,0,0,255,1,0,0,254,0,0,0,124,0,0,0,
    56,0,0,0,16,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,16,16,0,0,
    24,48,0,0,28,112,0,0,254,255,0,0,255,255,1,0,254,255,0,0,28,112,0,0,24,48,0,0,16,16,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,63,0,0,0,31,0,0,0,15,0,0,0,
    31,0,0,0,59,0,0,0,113,4,0,0,224,6,0,0,192,7,0,0,128,7,0,0,192,7,0,0,224,7,0,0,
    224,7,0,0,192,7,0,0,128,7,0,0,192,7,0,0,224,6,0,0,113,4,0,0,59,0,0,0,31,0,0,0,
    15,0,0,0,31,0,0,0,63,0,0,0,15,9,0,0,118,6,0,0,0,7,0,0,154,5,0,0,163,4,0,0,
    93,6,0,0,7,8,0,0,199,4,0,0,8,5,0,0,68,0,0,0,252,1,0,0,74,0,0,0,93,4,0,0,
    141,5,0,0,15,7,0,0,110,7,0,0,63,8,0,0,13,0,0,0,54,1,0,0,12,0,0,0,10,0,0,0,
    8,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pmCrs'; Path := Name+'.pas';
    Pool := 187; Procs := 17; Code := Procs;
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

procedure Run520(var PC: Integer; const D: TDirectContext);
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
  label B1654, B1662, B1667, B1673, B1676, B1693, B1702, B1707, B1713, B1716, B1720, B1723, B1725, B1727, B1731, B1734, B1739, B1744, B1747, B1751, B1760, B1765, B1773, B1778, B1788, B1791;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1654: goto B1654;
      1662: goto B1662;
      1667: goto B1667;
      1673: goto B1673;
      1676: goto B1676;
      1693: goto B1693;
      1702: goto B1702;
      1707: goto B1707;
      1713: goto B1713;
      1716: goto B1716;
      1720: goto B1720;
      1723: goto B1723;
      1725: goto B1725;
      1727: goto B1727;
      1731: goto B1731;
      1734: goto B1734;
      1739: goto B1739;
      1744: goto B1744;
      1747: goto B1747;
      1751: goto B1751;
      1760: goto B1760;
      1765: goto B1765;
      1773: goto B1773;
      1778: goto B1778;
      1788: goto B1788;
      1791: goto B1791;
    else D.Trap('invalid continuation') end;
  B1654:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1667); goto B1667 end else begin D.Step(1662); goto B1662 end;
  B1662:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1673); goto B1673 end;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1673); goto B1673 end;
  B1673:
    PC := 1676;
    D.Invoke(D.Target(6),2);
    Exit;
  B1676:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := Ord(v8 > 0);
    if v9=0 then begin D.Step(1727); goto B1727 end else begin D.Step(1693); goto B1693 end;
  B1693:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1702;
    D.Invoke(D.Target(6),1);
    Exit;
  B1702:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1707); goto B1707 end;
  B1707:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(1713); goto B1713 end;
  B1713:
    PC := 1716;
    D.Invoke(D.Target(6),2);
    Exit;
  B1716:
    v1 := D.Argument();
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1723); goto B1723 end end else begin D.Step(1720); goto B1720 end;
  B1720:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1723); goto B1723 end;
  B1723:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1693); goto B1693 end else begin D.Step(1725); goto B1725 end;
  B1725:
    begin D.Step(1788); goto B1788 end;
  B1727:
    D.Words[D.Check(D.Frame^+12)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(1731); goto B1731 end;
  B1731:
    PC := 1734;
    D.Invoke(D.Target(7),5);
    Exit;
  B1734:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1788); goto B1788 end else begin D.Step(1739); goto B1739 end;
  B1739:
    D.ResultWord(20);
    PC := 1744;
    D.Invoke(D.Target(6),3);
    Exit;
  B1744:
    PC := 1747;
    D.Invoke(D.Target(6),2);
    Exit;
  B1747:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1773); goto B1773 end else begin D.Step(1751); goto B1751 end;
  B1751:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1760;
    D.Invoke(D.Target(6),1);
    Exit;
  B1760:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1788); goto B1788 end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    Inc(D.Words[D.Check(v3)],v4);
    begin D.Step(1788); goto B1788 end;
  B1773:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1731); goto B1731 end else begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],20);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(1731); goto B1731 end else begin D.Step(1788); goto B1788 end;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1791;
    D.Enter(12,D.Frame^);
    Exit;
  B1791:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1792, B1803, B1806;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1792: goto B1792;
      1803: goto B1803;
      1806: goto B1806;
    else D.Trap('invalid continuation') end;
  B1792:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1803;
    D.Enter(1,D.Frame^);
    Exit;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1806;
    D.Enter(4,D.Frame^);
    Exit;
  B1806:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1807, B1827, B1859, B1870, B1901;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      1807: goto B1807;
      1827: goto B1827;
      1859: goto B1859;
      1870: goto B1870;
      1901: goto B1901;
    else D.Trap('invalid continuation') end;
  B1807:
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
    if v6=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1827); goto B1827 end;
  B1827:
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
    if v18=0 then begin D.Step(1827); goto B1827 end else begin D.Step(1859); goto B1859 end;
  B1859:
    D.Words[D.Check(D.Frame^+7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (2));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1901); goto B1901 end else begin D.Step(1870); goto B1870 end;
  B1870:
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
    if v19=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1901); goto B1901 end;
  B1901:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1902, B1926, B1934, B1939, B1945, B1953, B1963, B1964, B1969, B1974, B1980, B1988, B1996, B2027;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1902: goto B1902;
      1926: goto B1926;
      1934: goto B1934;
      1939: goto B1939;
      1945: goto B1945;
      1953: goto B1953;
      1963: goto B1963;
      1964: goto B1964;
      1969: goto B1969;
      1974: goto B1974;
      1980: goto B1980;
      1988: goto B1988;
      1996: goto B1996;
      2027: goto B2027;
    else D.Trap('invalid continuation') end;
  B1902:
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
    PC := 1926;
    D.Invoke(D.Target(9),4);
    Exit;
  B1926:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B1939:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1945;
    D.Invoke(D.Target(9),4);
    Exit;
  B1945:
    v1 := D.ExternalWord(D.Target(9),2);
    D.Words[D.Global(2)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1964); goto B1964 end else begin D.Step(1953); goto B1953 end;
  B1953:
    v1 := D.ExternalWord(D.Target(9),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Check(D.Frame^+9);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1963;
    D.Invoke(D.Target(9),5);
    Exit;
  B1963:
    D.ReturnFrame();
    Exit;
  B1964:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1969;
    D.Invoke(D.Target(5),3);
    Exit;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1974;
    D.Invoke(D.Target(5),3);
    Exit;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(1996); goto B1996 end else begin D.Step(1980); goto B1980 end;
  B1980:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1988;
    D.Invoke(D.Target(9),5);
    Exit;
  B1988:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1996;
    D.Invoke(D.Target(9),5);
    Exit;
  B1996:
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
    PC := 2027;
    D.Enter(14,D.Frame^);
    Exit;
  B2027:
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
  label B2055, B2062, B2067, B2072, B2077, B2082, B2087, B2095, B2097, B2098, B2099, B2108;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2055: goto B2055;
      2062: goto B2062;
      2067: goto B2067;
      2072: goto B2072;
      2077: goto B2077;
      2082: goto B2082;
      2087: goto B2087;
      2095: goto B2095;
      2097: goto B2097;
      2098: goto B2098;
      2099: goto B2099;
      2108: goto B2108;
    else D.Trap('invalid continuation') end;
  B2055:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2095); goto B2095 end end else begin D.Step(2062); goto B2062 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2095); goto B2095 end end else begin D.Step(2067); goto B2067 end;
  B2067:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2095); goto B2095 end end else begin D.Step(2072); goto B2072 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2095); goto B2095 end end else begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2095); goto B2095 end end else begin D.Step(2082); goto B2082 end;
  B2082:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2095); goto B2095 end end else begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(2147483644) shr (v1 and 31)));
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(2095); goto B2095 end;
  B2095:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2099); goto B2099 end else begin D.Step(2097); goto B2097 end;
  B2097:
    PC := 2098;
    D.Enter(9,D.Frame^);
    Exit;
  B2098:
    D.ReturnFrame();
    Exit;
  B2099:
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
    PC := 2108;
    D.Enter(15,D.Frame^);
    Exit;
  B2108:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B2111, B2127, B2133, B2144, B2150, B2161, B2167, B2178, B2184, B2197, B2203, B2216, B2222, B2235, B2241, B2252, B2258, B2269, B2275, B2288, B2294, B2318;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2111: goto B2111;
      2127: goto B2127;
      2133: goto B2133;
      2144: goto B2144;
      2150: goto B2150;
      2161: goto B2161;
      2167: goto B2167;
      2178: goto B2178;
      2184: goto B2184;
      2197: goto B2197;
      2203: goto B2203;
      2216: goto B2216;
      2222: goto B2222;
      2235: goto B2235;
      2241: goto B2241;
      2252: goto B2252;
      2258: goto B2258;
      2269: goto B2269;
      2275: goto B2275;
      2288: goto B2288;
      2294: goto B2294;
      2318: goto B2318;
    else D.Trap('invalid continuation') end;
  B2111:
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
    PC := 2127;
    D.Enter(15,D.Frame^);
    Exit;
  B2127:
    D.Release(1);
    v1 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2133;
    D.Enter(7,D.Frame^);
    Exit;
  B2133:
    v1 := -(2);
    D.Store(v1);
    v2 := D.Pool()+35;
    D.ResultWord(0);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 2144;
    D.Enter(15,D.Frame^);
    Exit;
  B2144:
    D.Release(1);
    v1 := -(2);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2150;
    D.Enter(7,D.Frame^);
    Exit;
  B2150:
    v1 := -(4);
    D.Store(v1);
    v2 := D.Pool()+61;
    D.ResultWord(6);
    D.ResultWord(6);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 2161;
    D.Enter(15,D.Frame^);
    Exit;
  B2161:
    D.Release(1);
    v1 := -(4);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 2167;
    D.Enter(7,D.Frame^);
    Exit;
  B2167:
    v1 := -(5);
    D.Store(v1);
    v2 := D.Pool()+74;
    D.ResultWord(6);
    D.ResultWord(6);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 2178;
    D.Enter(15,D.Frame^);
    Exit;
  B2178:
    D.Release(1);
    v1 := -(5);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 2184;
    D.Enter(7,D.Frame^);
    Exit;
  B2184:
    v1 := -(6);
    D.Store(v1);
    v2 := D.Pool()+108;
    D.ResultWord(10);
    D.ResultWord(10);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 2197;
    D.Enter(15,D.Frame^);
    Exit;
  B2197:
    D.Release(1);
    v1 := -(6);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2203;
    D.Enter(7,D.Frame^);
    Exit;
  B2203:
    v1 := -(8);
    D.Store(v1);
    v2 := D.Pool()+129;
    D.ResultWord(4);
    D.ResultWord(8);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 2216;
    D.Enter(15,D.Frame^);
    Exit;
  B2216:
    D.Release(1);
    v1 := -(8);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2222;
    D.Enter(7,D.Frame^);
    Exit;
  B2222:
    v1 := -(7);
    D.Store(v1);
    v2 := D.Pool()+146;
    D.ResultWord(8);
    D.ResultWord(4);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(18);
    PC := 2235;
    D.Enter(15,D.Frame^);
    Exit;
  B2235:
    D.Release(1);
    v1 := -(7);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2241;
    D.Enter(7,D.Frame^);
    Exit;
  B2241:
    v1 := -(9);
    D.Store(v1);
    v2 := D.Pool()+165;
    D.ResultWord(5);
    D.ResultWord(5);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 2252;
    D.Enter(15,D.Frame^);
    Exit;
  B2252:
    D.Release(1);
    v1 := -(9);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2258;
    D.Enter(7,D.Frame^);
    Exit;
  B2258:
    v1 := -(10);
    D.Store(v1);
    v2 := D.Pool()+176;
    D.ResultWord(5);
    D.ResultWord(5);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 2269;
    D.Enter(15,D.Frame^);
    Exit;
  B2269:
    D.Release(1);
    v1 := -(10);
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 2275;
    D.Enter(7,D.Frame^);
    Exit;
  B2275:
    v1 := -(3);
    D.Store(v1);
    v2 := D.Pool()+87;
    D.ResultWord(9);
    D.ResultWord(10);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 2288;
    D.Enter(15,D.Frame^);
    Exit;
  B2288:
    D.Release(1);
    v1 := -(3);
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 2294;
    D.Enter(7,D.Frame^);
    Exit;
  B2294:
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
    PC := 2318;
    D.Enter(8,D.Frame^);
    Exit;
  B2318:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2319, B2331, B2337, B2343, B2351, B2371, B2456, B2460, B2483, B2489, B2495, B2502, B2508, B2514;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      2319: goto B2319;
      2331: goto B2331;
      2337: goto B2337;
      2343: goto B2343;
      2351: goto B2351;
      2371: goto B2371;
      2456: goto B2456;
      2460: goto B2460;
      2483: goto B2483;
      2489: goto B2489;
      2495: goto B2495;
      2502: goto B2502;
      2508: goto B2508;
      2514: goto B2514;
    else D.Trap('invalid continuation') end;
  B2319:
    D.Words[D.Global(11)] := 2147483520;
    v1 := D.Global(11);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 2331;
    D.Invoke(D.Target(8),8);
    Exit;
  B2331:
    v1 := D.ExternalWord(D.Target(8),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2343); goto B2343 end else begin D.Step(2337); goto B2337 end;
  B2337:
    v1 := D.ExternalWord(D.Target(8),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2343:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(18)] := 7;
    begin D.Step(2351); goto B2351 end;
  B2351:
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
    if v9=0 then begin D.Step(2351); goto B2351 end else begin D.Step(2371); goto B2371 end;
  B2371:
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
    PC := 2456;
    D.Invoke(D.Target(5),5);
    Exit;
  B2456:
    D.Words[D.Global(4)] := 0;
    PC := 2460;
    D.Enter(16,D.Frame^);
    Exit;
  B2460:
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
    PC := 2483;
    D.Invoke(D.Target(9),4);
    Exit;
  B2483:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2495); goto B2495 end else begin D.Step(2489); goto B2489 end;
  B2489:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2495:
    v1 := D.Global(15);
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2502;
    D.Invoke(D.Target(9),4);
    Exit;
  B2502:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2514); goto B2514 end else begin D.Step(2508); goto B2508 end;
  B2508:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2514:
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
    1654..1791: Routine1;
    1792..1806: Routine2;
    1807..1901: Routine14;
    1902..2027: Routine15;
    2055..2108: Routine6;
    2111..2318: Routine16;
    2319..2514: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
