unit ExAot410_cdsSeq;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/cdsSeq.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init410(var Image: TCodeModule);
procedure Run410(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init410(var Image: TCodeModule);
  const DataBytes: array[0..175] of Byte = (
    99,100,115,83,101,113,0,0,65,114,101,97,115,92,110,0,77,97,120,82,97,110,103,101,61,37,100,92,110,0,0,0,
    82,97,110,103,101,67,110,116,61,37,100,92,114,0,0,0,92,110,0,0,216,2,0,0,229,2,0,0,242,2,0,0,
    255,2,0,0,68,105,115,67,111,110,110,101,99,116,92,110,0,0,0,0,82,97,110,103,101,67,110,116,61,37,100,92,
    114,0,0,0,115,105,103,110,97,108,95,37,100,0,0,0,92,110,68,101,108,101,116,101,32,102,114,101,101,92,110,0,
    98,5,0,0,112,3,0,0,210,3,0,0,104,4,0,0,40,0,0,0,53,0,0,0,66,0,0,0,1,1,0,0,
    109,2,0,0,17,3,0,0,8,0,0,0,32,3,0,0);

  begin with Image do begin
    Name := 'cdsSeq'; Path := Name+'.pas';
    Pool := 32; Procs := 10; Code := Procs;
    Multi := 1; Extra := 800;
    Globals := 22; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 34;
    Imports[1].Target := 0;
    Imports[2].Target := 407;
    Imports[3].Target := 414;
    Imports[4].Target := 419;
    Imports[5].Target := 408;
    Imports[6].Target := 402;
    Imports[7].Target := 55;
    Imports[8].Target := 7;
    Imports[9].Target := 399;
  end end;

procedure Run410(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B40, B49, B51;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      40: goto B40;
      49: goto B49;
      51: goto B51;
    else D.Trap('invalid continuation') end;
  B40:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(51); goto B51 end else begin D.Step(49); goto B49 end;
  B49:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B51:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B53, B62, B64;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      53: goto B53;
      62: goto B62;
      64: goto B64;
    else D.Trap('invalid continuation') end;
  B53:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(64); goto B64 end else begin D.Step(62); goto B62 end;
  B62:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B64:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B66, B100, B110, B114, B141, B174, B176, B190, B196, B210, B216, B232, B238, B252, B256;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      66: goto B66;
      100: goto B100;
      110: goto B110;
      114: goto B114;
      141: goto B141;
      174: goto B174;
      176: goto B176;
      190: goto B190;
      196: goto B196;
      210: goto B210;
      216: goto B216;
      232: goto B232;
      238: goto B238;
      252: goto B252;
      256: goto B256;
    else D.Trap('invalid continuation') end;
  B66:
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
    D.ResultWord(v20);
    begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    v8 := LongInt(Int64(v6) - (v7));
    D.ResultWord(v4);
    D.ResultWord(v8);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) * (v1));
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) * (v3));
    v6 := D.Argument();
    v7 := LongInt(Int64(v6) - (v5));
    v8 := Ord(v7 >= 0);
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^+15)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Words[D.Check(D.Frame^-1)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v9) * (v13));
    v15 := D.Words[D.Check(D.Frame^+14)];
    v16 := D.Words[D.Check(D.Frame^+15)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := D.Words[D.Check(D.Frame^-2)];
    v19 := LongInt(Int64(v17) - (v18));
    v20 := LongInt(Int64(v15) * (v19));
    v21 := LongInt(Int64(v14) - (v20));
    v22 := Ord(v21 >= 0);
    v23 := Ord(v8 <> v22);
    if v23=0 then begin D.ResultWord(0); begin D.Step(174); goto B174 end end else begin D.Step(141); goto B141 end;
  B141:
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
    begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(256); goto B256 end end else begin D.Step(176); goto B176 end;
  B176:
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
    PC := 190;
    D.Invoke(D.Target(6),13);
    Exit;
  B190:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(256); goto B256 end end else begin D.Step(196); goto B196 end;
  B196:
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
    PC := 210;
    D.Invoke(D.Target(6),13);
    Exit;
  B210:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(256); goto B256 end end else begin D.Step(216); goto B216 end;
  B216:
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
    PC := 232;
    D.Invoke(D.Target(6),13);
    Exit;
  B232:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(256); goto B256 end end else begin D.Step(238); goto B238 end;
  B238:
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
    PC := 252;
    D.Invoke(D.Target(6),13);
    Exit;
  B252:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(256); goto B256 end;
  B256:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B257, B277, B282, B285, B294, B296, B302, B308, B310, B318, B323, B325, B331, B336, B339, B376, B388, B400, B412, B437, B439, B456, B469, B481, B495, B500, B507, B514, B521, B528, B535, B540, B543, B562, B566, B574, B580, B583, B592, B595, B601, B610, B620;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      257: goto B257;
      277: goto B277;
      282: goto B282;
      285: goto B285;
      294: goto B294;
      296: goto B296;
      302: goto B302;
      308: goto B308;
      310: goto B310;
      318: goto B318;
      323: goto B323;
      325: goto B325;
      331: goto B331;
      336: goto B336;
      339: goto B339;
      376: goto B376;
      388: goto B388;
      400: goto B400;
      412: goto B412;
      437: goto B437;
      439: goto B439;
      456: goto B456;
      469: goto B469;
      481: goto B481;
      495: goto B495;
      500: goto B500;
      507: goto B507;
      514: goto B514;
      521: goto B521;
      528: goto B528;
      535: goto B535;
      540: goto B540;
      543: goto B543;
      562: goto B562;
      566: goto B566;
      574: goto B574;
      580: goto B580;
      583: goto B583;
      592: goto B592;
      595: goto B595;
      601: goto B601;
      610: goto B610;
      620: goto B620;
    else D.Trap('invalid continuation') end;
  B257:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 277;
    D.Invoke(D.Target(2),5);
    Exit;
  B277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    if v2=0 then begin D.Step(285); goto B285 end else begin D.Step(282); goto B282 end;
  B282:
    D.Trap('TRAP 72');
    Exit;
  B285:
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 294;
    D.Invoke(D.Target(4),1);
    Exit;
  B294:
    D.Words[D.Global(3)] := 0;
    begin D.Step(296); goto B296 end;
  B296:
    v1 := D.ExternalWord(D.Target(4),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(310); goto B310 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Global(3);
    Inc(D.Words[D.Check(v1)],1);
    PC := 308;
    D.Invoke(D.Target(4),2);
    Exit;
  B308:
    begin D.Step(296); goto B296 end;
  B310:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 318;
    D.Invoke(D.Target(5),4);
    Exit;
  B318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 323;
    D.Invoke(D.Target(4),1);
    Exit;
  B323:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(325); goto B325 end;
  B325:
    v1 := D.ExternalWord(D.Target(4),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(439); goto B439 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(339); goto B339 end else begin D.Step(336); goto B336 end;
  B336:
    D.Trap('TRAP 72');
    Exit;
  B339:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.ExternalWord(D.Target(4),2);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.ExternalWord(D.Target(4),5);
    D.Words[D.Check(Int64(v9)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.ExternalWord(D.Target(4),6);
    D.Words[D.Check(Int64(v11)+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v13);
    D.SaveValues();
    v14 := D.Words[D.Check(D.Frame^+12)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 376;
    D.Enter(4,D.Frame^);
    Exit;
  B376:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+0)] := v5;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 388;
    D.Enter(5,D.Frame^);
    Exit;
  B388:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+2)] := v5;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 400;
    D.Enter(4,D.Frame^);
    Exit;
  B400:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) - (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+1)] := v5;
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 412;
    D.Enter(5,D.Frame^);
    Exit;
  B412:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+3)] := v5;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.ExternalWord(D.Target(4),8);
    D.Words[D.Check(Int64(v7)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Global(5);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Global(4);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v13)],1);
    PC := 437;
    D.Invoke(D.Target(4),2);
    Exit;
  B437:
    begin D.Step(325); goto B325 end;
  B439:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Pool()+4;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Global(3)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 456;
    D.Invoke(D.Target(2),5);
    Exit;
  B456:
    D.Release(1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(610); goto B610 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Pool()+8;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 481;
    D.Invoke(D.Target(2),5);
    Exit;
  B481:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Check(Int64(v1)+Int64(v3)*11);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Check(Int64(v5)+Int64(v6)*11);
    D.Words[D.Check(D.Frame^+13)] := v7;
    begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(601); goto B601 end else begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(595); goto B595 end else begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(595); goto B595 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(540); goto B540 end end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(540); goto B540 end end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(540); goto B540 end end else begin D.Step(535); goto B535 end;
  B535:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(595); goto B595 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v5;
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+13)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v14);
    PC := 562;
    D.Enter(6,D.Frame^);
    Exit;
  B562:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(595); goto B595 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(583); goto B583 end else begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(583); goto B583 end;
  B583:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(574); goto B574 end else begin D.Step(592); goto B592 end;
  B592:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(595); goto B595 end;
  B595:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(495); goto B495 end;
  B601:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(469); goto B469 end else begin D.Step(610); goto B610 end;
  B610:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 620;
    D.Invoke(D.Target(2),5);
    Exit;
  B620:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B621, B637, B644, B648, B651, B654, B669, B674, B677, B680, B700, B706, B711, B714, B717, B725, B728, B741, B754, B767, B780, B784;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      621: goto B621;
      637: goto B637;
      644: goto B644;
      648: goto B648;
      651: goto B651;
      654: goto B654;
      669: goto B669;
      674: goto B674;
      677: goto B677;
      680: goto B680;
      700: goto B700;
      706: goto B706;
      711: goto B711;
      714: goto B714;
      717: goto B717;
      725: goto B725;
      728: goto B728;
      741: goto B741;
      754: goto B754;
      767: goto B767;
      780: goto B780;
      784: goto B784;
    else D.Trap('invalid continuation') end;
  B621:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+13;
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.ResultWord(0); begin D.Step(648); goto B648 end end else begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.ResultWord(0); begin D.Step(648); goto B648 end end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(654); goto B654 end else begin D.Step(651); goto B651 end;
  B651:
    D.Trap('TRAP 72');
    Exit;
  B654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v6 <> 2147483520);
    if v7=0 then begin D.ResultWord(0); begin D.Step(674); goto B674 end end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(680); goto B680 end else begin D.Step(677); goto B677 end;
  B677:
    D.Trap('TRAP 72');
    Exit;
  B680:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (3));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 700;
    D.Invoke(D.Target(1),7);
    Exit;
  B700:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(711); goto B711 end end else begin D.Step(706); goto B706 end;
  B706:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(711); goto B711 end;
  B711:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(717); goto B717 end else begin D.Step(714); goto B714 end;
  B714:
    D.Trap('TRAP 72');
    Exit;
  B717:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (3);
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(780); goto B780 end else begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B754:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B767:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B780:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B784:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B785, B795, B806, B825, B835, B842, B863, B866, B869, B870, B879;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      785: goto B785;
      795: goto B795;
      806: goto B806;
      825: goto B825;
      835: goto B835;
      842: goto B842;
      863: goto B863;
      866: goto B866;
      869: goto B869;
      870: goto B870;
      879: goto B879;
    else D.Trap('invalid continuation') end;
  B785:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 795;
    D.Enter(8,D.Frame^);
    Exit;
  B795:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(879); goto B879 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 825;
    D.Invoke(D.Target(6),13);
    Exit;
  B825:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Argument();
    v7 := Ord(v6 < v5);
    if v7=0 then begin D.Step(870); goto B870 end else begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 <= 399);
    if v2=0 then begin D.Step(869); goto B869 end else begin D.Step(842); goto B842 end;
  B842:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Global(9)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    v14 := D.Words[D.Global(10)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(866); goto B866 end else begin D.Step(863); goto B863 end;
  B863:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(10)] := v2;
    begin D.Step(866); goto B866 end;
  B866:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(869); goto B869 end;
  B869:
    D.ReturnFrame();
    Exit;
  B870:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(806); goto B806 end else begin D.Step(879); goto B879 end;
  B879:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B880, B888, B891, B906, B918, B922, B923, B927, B934, B944, B948, B951, B961, B964, B966, B977;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      880: goto B880;
      888: goto B888;
      891: goto B891;
      906: goto B906;
      918: goto B918;
      922: goto B922;
      923: goto B923;
      927: goto B927;
      934: goto B934;
      944: goto B944;
      948: goto B948;
      951: goto B951;
      961: goto B961;
      964: goto B964;
      966: goto B966;
      977: goto B977;
    else D.Trap('invalid continuation') end;
  B880:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(918); goto B918 end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 891;
    D.Enter(7,D.Frame^);
    Exit;
  B891:
    D.Words[D.Global(9)] := 0;
    v1 := -(1);
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 906;
    D.Invoke(D.Target(1),5);
    Exit;
  B906:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Global(2);
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) * (11));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 918;
    D.Invoke(D.Target(5),5);
    Exit;
  B918:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(923); goto B923 end else begin D.Step(922); goto B922 end;
  B922:
    D.ReturnFrame();
    Exit;
  B923:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(948); goto B948 end else begin D.Step(934); goto B934 end;
  B934:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(951); goto B951 end else begin D.Step(944); goto B944 end;
  B944:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(951); goto B951 end;
  B948:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(951); goto B951 end;
  B951:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(964); goto B964 end end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(7)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Argument();
    if v1=0 then begin D.Step(927); goto B927 end else begin D.Step(966); goto B966 end;
  B966:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(7)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 977;
    D.Enter(8,D.Frame^);
    Exit;
  B977:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B978, B988, B991, B1006, B1018, B1022, B1023, B1030, B1044, B1054, B1072, B1079, B1091, B1101, B1108, B1118, B1127;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      978: goto B978;
      988: goto B988;
      991: goto B991;
      1006: goto B1006;
      1018: goto B1018;
      1022: goto B1022;
      1023: goto B1023;
      1030: goto B1030;
      1044: goto B1044;
      1054: goto B1054;
      1072: goto B1072;
      1079: goto B1079;
      1091: goto B1091;
      1101: goto B1101;
      1108: goto B1108;
      1118: goto B1118;
      1127: goto B1127;
    else D.Trap('invalid continuation') end;
  B978:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(1018); goto B1018 end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 991;
    D.Enter(7,D.Frame^);
    Exit;
  B991:
    D.Words[D.Global(9)] := 0;
    v1 := -(1);
    D.Words[D.Global(10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1006;
    D.Invoke(D.Target(1),5);
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Global(7)] := v2;
    v3 := D.Global(2);
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) * (11));
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1018;
    D.Invoke(D.Target(5),5);
    Exit;
  B1018:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1023); goto B1023 end else begin D.Step(1022); goto B1022 end;
  B1022:
    D.ReturnFrame();
    Exit;
  B1023:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1030;
    D.Enter(8,D.Frame^);
    Exit;
  B1030:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := Ord(v4 >= 1);
    if v5=0 then begin D.Step(1127); goto B1127 end else begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1054); goto B1054 end;
  B1054:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(8)];
    v7 := D.Words[D.Check(D.Frame^+13)];
    v8 := LongInt(Int64(v7) + (v7));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Check(D.Frame^+9);
    v12 := D.Check(D.Frame^+10);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1072;
    D.Enter(8,D.Frame^);
    Exit;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1079;
    D.IndirectCall();
    Exit;
  B1079:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1118); goto B1118 end else begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(1108); goto B1108 end else begin D.Step(1101); goto B1101 end;
  B1101:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v2) + (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    begin D.Step(1108); goto B1108 end;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1118); goto B1118 end;
  B1118:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1044); goto B1044 end else begin D.Step(1127); goto B1127 end;
  B1127:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1128, B1140, B1150, B1163, B1175, B1188, B1199, B1205, B1209, B1217, B1241, B1260, B1298, B1307, B1316, B1326, B1331, B1337, B1340, B1343, B1345, B1352, B1358, B1364, B1369, B1377;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1128: goto B1128;
      1140: goto B1140;
      1150: goto B1150;
      1163: goto B1163;
      1175: goto B1175;
      1188: goto B1188;
      1199: goto B1199;
      1205: goto B1205;
      1209: goto B1209;
      1217: goto B1217;
      1241: goto B1241;
      1260: goto B1260;
      1298: goto B1298;
      1307: goto B1307;
      1316: goto B1316;
      1326: goto B1326;
      1331: goto B1331;
      1337: goto B1337;
      1340: goto B1340;
      1343: goto B1343;
      1345: goto B1345;
      1352: goto B1352;
      1358: goto B1358;
      1364: goto B1364;
      1369: goto B1369;
      1377: goto B1377;
    else D.Trap('invalid continuation') end;
  B1128:
    D.Reserve(12);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 1140;
    D.Enter(7,D.Frame^);
    Exit;
  B1140:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1150;
    D.Invoke(D.Target(2),5);
    Exit;
  B1150:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 >= 1);
    if v2=0 then begin D.Step(1316); goto B1316 end else begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Pool()+21;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1175;
    D.Invoke(D.Target(2),5);
    Exit;
  B1175:
    D.Release(1);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1188); goto B1188 end;
  B1188:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1199); goto B1199 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1260); goto B1260 end else begin D.Step(1205); goto B1205 end;
  B1205:
    D.ResultWord(0);
    PC := 1209;
    D.Invoke(D.Target(1),10);
    Exit;
  B1209:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1217;
    D.Invoke(D.Target(1),3);
    Exit;
  B1217:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 15;
    v4 := D.Pool()+25;
    D.ResultWord(v4);
    D.ResultWord(9);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1241;
    D.Invoke(D.Target(10),4);
    Exit;
  B1241:
    D.Release(3);
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v2) + (11));
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v3,v4,4);
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v7);
    D.ResultWord(0);
    PC := 1260;
    D.Invoke(D.Target(4),1);
    Exit;
  B1260:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.ExternalAddress(D.Target(4),2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Words[D.ExternalAddress(D.Target(4),3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.ExternalAddress(D.Target(4),4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    D.Words[D.ExternalAddress(D.Target(4),5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+14)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    D.Words[D.ExternalAddress(D.Target(4),6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    D.Words[D.ExternalAddress(D.Target(4),8)] := v12;
    D.Words[D.ExternalAddress(D.Target(4),9)] := 1;
    D.ResultWord(0);
    PC := 1298;
    D.Invoke(D.Target(4),3);
    Exit;
  B1298:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1188); goto B1188 end else begin D.Step(1307); goto B1307 end;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Pool()+28;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1326;
    D.Invoke(D.Target(2),5);
    Exit;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1331;
    D.Invoke(D.Target(4),1);
    Exit;
  B1331:
    v1 := D.ExternalWord(D.Target(4),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1337); goto B1337 end;
  B1337:
    PC := 1340;
    D.Invoke(D.Target(4),4);
    Exit;
  B1340:
    PC := 1343;
    D.Invoke(D.Target(4),2);
    Exit;
  B1343:
    begin D.Step(1331); goto B1331 end;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1352;
    D.Invoke(D.Target(1),4);
    Exit;
  B1352:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v2);
    PC := 1358;
    D.Invoke(D.Target(1),11);
    Exit;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1364;
    D.Invoke(D.Target(1),2);
    Exit;
  B1364:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 1369;
    D.Invoke(D.Target(1),11);
    Exit;
  B1369:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1377;
    D.Invoke(D.Target(5),5);
    Exit;
  B1377:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1378;
  begin
    case PC of
      1378: goto B1378;
    else D.Trap('invalid continuation') end;
  B1378:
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
    40..51: Routine4;
    53..64: Routine5;
    66..256: Routine6;
    257..620: Routine7;
    621..784: Routine8;
    785..879: Routine9;
    880..977: Routine1;
    978..1127: Routine2;
    1128..1377: Routine3;
    1378..1378: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
