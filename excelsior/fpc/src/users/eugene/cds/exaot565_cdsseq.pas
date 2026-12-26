unit ExAot565_cdsSeq;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/cdsSeq.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init565(var Image: TCodeModule);
procedure Run565(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init565(var Image: TCodeModule);
  const DataBytes: array[0..47] of Byte = (
    99,100,115,83,101,113,0,0,140,3,0,0,147,2,0,0,247,2,0,0,32,0,0,0,45,0,0,0,58,0,0,0,
    249,0,0,0,51,2,0,0,8,0,0,0,32,3,0,0);

  begin with Image do begin
    Name := 'cdsSeq'; Path := Name+'.pas';
    Pool := 2; Procs := 8; Code := Procs;
    Multi := 1; Extra := 800;
    Globals := 18; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 569;
    Imports[1].Target := 567;
    Imports[2].Target := 854;
    Imports[3].Target := 559;
    Imports[4].Target := 55;
    Imports[5].Target := 556;
  end end;

procedure Run565(var PC: Integer; const D: TDirectContext);
  procedure Routine3;
  label B32, B41, B43;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      32: goto B32;
      41: goto B41;
      43: goto B43;
    else D.Trap('invalid continuation') end;
  B32:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(43); goto B43 end else begin D.Step(41); goto B41 end;
  B41:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B43:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B45, B54, B56;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      45: goto B45;
      54: goto B54;
      56: goto B56;
    else D.Trap('invalid continuation') end;
  B45:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(56); goto B56 end else begin D.Step(54); goto B54 end;
  B54:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B56:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B58, B133, B166, B168, B182, B188, B202, B208, B224, B230, B244, B248;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51: LongInt;
  begin
    case PC of
      58: goto B58;
      133: goto B133;
      166: goto B166;
      168: goto B168;
      182: goto B182;
      188: goto B188;
      202: goto B202;
      208: goto B208;
      224: goto B224;
      230: goto B230;
      244: goto B244;
      248: goto B248;
    else D.Trap('invalid continuation') end;
  B58:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := LongInt(Int64(v5) * (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Words[D.Check(D.Frame^+15)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(D.Frame^+15)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    v16 := LongInt(Int64(v13) - (v15));
    D.Words[D.Check(D.Frame^+12)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := LongInt(Int64(v17) - (v18));
    D.Words[D.Check(D.Frame^+13)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^-1)];
    v22 := LongInt(Int64(v20) - (v21));
    D.Words[D.Check(D.Frame^+14)] := v22;
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := D.Words[D.Check(D.Frame^+15)];
    v25 := D.Words[D.Check(Int64(v24)+7)];
    v26 := D.Words[D.Check(D.Frame^-1)];
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v23) * (v27));
    v29 := D.Words[D.Check(D.Frame^+14)];
    v30 := D.Words[D.Check(D.Frame^+15)];
    v31 := D.Words[D.Check(Int64(v30)+5)];
    v32 := D.Words[D.Check(D.Frame^-2)];
    v33 := LongInt(Int64(v31) - (v32));
    v34 := LongInt(Int64(v29) * (v33));
    v35 := LongInt(Int64(v28) - (v34));
    v36 := Ord(v35 >= 0);
    v37 := D.Words[D.Check(D.Frame^+13)];
    v38 := D.Words[D.Check(D.Frame^+15)];
    v39 := D.Words[D.Check(Int64(v38)+8)];
    v40 := D.Words[D.Check(D.Frame^-1)];
    v41 := LongInt(Int64(v39) - (v40));
    v42 := LongInt(Int64(v37) * (v41));
    v43 := D.Words[D.Check(D.Frame^+14)];
    v44 := D.Words[D.Check(D.Frame^+15)];
    v45 := D.Words[D.Check(Int64(v44)+6)];
    v46 := D.Words[D.Check(D.Frame^-2)];
    v47 := LongInt(Int64(v45) - (v46));
    v48 := LongInt(Int64(v43) * (v47));
    v49 := LongInt(Int64(v42) - (v48));
    v50 := Ord(v49 >= 0);
    v51 := Ord(v36 <> v50);
    if v51=0 then begin D.ResultWord(0); begin D.Step(166); goto B166 end end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v1) * (v5));
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^-2)];
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v8) - (v10));
    v12 := LongInt(Int64(v7) * (v11));
    v13 := LongInt(Int64(v6) - (v12));
    v14 := Ord(v13 >= 0);
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+15)];
    v18 := D.Words[D.Check(Int64(v17)+7)];
    v19 := LongInt(Int64(v16) - (v18));
    v20 := LongInt(Int64(v15) * (v19));
    v21 := D.Words[D.Check(D.Frame^+12)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+15)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    v25 := LongInt(Int64(v22) - (v24));
    v26 := LongInt(Int64(v21) * (v25));
    v27 := LongInt(Int64(v20) - (v26));
    v28 := Ord(v27 >= 0);
    v29 := Ord(v14 <> v28);
    D.ResultWord(v29);
    begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(248); goto B248 end end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 182;
    D.Invoke(D.Target(6),13);
    Exit;
  B182:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(248); goto B248 end end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^-2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 202;
    D.Invoke(D.Target(6),13);
    Exit;
  B202:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(248); goto B248 end end else begin D.Step(208); goto B208 end;
  B208:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 224;
    D.Invoke(D.Target(6),13);
    Exit;
  B224:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(248); goto B248 end end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 244;
    D.Invoke(D.Target(6),13);
    Exit;
  B244:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(248); goto B248 end;
  B248:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B249, B262, B264, B267, B275, B277, B283, B289, B291, B299, B303, B305, B311, B316, B319, B356, B368, B380, B392, B417, B419, B435, B447, B452, B459, B466, B473, B480, B487, B492, B495, B514, B518, B526, B532, B535, B544, B547, B553, B562;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      249: goto B249;
      262: goto B262;
      264: goto B264;
      267: goto B267;
      275: goto B275;
      277: goto B277;
      283: goto B283;
      289: goto B289;
      291: goto B291;
      299: goto B299;
      303: goto B303;
      305: goto B305;
      311: goto B311;
      316: goto B316;
      319: goto B319;
      356: goto B356;
      368: goto B368;
      380: goto B380;
      392: goto B392;
      417: goto B417;
      419: goto B419;
      435: goto B435;
      447: goto B447;
      452: goto B452;
      459: goto B459;
      466: goto B466;
      473: goto B473;
      480: goto B480;
      487: goto B487;
      492: goto B492;
      495: goto B495;
      514: goto B514;
      518: goto B518;
      526: goto B526;
      532: goto B532;
      535: goto B535;
      544: goto B544;
      547: goto B547;
      553: goto B553;
      562: goto B562;
    else D.Trap('invalid continuation') end;
  B249:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 262;
    D.Invoke(D.Target(1),1);
    Exit;
  B262:
    v1 := D.Argument();
    if v1=0 then begin D.Step(267); goto B267 end else begin D.Step(264); goto B264 end;
  B264:
    D.Trap('TRAP 72');
    Exit;
  B267:
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 275;
    D.Invoke(D.Target(3),2);
    Exit;
  B275:
    D.Words[D.Global(3)] := 0;
    begin D.Step(277); goto B277 end;
  B277:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(291); goto B291 end else begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    PC := 289;
    D.Invoke(D.Target(3),3);
    Exit;
  B289:
    begin D.Step(277); goto B277 end;
  B291:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 299;
    D.Invoke(D.Target(4),1);
    Exit;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 303;
    D.Invoke(D.Target(3),2);
    Exit;
  B303:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(305); goto B305 end;
  B305:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(419); goto B419 end else begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(319); goto B319 end else begin D.Step(316); goto B316 end;
  B316:
    D.Trap('TRAP 72');
    Exit;
  B319:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(Int64(v9)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(Int64(v11)+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v13);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+11)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 356;
    D.Enter(3,D.Frame^);
    Exit;
  B356:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 368;
    D.Enter(4,D.Frame^);
    Exit;
  B368:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+2)] := v5;
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 380;
    D.Enter(3,D.Frame^);
    Exit;
  B380:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+1)] := v5;
    v7 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+11)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 392;
    D.Enter(4,D.Frame^);
    Exit;
  B392:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+3)] := v5;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(Int64(v7)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Global(5);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Global(4);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v13)],1);
    PC := 417;
    D.Invoke(D.Target(3),3);
    Exit;
  B417:
    begin D.Step(305); goto B305 end;
  B419:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(562); goto B562 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Check(Int64(v4)+Int64(v6)*11);
    D.Words[D.Check(D.Frame^+8)] := v7;
    begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(553); goto B553 end else begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(547); goto B547 end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(547); goto B547 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(492); goto B492 end end else begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(492); goto B492 end end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(492); goto B492 end end else begin D.Step(487); goto B487 end;
  B487:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(547); goto B547 end else begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 514;
    D.Enter(5,D.Frame^);
    Exit;
  B514:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(547); goto B547 end else begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(535); goto B535 end else begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(526); goto B526 end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(447); goto B447 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(435); goto B435 end else begin D.Step(562); goto B562 end;
  B562:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B563, B574, B585, B604, B614, B621, B642, B645, B648, B649, B658;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      563: goto B563;
      574: goto B574;
      585: goto B585;
      604: goto B604;
      614: goto B614;
      621: goto B621;
      642: goto B642;
      645: goto B645;
      648: goto B648;
      649: goto B649;
      658: goto B658;
    else D.Trap('invalid continuation') end;
  B563:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 574;
    D.Invoke(D.Target(3),1);
    Exit;
  B574:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(658); goto B658 end else begin D.Step(585); goto B585 end;
  B585:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 604;
    D.Invoke(D.Target(6),13);
    Exit;
  B604:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Argument();
    v7 := Ord(v6 < v5);
    if v7=0 then begin D.Step(649); goto B649 end else begin D.Step(614); goto B614 end;
  B614:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 <= 399);
    if v2=0 then begin D.Step(648); goto B648 end else begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := D.Words[D.Global(10)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(645); goto B645 end else begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(10)] := v2;
    begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(648); goto B648 end;
  B648:
    D.ReturnFrame();
    Exit;
  B649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(585); goto B585 end else begin D.Step(658); goto B658 end;
  B658:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B659, B669, B671, B685, B697, B701, B702, B706, B713, B723, B727, B730, B740, B743, B745, B758;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      659: goto B659;
      669: goto B669;
      671: goto B671;
      685: goto B685;
      697: goto B697;
      701: goto B701;
      702: goto B702;
      706: goto B706;
      713: goto B713;
      723: goto B723;
      727: goto B727;
      730: goto B730;
      740: goto B740;
      743: goto B743;
      745: goto B745;
      758: goto B758;
    else D.Trap('invalid continuation') end;
  B659:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(697); goto B697 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 671;
    D.Enter(6,D.Frame^);
    Exit;
  B671:
    D.Words[D.Global(9)] := 0;
    v1 := -(1);
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 685;
    D.Invoke(D.Target(1),9);
    Exit;
  B685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Global(2);
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) * (11));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 697;
    D.Invoke(D.Target(4),3);
    Exit;
  B697:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(702); goto B702 end else begin D.Step(701); goto B701 end;
  B701:
    D.ReturnFrame();
    Exit;
  B702:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(706); goto B706 end;
  B706:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(727); goto B727 end else begin D.Step(713); goto B713 end;
  B713:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(730); goto B730 end else begin D.Step(723); goto B723 end;
  B723:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(730); goto B730 end;
  B727:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(730); goto B730 end;
  B730:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(743); goto B743 end end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(743); goto B743 end;
  B743:
    v1 := D.Argument();
    if v1=0 then begin D.Step(706); goto B706 end else begin D.Step(745); goto B745 end;
  B745:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 758;
    D.Invoke(D.Target(3),1);
    Exit;
  B758:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B759, B768, B770, B784, B796, B800, B801, B810, B824, B834, B854, B861, B872, B882, B889, B898, B907;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      759: goto B759;
      768: goto B768;
      770: goto B770;
      784: goto B784;
      796: goto B796;
      800: goto B800;
      801: goto B801;
      810: goto B810;
      824: goto B824;
      834: goto B834;
      854: goto B854;
      861: goto B861;
      872: goto B872;
      882: goto B882;
      889: goto B889;
      898: goto B898;
      907: goto B907;
    else D.Trap('invalid continuation') end;
  B759:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(796); goto B796 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 770;
    D.Enter(6,D.Frame^);
    Exit;
  B770:
    D.Words[D.Global(9)] := 0;
    v1 := -(1);
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,7);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 784;
    D.Invoke(D.Target(1),9);
    Exit;
  B784:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Global(2);
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) * (11));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 796;
    D.Invoke(D.Target(4),3);
    Exit;
  B796:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(801); goto B801 end else begin D.Step(800); goto B800 end;
  B800:
    D.ReturnFrame();
    Exit;
  B801:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 810;
    D.Invoke(D.Target(3),1);
    Exit;
  B810:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 1;
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(907); goto B907 end else begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(898); goto B898 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Check(D.Frame^+8);
    v12 := D.Check(D.Frame^+9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 854;
    D.Invoke(D.Target(3),1);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 861;
    D.IndirectCall();
    Exit;
  B861:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(898); goto B898 end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(889); goto B889 end else begin D.Step(882); goto B882 end;
  B882:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(872); goto B872 end else begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(824); goto B824 end else begin D.Step(907); goto B907 end;
  B907:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B908;
  begin
    case PC of
      908: goto B908;
    else D.Trap('invalid continuation') end;
  B908:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(4)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    32..43: Routine3;
    45..56: Routine4;
    58..248: Routine5;
    249..562: Routine6;
    563..658: Routine7;
    659..758: Routine1;
    759..907: Routine2;
    908..908: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
