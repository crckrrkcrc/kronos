unit ExAot569_pedTopology;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/pedTopology.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init569(var Image: TCodeModule);
procedure Run569(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init569(var Image: TCodeModule);
  const DataBytes: array[0..115] of Byte = (
    112,101,100,84,111,112,111,108,111,103,121,0,155,10,0,0,104,0,0,0,111,0,0,0,154,0,0,0,240,0,0,0,
    118,0,0,0,16,4,0,0,104,5,0,0,216,6,0,0,186,7,0,0,52,8,0,0,62,3,0,0,67,9,0,0,
    57,1,0,0,109,3,0,0,171,1,0,0,155,2,0,0,209,3,0,0,229,3,0,0,252,3,0,0,173,6,0,0,
    196,6,0,0,250,7,0,0,114,8,0,0,127,8,0,0,140,8,0,0);

  begin with Image do begin
    Name := 'pedTopology'; Path := Name+'.pas';
    Pool := 3; Procs := 26; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 40; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 854;
    Imports[1].Target := 567;
    Imports[2].Target := 729;
    Imports[3].Target := 559;
    Imports[4].Target := 55;
    Imports[5].Target := 556;
  end end;

procedure Run569(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B104, B107, B110;
  begin
    case PC of
      104: goto B104;
      107: goto B107;
      110: goto B110;
    else D.Trap('invalid continuation') end;
  B104:
    PC := 107;
    D.Invoke(D.Target(4),6);
    Exit;
  B107:
    PC := 110;
    D.Invoke(D.Target(3),4);
    Exit;
  B110:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B111, B114, B117;
  begin
    case PC of
      111: goto B111;
      114: goto B114;
      117: goto B117;
    else D.Trap('invalid continuation') end;
  B111:
    PC := 114;
    D.Invoke(D.Target(4),7);
    Exit;
  B114:
    PC := 117;
    D.Invoke(D.Target(3),5);
    Exit;
  B117:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B118, B142, B153;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      118: goto B118;
      142: goto B142;
      153: goto B153;
    else D.Trap('invalid continuation') end;
  B118:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(2)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Global(3)];
    v14 := LongInt(Int64(v12) - (v13));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := LongInt(Int64(v14) * (v15));
    v17 := Ord(v11 = v16);
    if v17=0 then begin D.ResultWord(0); begin D.Step(153); goto B153 end end else begin D.Step(142); goto B142 end;
  B142:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Global(3)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := Ord(v5 = v10);
    D.ResultWord(v11);
    begin D.Step(153); goto B153 end;
  B153:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B154, B170, B174, B180, B185, B187, B189, B223, B228, B230, B235, B238;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      154: goto B154;
      170: goto B170;
      174: goto B174;
      180: goto B180;
      185: goto B185;
      187: goto B187;
      189: goto B189;
      223: goto B223;
      228: goto B228;
      230: goto B230;
      235: goto B235;
      238: goto B238;
    else D.Trap('invalid continuation') end;
  B154:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(189); goto B189 end else begin D.Step(170); goto B170 end;
  B170:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(189); goto B189 end else begin D.Step(174); goto B174 end;
  B174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(187); goto B187 end else begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(187); goto B187 end else begin D.Step(185); goto B185 end;
  B185:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B187:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 >= 0);
    if v26=0 then begin D.Step(230); goto B230 end else begin D.Step(223); goto B223 end;
  B223:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(230); goto B230 end else begin D.Step(228); goto B228 end;
  B228:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B230:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(238); goto B238 end else begin D.Step(235); goto B235 end;
  B235:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B238:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B240, B256, B260, B262, B296, B301, B303, B308, B311;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      240: goto B240;
      256: goto B256;
      260: goto B260;
      262: goto B262;
      296: goto B296;
      301: goto B301;
      303: goto B303;
      308: goto B308;
      311: goto B311;
    else D.Trap('invalid continuation') end;
  B240:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(262); goto B262 end else begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(262); goto B262 end else begin D.Step(260); goto B260 end;
  B260:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B262:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) * (v5));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+13)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := LongInt(Int64(v7) - (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) - (v14));
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := LongInt(Int64(v16) * (v17));
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v19) * (v20));
    v22 := LongInt(Int64(v18) + (v21));
    v23 := D.Words[D.Check(D.Frame^+13)];
    v24 := LongInt(Int64(v22) - (v23));
    D.Words[D.Check(D.Frame^+12)] := v24;
    v25 := D.Words[D.Check(D.Frame^+11)];
    v26 := Ord(v25 > 0);
    if v26=0 then begin D.Step(303); goto B303 end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(303); goto B303 end else begin D.Step(301); goto B301 end;
  B301:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B303:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(311); goto B311 end else begin D.Step(308); goto B308 end;
  B308:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B311:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B313, B331, B344, B353, B361, B374, B379, B391;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      313: goto B313;
      331: goto B331;
      344: goto B344;
      353: goto B353;
      361: goto B361;
      374: goto B374;
      379: goto B379;
      391: goto B391;
    else D.Trap('invalid continuation') end;
  B313:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := v6 or (v7);
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(344); goto B344 end else begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B344:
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
    PC := 353;
    D.Enter(3,D.Frame^);
    Exit;
  B353:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(374); goto B374 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(391); goto B391 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) * (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  B391:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := -(v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v12) * (v13));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := D.Words[D.Check(D.Frame^+12)];
    v17 := LongInt(Int64(v15) + (v16));
    v18 := RealBits(v17);
    v19 := RealBits(RealValue(v18) * RealValue(v18));
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := LongInt(Int64(v20) * (v20));
    v22 := D.Words[D.Check(D.Frame^+11)];
    v23 := LongInt(Int64(v22) * (v22));
    v24 := LongInt(Int64(v21) + (v23));
    v25 := RealBits(v24);
    if RealValue(v25)=0 then D.Trap('real division by zero');
    v26 := RealBits(RealValue(v19) / RealValue(v25));
    v27 := Trunc(RealValue(v26));
    D.ResultWord(v27);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B427, B436, B443, B451, B455, B457, B459, B524, B562, B564, B579, B585, B600, B606, B623, B629, B647, B651, B653, B665;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36: LongInt;
  begin
    case PC of
      427: goto B427;
      436: goto B436;
      443: goto B443;
      451: goto B451;
      455: goto B455;
      457: goto B457;
      459: goto B459;
      524: goto B524;
      562: goto B562;
      564: goto B564;
      579: goto B579;
      585: goto B585;
      600: goto B600;
      606: goto B606;
      623: goto B623;
      629: goto B629;
      647: goto B647;
      651: goto B651;
      653: goto B653;
      665: goto B665;
    else D.Trap('invalid continuation') end;
  B427:
    D.Reserve(3);
    v1 := D.ExternalWord(D.Target(3),13);
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(665); goto B665 end else begin D.Step(436); goto B436 end;
  B436:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := D.Words[D.Global(11)];
    v3 := v1 and (v2);
    if v3=0 then begin D.Step(665); goto B665 end else begin D.Step(443); goto B443 end;
  B443:
    v1 := D.ExternalWord(D.Target(3),13);
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(455); goto B455 end end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    D.ResultWord(v3);
    begin D.Step(455); goto B455 end;
  B455:
    v1 := D.Argument();
    if v1=0 then begin D.Step(459); goto B459 end else begin D.Step(457); goto B457 end;
  B457:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B459:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := LongInt(Int64(8) + (v1));
    v3 := D.Words[D.Global(12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) * (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.ExternalWord(D.Target(3),3);
    v7 := D.ExternalWord(D.Target(3),2);
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.ExternalWord(D.Target(3),5);
    v10 := D.ExternalWord(D.Target(3),4);
    v11 := LongInt(Int64(v9) - (v10));
    D.Words[D.Check(D.Frame^+6)] := v11;
    v12 := D.Words[D.Global(13)];
    v13 := D.ExternalWord(D.Target(3),4);
    v14 := D.Words[D.Global(17)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := LongInt(Int64(v12) * (v15));
    v17 := D.Words[D.Global(14)];
    v18 := D.ExternalWord(D.Target(3),2);
    v19 := D.Words[D.Global(15)];
    v20 := LongInt(Int64(v18) - (v19));
    v21 := LongInt(Int64(v17) * (v20));
    v22 := LongInt(Int64(v16) - (v21));
    v23 := Ord(v22 >= 0);
    v24 := D.Words[D.Global(13)];
    v25 := D.ExternalWord(D.Target(3),5);
    v26 := D.Words[D.Global(17)];
    v27 := LongInt(Int64(v25) - (v26));
    v28 := LongInt(Int64(v24) * (v27));
    v29 := D.Words[D.Global(14)];
    v30 := D.ExternalWord(D.Target(3),3);
    v31 := D.Words[D.Global(15)];
    v32 := LongInt(Int64(v30) - (v31));
    v33 := LongInt(Int64(v29) * (v32));
    v34 := LongInt(Int64(v28) - (v33));
    v35 := Ord(v34 >= 0);
    v36 := Ord(v23 <> v35);
    if v36=0 then begin D.ResultWord(0); begin D.Step(562); goto B562 end end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(17)];
    v3 := D.ExternalWord(D.Target(3),4);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v1) * (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(15)];
    v8 := D.ExternalWord(D.Target(3),2);
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v6) * (v9));
    v11 := LongInt(Int64(v5) - (v10));
    v12 := Ord(v11 >= 0);
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Global(18)];
    v15 := D.ExternalWord(D.Target(3),4);
    v16 := LongInt(Int64(v14) - (v15));
    v17 := LongInt(Int64(v13) * (v16));
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Global(16)];
    v20 := D.ExternalWord(D.Target(3),2);
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v18) * (v21));
    v23 := LongInt(Int64(v17) - (v22));
    v24 := Ord(v23 >= 0);
    v25 := Ord(v12 <> v24);
    D.ResultWord(v25);
    begin D.Step(562); goto B562 end;
  B562:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(651); goto B651 end end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(18)];
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.ExternalWord(D.Target(3),4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 579;
    D.Enter(13,D.Frame^);
    Exit;
  B579:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(651); goto B651 end end else begin D.Step(585); goto B585 end;
  B585:
    v1 := D.Words[D.Global(15)];
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Global(16)];
    v4 := D.Words[D.Global(18)];
    v5 := D.ExternalWord(D.Target(3),3);
    v6 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 600;
    D.Enter(13,D.Frame^);
    Exit;
  B600:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(651); goto B651 end end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),5);
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Global(17)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 623;
    D.Enter(13,D.Frame^);
    Exit;
  B623:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(651); goto B651 end end else begin D.Step(629); goto B629 end;
  B629:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),5);
    v5 := D.Words[D.Global(16)];
    v6 := D.Words[D.Global(18)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 647;
    D.Enter(13,D.Frame^);
    Exit;
  B647:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Argument();
    if v1=0 then begin D.Step(665); goto B665 end else begin D.Step(653); goto B653 end;
  B653:
    D.Words[D.Global(9)] := 1;
    v1 := D.ExternalWord(D.Target(3),13);
    D.Words[D.Global(7)] := v1;
    v2 := D.ExternalWord(D.Target(3),12);
    D.Words[D.Global(8)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B665:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B667, B682, B684, B690, B692, B694, B695, B703, B704, B746, B750, B789, B796, B800, B808, B812, B817, B818, B823, B824;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      667: goto B667;
      682: goto B682;
      684: goto B684;
      690: goto B690;
      692: goto B692;
      694: goto B694;
      695: goto B695;
      703: goto B703;
      704: goto B704;
      746: goto B746;
      750: goto B750;
      789: goto B789;
      796: goto B796;
      800: goto B800;
      808: goto B808;
      812: goto B812;
      817: goto B817;
      818: goto B818;
      823: goto B823;
      824: goto B824;
    else D.Trap('invalid continuation') end;
  B667:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 682;
    D.Invoke(D.Target(1),1);
    Exit;
  B682:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(692); goto B692 end end else begin D.Step(684); goto B684 end;
  B684:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(692); goto B692 end end else begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Argument();
    if v1=0 then begin D.Step(695); goto B695 end else begin D.Step(694); goto B694 end;
  B694:
    D.ReturnFrame();
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(704); goto B704 end else begin D.Step(703); goto B703 end;
  B703:
    D.ReturnFrame();
    Exit;
  B704:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (32768));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) + (32768));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (32768));
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Global(5)];
    v8 := LongInt(Int64(v7) + (32768));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v9) + (3));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) + (3));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(Int64(v13) + (3));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := LongInt(Int64(v16) - (1));
    v18 := D.Check(Int64(v14)+Int64(v17)*3);
    D.Words[D.Check(D.Frame^+9)] := v18;
    begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(818); goto B818 end else begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(20)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 <= v5);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(RorDWord(Cardinal(v8),16 and 31));
    v10 := D.Words[D.Global(20)];
    v11 := v9 and (v10);
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := Ord(v11 <= v12);
    v14 := v6 and (v13);
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := D.Words[D.Global(20)];
    v18 := v16 and (v17);
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := Ord(v18 >= v19);
    v21 := v14 and (v20);
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(Int64(v22)+1)];
    v24 := LongInt(RorDWord(Cardinal(v23),16 and 31));
    v25 := D.Words[D.Global(20)];
    v26 := v24 and (v25);
    v27 := D.Words[D.Check(D.Frame^+13)];
    v28 := Ord(v26 >= v27);
    v29 := v21 and (v28);
    if v29=0 then begin D.Step(818); goto B818 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(3),13);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(800); goto B800 end else begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 800;
    D.Invoke(D.Target(3),2);
    Exit;
  B800:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := KronosDivide(v3,3,kdDiv);
    D.ResultWord(v4);
    PC := 808;
    D.Invoke(D.Target(3),6);
    Exit;
  B808:
    v1 := D.Words[D.Global(19)];
    D.Store(v1);
    PC := 812;
    D.IndirectCall();
    Exit;
  B812:
    v1 := D.Argument();
    D.Words[D.Global(21)] := v1;
    if v1=0 then begin D.Step(818); goto B818 end else begin D.Step(817); goto B817 end;
  B817:
    D.ReturnFrame();
    Exit;
  B818:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(824); goto B824 end else begin D.Step(823); goto B823 end;
  B823:
    D.ReturnFrame();
    Exit;
  B824:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(746); goto B746 end;
  end;
  procedure Routine11;
  label B830, B839, B845, B850, B856, B876;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      830: goto B830;
      839: goto B839;
      845: goto B845;
      850: goto B850;
      856: goto B856;
      876: goto B876;
    else D.Trap('invalid continuation') end;
  B830:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(845); goto B845 end else begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Global(2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(4)] := v3;
    begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(856); goto B856 end else begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(5)] := v3;
    begin D.Step(856); goto B856 end;
  B856:
    D.Words[D.Global(21)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(19)] := v1;
    D.Words[D.Global(20)] := 65535;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Token(0,16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 876;
    D.Invoke(D.Target(1),9);
    Exit;
  B876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B877, B925, B930, B937, B943, B964;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      877: goto B877;
      925: goto B925;
      930: goto B930;
      937: goto B937;
      943: goto B943;
      964: goto B964;
    else D.Trap('invalid continuation') end;
  B877:
    D.SaveValues();
    D.Words[D.Global(9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(10)] := v1;
    D.Words[D.Global(11)] := 0;
    v2 := D.Global(11);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v2);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(12)] := v5;
    v6 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v6)],8);
    v7 := D.Words[D.Global(2)];
    D.Words[D.Global(15)] := v7;
    v8 := D.Words[D.Global(4)];
    D.Words[D.Global(16)] := v8;
    v9 := D.Words[D.Global(3)];
    D.Words[D.Global(17)] := v9;
    v10 := D.Words[D.Global(5)];
    D.Words[D.Global(18)] := v10;
    v11 := D.Words[D.Global(16)];
    v12 := D.Words[D.Global(15)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Global(13)] := v13;
    v14 := D.Words[D.Global(18)];
    v15 := D.Words[D.Global(17)];
    v16 := LongInt(Int64(v14) - (v15));
    D.Words[D.Global(14)] := v16;
    v17 := D.Words[D.Global(15)];
    v18 := D.Words[D.Global(16)];
    v19 := Ord(v17 > v18);
    if v19=0 then begin D.Step(930); goto B930 end else begin D.Step(925); goto B925 end;
  B925:
    v1 := D.Words[D.Global(16)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Global(4)] := v2;
    begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Global(18)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(943); goto B943 end else begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Global(18)];
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Global(5)] := v2;
    begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Global(3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Global(4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Global(5);
    v8 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v7)],v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Token(0,15);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 964;
    D.Enter(11,D.Frame^);
    Exit;
  B964:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(16)];
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(17)];
    D.Words[D.Global(3)] := v3;
    v4 := D.Words[D.Global(18)];
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Global(9)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B977, B979, B996;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      977: goto B977;
      979: goto B979;
      996: goto B996;
    else D.Trap('invalid continuation') end;
  B977:
    D.SaveValues();
    PC := 979;
    D.Enter(2,D.Frame^);
    Exit;
  B979:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v4;
    PC := 996;
    D.Enter(1,D.Frame^);
    Exit;
  B996:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B997;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      997: goto B997;
    else D.Trap('invalid continuation') end;
  B997:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := D.ExternalWord(D.Target(3),12);
    v4 := SarLongInt(v3,5 and 31);
    if (v4<0) or (v4>499) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.ExternalWord(D.Target(3),12);
    v7 := v6 and (31);
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v5);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] or (1 shl v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1020;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1020: goto B1020;
    else D.Trap('invalid continuation') end;
  B1020:
    v1 := D.ExternalWord(D.Target(3),12);
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    v5 := D.ExternalWord(D.Target(3),12);
    v6 := SarLongInt(v5,5 and 31);
    if (v6<0) or (v6>499) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v7) shr (v2 and 31)));
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1040, B1053, B1058, B1060, B1066, B1083, B1096, B1102, B1111, B1117, B1124, B1126, B1129, B1142, B1144, B1160, B1179, B1186, B1190, B1197, B1199, B1203, B1210, B1215, B1227, B1239, B1243, B1250, B1255, B1267, B1279, B1288, B1295, B1297, B1300, B1302, B1306, B1308, B1311, B1313, B1316, B1321, B1323, B1325, B1329, B1335, B1337, B1339, B1340, B1343, B1345, B1349, B1382;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1040: goto B1040;
      1053: goto B1053;
      1058: goto B1058;
      1060: goto B1060;
      1066: goto B1066;
      1083: goto B1083;
      1096: goto B1096;
      1102: goto B1102;
      1111: goto B1111;
      1117: goto B1117;
      1124: goto B1124;
      1126: goto B1126;
      1129: goto B1129;
      1142: goto B1142;
      1144: goto B1144;
      1160: goto B1160;
      1179: goto B1179;
      1186: goto B1186;
      1190: goto B1190;
      1197: goto B1197;
      1199: goto B1199;
      1203: goto B1203;
      1210: goto B1210;
      1215: goto B1215;
      1227: goto B1227;
      1239: goto B1239;
      1243: goto B1243;
      1250: goto B1250;
      1255: goto B1255;
      1267: goto B1267;
      1279: goto B1279;
      1288: goto B1288;
      1295: goto B1295;
      1297: goto B1297;
      1300: goto B1300;
      1302: goto B1302;
      1306: goto B1306;
      1308: goto B1308;
      1311: goto B1311;
      1313: goto B1313;
      1316: goto B1316;
      1321: goto B1321;
      1323: goto B1323;
      1325: goto B1325;
      1329: goto B1329;
      1335: goto B1335;
      1337: goto B1337;
      1339: goto B1339;
      1340: goto B1340;
      1343: goto B1343;
      1345: goto B1345;
      1349: goto B1349;
      1382: goto B1382;
    else D.Trap('invalid continuation') end;
  B1040:
    D.SaveValues();
    D.Reserve(6);
    v1 := D.Reserve(500);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1060); goto B1060 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1060); goto B1060 end else begin D.Step(1058); goto B1058 end;
  B1058:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1060:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 499;
    begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>499) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1083); goto B1083 end;
  B1083:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 1096;
    D.Invoke(D.Target(3),2);
    Exit;
  B1096:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1313); goto B1313 end else begin D.Step(1102); goto B1102 end;
  B1102:
    D.Words[D.Check(D.Frame^+13)] := 0;
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1111); goto B1111 end;
  B1111:
    v1 := D.ExternalWord(D.Target(3),7);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1117); goto B1117 end;
  B1117:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(3),9);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1124); goto B1124 end;
  B1124:
    PC := 1126;
    D.Enter(19,D.Frame^);
    Exit;
  B1126:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1142;
    D.Enter(5,D.Frame^);
    Exit;
  B1142:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1144); goto B1144 end;
  B1144:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),5);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1160;
    D.Enter(3,D.Frame^);
    Exit;
  B1160:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(3),4);
    v4 := D.ExternalWord(D.Target(3),3);
    v5 := D.ExternalWord(D.Target(3),5);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1179;
    D.Enter(3,D.Frame^);
    Exit;
  B1179:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1186); goto B1186 end;
  B1186:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1199); goto B1199 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1197); goto B1197 end;
  B1197:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1239); goto B1239 end else begin D.Step(1203); goto B1203 end;
  B1203:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1210); goto B1210 end;
  B1210:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1227); goto B1227 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Global(3)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(1297); goto B1297 end;
  B1227:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Global(2)] := v1;
    v2 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Global(3)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(1297); goto B1297 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1279); goto B1279 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1255); goto B1255 end;
  B1255:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Global(5)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(1297); goto B1297 end;
  B1267:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Global(4)] := v1;
    v2 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Global(5)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(1297); goto B1297 end;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1288); goto B1288 end;
  B1288:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1295); goto B1295 end;
  B1295:
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(1297); goto B1297 end;
  B1297:
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(1308); goto B1308 end else begin D.Step(1300); goto B1300 end;
  B1300:
    PC := 1302;
    D.Enter(18,D.Frame^);
    Exit;
  B1302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1306;
    D.Invoke(D.Target(3),2);
    Exit;
  B1306:
    begin D.Step(1096); goto B1096 end;
  B1308:
    PC := 1311;
    D.Invoke(D.Target(3),3);
    Exit;
  B1311:
    begin D.Step(1096); goto B1096 end;
  B1313:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1321;
    D.Enter(14,D.Frame^);
    Exit;
  B1321:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1323); goto B1323 end;
  B1323:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1329;
    D.Invoke(D.Target(3),2);
    Exit;
  B1329:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1345); goto B1345 end else begin D.Step(1335); goto B1335 end;
  B1335:
    PC := 1337;
    D.Enter(19,D.Frame^);
    Exit;
  B1337:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1340); goto B1340 end else begin D.Step(1339); goto B1339 end;
  B1339:
    PC := 1340;
    D.Enter(2,D.Frame^);
    Exit;
  B1340:
    PC := 1343;
    D.Invoke(D.Target(3),3);
    Exit;
  B1343:
    begin D.Step(1329); goto B1329 end;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1349;
    D.Invoke(D.Target(3),2);
    Exit;
  B1349:
    v1 := D.Words[D.Global(2)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v3;
    v4 := D.Words[D.Global(5)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.ExternalAddress(D.Target(3),8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(3),6)] := v6;
    D.Words[D.ExternalAddress(D.Target(3),7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(3),9)] := v7;
    PC := 1382;
    D.Enter(1,D.Frame^);
    Exit;
  B1382:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1384, B1393, B1398, B1399, B1403, B1410, B1418, B1431, B1434, B1450, B1469, B1476, B1480, B1533, B1551, B1568, B1570, B1588, B1605, B1607, B1611, B1616, B1626, B1628, B1638, B1640, B1644, B1649, B1659, B1661, B1671, B1673, B1682, B1691, B1698, B1701, B1702, B1705, B1708;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      1384: goto B1384;
      1393: goto B1393;
      1398: goto B1398;
      1399: goto B1399;
      1403: goto B1403;
      1410: goto B1410;
      1418: goto B1418;
      1431: goto B1431;
      1434: goto B1434;
      1450: goto B1450;
      1469: goto B1469;
      1476: goto B1476;
      1480: goto B1480;
      1533: goto B1533;
      1551: goto B1551;
      1568: goto B1568;
      1570: goto B1570;
      1588: goto B1588;
      1605: goto B1605;
      1607: goto B1607;
      1611: goto B1611;
      1616: goto B1616;
      1626: goto B1626;
      1628: goto B1628;
      1638: goto B1638;
      1640: goto B1640;
      1644: goto B1644;
      1649: goto B1649;
      1659: goto B1659;
      1661: goto B1661;
      1671: goto B1671;
      1673: goto B1673;
      1682: goto B1682;
      1691: goto B1691;
      1698: goto B1698;
      1701: goto B1701;
      1702: goto B1702;
      1705: goto B1705;
      1708: goto B1708;
    else D.Trap('invalid continuation') end;
  B1384:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1393); goto B1393 end;
  B1393:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1399); goto B1399 end else begin D.Step(1398); goto B1398 end;
  B1398:
    D.ReturnFrame();
    Exit;
  B1399:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1403;
    D.Invoke(D.Target(3),2);
    Exit;
  B1403:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1708); goto B1708 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(3),8);
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1418); goto B1418 end;
  B1418:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1431;
    D.Enter(5,D.Frame^);
    Exit;
  B1431:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1434); goto B1434 end;
  B1434:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),5);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(3)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1450;
    D.Enter(4,D.Frame^);
    Exit;
  B1450:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Store(v2);
    v3 := D.ExternalWord(D.Target(3),4);
    v4 := D.ExternalWord(D.Target(3),3);
    v5 := D.ExternalWord(D.Target(3),5);
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1469;
    D.Enter(4,D.Frame^);
    Exit;
  B1469:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1476); goto B1476 end;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1607); goto B1607 end else begin D.Step(1480); goto B1480 end;
  B1480:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Global(2)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.ExternalWord(D.Target(3),2);
    v5 := D.Words[D.Global(2)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v3) * (v6));
    v8 := D.ExternalWord(D.Target(3),4);
    v9 := D.Words[D.Global(3)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.ExternalWord(D.Target(3),4);
    v12 := D.Words[D.Global(3)];
    v13 := LongInt(Int64(v11) - (v12));
    v14 := LongInt(Int64(v10) * (v13));
    v15 := LongInt(Int64(v7) + (v14));
    D.Words[D.Check(D.Frame^+6)] := v15;
    v16 := D.ExternalWord(D.Target(3),2);
    v17 := D.Words[D.Global(4)];
    v18 := LongInt(Int64(v16) - (v17));
    v19 := D.ExternalWord(D.Target(3),2);
    v20 := D.Words[D.Global(4)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v18) * (v21));
    v23 := D.ExternalWord(D.Target(3),4);
    v24 := D.Words[D.Global(5)];
    v25 := LongInt(Int64(v23) - (v24));
    v26 := D.ExternalWord(D.Target(3),4);
    v27 := D.Words[D.Global(5)];
    v28 := LongInt(Int64(v26) - (v27));
    v29 := LongInt(Int64(v25) * (v28));
    v30 := LongInt(Int64(v22) + (v29));
    D.Words[D.Check(D.Frame^+7)] := v30;
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := Ord(v31 < v32);
    if v33=0 then begin D.Step(1570); goto B1570 end else begin D.Step(1533); goto B1533 end;
  B1533:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.ExternalWord(D.Target(3),4);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1551;
    D.Enter(17,D.Frame^);
    Exit;
  B1551:
    v1 := D.Words[D.Global(4)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v1;
    v2 := D.Words[D.Global(5)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v4;
    PC := 1568;
    D.Enter(1,D.Frame^);
    Exit;
  B1568:
    begin D.Step(1702); goto B1702 end;
  B1570:
    v1 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.ExternalWord(D.Target(3),4);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1588;
    D.Enter(17,D.Frame^);
    Exit;
  B1588:
    v1 := D.Words[D.Global(2)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v4;
    PC := 1605;
    D.Enter(1,D.Frame^);
    Exit;
  B1605:
    begin D.Step(1702); goto B1702 end;
  B1607:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1611); goto B1611 end;
  B1611:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1616); goto B1616 end;
  B1616:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1626;
    D.Enter(17,D.Frame^);
    Exit;
  B1626:
    begin D.Step(1702); goto B1702 end;
  B1628:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1638;
    D.Enter(17,D.Frame^);
    Exit;
  B1638:
    begin D.Step(1702); goto B1702 end;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1673); goto B1673 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1661); goto B1661 end else begin D.Step(1649); goto B1649 end;
  B1649:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1659;
    D.Enter(17,D.Frame^);
    Exit;
  B1659:
    begin D.Step(1702); goto B1702 end;
  B1661:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1671;
    D.Enter(17,D.Frame^);
    Exit;
  B1671:
    begin D.Step(1702); goto B1702 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v3 < 0);
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1682); goto B1682 end;
  B1682:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1698); goto B1698 end end else begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := D.ExternalWord(D.Target(3),5);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1702); goto B1702 end else begin D.Step(1701); goto B1701 end;
  B1701:
    PC := 1702;
    D.Enter(2,D.Frame^);
    Exit;
  B1702:
    PC := 1705;
    D.Invoke(D.Target(3),3);
    Exit;
  B1705:
    begin D.Step(1403); goto B1403 end;
  B1708:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1709;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1709: goto B1709;
    else D.Trap('invalid continuation') end;
  B1709:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.ExternalWord(D.Target(3),12);
    v4 := SarLongInt(v3,5 and 31);
    if (v4<0) or (v4>499) then D.Trap('range');
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.ExternalWord(D.Target(3),12);
    v7 := v6 and (31);
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(v5);
    if Cardinal(v7)>31 then D.Trap('set element');
    D.Words[v8] := D.Words[v8] or (1 shl v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1732;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1732: goto B1732;
    else D.Trap('invalid continuation') end;
  B1732:
    v1 := D.ExternalWord(D.Target(3),12);
    v2 := v1 and (31);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := D.ExternalWord(D.Target(3),12);
    v6 := SarLongInt(v5,5 and 31);
    if (v6<0) or (v6>499) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    v8 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v7) shr (v2 and 31)));
    D.ResultWord(v8);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1752, B1765, B1768, B1771, B1774, B1780, B1797, B1801, B1807, B1814, B1816, B1819, B1828, B1837, B1844, B1851, B1858, B1862, B1869, B1876, B1883, B1885, B1887, B1891, B1893, B1896, B1898, B1901, B1906, B1908, B1910, B1915, B1917, B1919, B1923, B1929, B1931, B1933, B1934, B1937, B1939, B1943, B1976;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1752: goto B1752;
      1765: goto B1765;
      1768: goto B1768;
      1771: goto B1771;
      1774: goto B1774;
      1780: goto B1780;
      1797: goto B1797;
      1801: goto B1801;
      1807: goto B1807;
      1814: goto B1814;
      1816: goto B1816;
      1819: goto B1819;
      1828: goto B1828;
      1837: goto B1837;
      1844: goto B1844;
      1851: goto B1851;
      1858: goto B1858;
      1862: goto B1862;
      1869: goto B1869;
      1876: goto B1876;
      1883: goto B1883;
      1885: goto B1885;
      1887: goto B1887;
      1891: goto B1891;
      1893: goto B1893;
      1896: goto B1896;
      1898: goto B1898;
      1901: goto B1901;
      1906: goto B1906;
      1908: goto B1908;
      1910: goto B1910;
      1915: goto B1915;
      1917: goto B1917;
      1919: goto B1919;
      1923: goto B1923;
      1929: goto B1929;
      1931: goto B1931;
      1933: goto B1933;
      1934: goto B1934;
      1937: goto B1937;
      1939: goto B1939;
      1943: goto B1943;
      1976: goto B1976;
    else D.Trap('invalid continuation') end;
  B1752:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(500);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1768); goto B1768 end end else begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1774); goto B1774 end else begin D.Step(1771); goto B1771 end;
  B1771:
    D.Trap('TRAP 72');
    Exit;
  B1774:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 499;
    begin D.Step(1780); goto B1780 end;
  B1780:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>499) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1780); goto B1780 end else begin D.Step(1797); goto B1797 end;
  B1797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1801;
    D.Invoke(D.Target(3),2);
    Exit;
  B1801:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1898); goto B1898 end else begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.ExternalWord(D.Target(3),9);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1814); goto B1814 end;
  B1814:
    PC := 1816;
    D.Enter(21,D.Frame^);
    Exit;
  B1816:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1828); goto B1828 end;
  B1828:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := D.ExternalWord(D.Target(3),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1837); goto B1837 end;
  B1837:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Global(2)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1851); goto B1851 end;
  B1851:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1862); goto B1862 end else begin D.Step(1858); goto B1858 end;
  B1858:
    v1 := D.ExternalWord(D.Target(3),6);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1862); goto B1862 end;
  B1862:
    v1 := D.ExternalWord(D.Target(3),8);
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1885); goto B1885 end else begin D.Step(1869); goto B1869 end;
  B1869:
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1885); goto B1885 end else begin D.Step(1876); goto B1876 end;
  B1876:
    v1 := D.ExternalWord(D.Target(3),7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1885); goto B1885 end else begin D.Step(1883); goto B1883 end;
  B1883:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1885:
    PC := 1887;
    D.Enter(20,D.Frame^);
    Exit;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1891;
    D.Invoke(D.Target(3),2);
    Exit;
  B1891:
    begin D.Step(1801); goto B1801 end;
  B1893:
    PC := 1896;
    D.Invoke(D.Target(3),3);
    Exit;
  B1896:
    begin D.Step(1801); goto B1801 end;
  B1898:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(1919); goto B1919 end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1906;
    D.Enter(14,D.Frame^);
    Exit;
  B1906:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1910); goto B1910 end else begin D.Step(1908); goto B1908 end;
  B1908:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1915;
    D.Enter(14,D.Frame^);
    Exit;
  B1915:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1919); goto B1919 end else begin D.Step(1917); goto B1917 end;
  B1917:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1919:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1923;
    D.Invoke(D.Target(3),2);
    Exit;
  B1923:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1929); goto B1929 end;
  B1929:
    PC := 1931;
    D.Enter(21,D.Frame^);
    Exit;
  B1931:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1933); goto B1933 end;
  B1933:
    PC := 1934;
    D.Enter(2,D.Frame^);
    Exit;
  B1934:
    PC := 1937;
    D.Invoke(D.Target(3),3);
    Exit;
  B1937:
    begin D.Step(1923); goto B1923 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1943;
    D.Invoke(D.Target(3),2);
    Exit;
  B1943:
    v1 := D.Words[D.Global(2)];
    D.Words[D.ExternalAddress(D.Target(3),2)] := v1;
    v2 := D.Words[D.Global(3)];
    D.Words[D.ExternalAddress(D.Target(3),4)] := v2;
    v3 := D.Words[D.Global(4)];
    D.Words[D.ExternalAddress(D.Target(3),3)] := v3;
    v4 := D.Words[D.Global(5)];
    D.Words[D.ExternalAddress(D.Target(3),5)] := v4;
    D.Words[D.ExternalAddress(D.Target(3),8)] := 3;
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.ExternalAddress(D.Target(3),6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.ExternalAddress(D.Target(3),7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.ExternalAddress(D.Target(3),9)] := v7;
    PC := 1976;
    D.Enter(1,D.Frame^);
    Exit;
  B1976:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1978, B1984, B1987, B1990, B1993, B1997, B2003, B2012, B2021, B2028, B2035, B2036, B2039, B2041;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1978: goto B1978;
      1984: goto B1984;
      1987: goto B1987;
      1990: goto B1990;
      1993: goto B1993;
      1997: goto B1997;
      2003: goto B2003;
      2012: goto B2012;
      2021: goto B2021;
      2028: goto B2028;
      2035: goto B2035;
      2036: goto B2036;
      2039: goto B2039;
      2041: goto B2041;
    else D.Trap('invalid continuation') end;
  B1978:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(1987); goto B1987 end end else begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1993); goto B1993 end else begin D.Step(1990); goto B1990 end;
  B1990:
    D.Trap('TRAP 72');
    Exit;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1997;
    D.Invoke(D.Target(3),2);
    Exit;
  B1997:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2041); goto B2041 end else begin D.Step(2003); goto B2003 end;
  B2003:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.ExternalWord(D.Target(3),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.ExternalWord(D.Target(3),4);
    v2 := D.ExternalWord(D.Target(3),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Global(3)];
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2035); goto B2035 end;
  B2035:
    PC := 2036;
    D.Enter(2,D.Frame^);
    Exit;
  B2036:
    PC := 2039;
    D.Invoke(D.Target(3),3);
    Exit;
  B2039:
    begin D.Step(1997); goto B1997 end;
  B2041:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2042, B2058, B2076, B2084, B2092, B2098;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2042: goto B2042;
      2058: goto B2058;
      2076: goto B2076;
      2084: goto B2084;
      2092: goto B2092;
      2098: goto B2098;
    else D.Trap('invalid continuation') end;
  B2042:
    D.Reserve(1);
    v1 := D.ExternalWord(D.Target(3),6);
    v2 := D.Words[D.Global(22)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.ExternalWord(D.Target(3),8);
    v5 := D.Words[D.Global(11)];
    v6 := v4 and (v5);
    if v6=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2058); goto B2058 end;
  B2058:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(3),4);
    v3 := D.ExternalWord(D.Target(3),3);
    v4 := D.ExternalWord(D.Target(3),5);
    v5 := D.Words[D.Global(23)];
    v6 := D.Words[D.Global(24)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2076;
    D.Enter(13,D.Frame^);
    Exit;
  B2076:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) * (v1));
    v3 := D.Argument();
    v4 := Ord(v3 <= v2);
    if v4=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2084); goto B2084 end;
  B2084:
    v1 := D.ExternalWord(D.Target(3),13);
    v2 := D.Words[D.Global(25)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2092); goto B2092 end;
  B2092:
    v1 := D.ExternalWord(D.Target(3),13);
    D.Words[D.Global(7)] := v1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2098:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2100, B2152, B2157, B2161;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      2100: goto B2100;
      2152: goto B2152;
      2157: goto B2157;
      2161: goto B2161;
    else D.Trap('invalid continuation') end;
  B2100:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Global(2)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Global(4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Global(3)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v10) + (v11));
    D.Words[D.Global(5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(22)] := v13;
    v14 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Global(23)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(24)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(25)] := v16;
    D.Words[D.Global(11)] := 0;
    v17 := D.Global(11);
    v18 := D.Words[D.Check(D.Frame^+7)];
    if (v18<0) or (v18>31) then D.Trap('range');
    v19 := D.Check(v17);
    if Cardinal(v18)>31 then D.Trap('set element');
    D.Words[v19] := D.Words[v19] or (1 shl v18);
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.ExternalAddress(D.Target(3),13)] := 2147483520;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Token(0,22);
    D.ResultWord(v20);
    D.ResultWord(v21);
    PC := 2152;
    D.Enter(11,D.Frame^);
    Exit;
  B2152:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2161); goto B2161 end else begin D.Step(2157); goto B2157 end;
  B2157:
    D.Words[D.ExternalAddress(D.Target(3),13)] := 2147483520;
    begin D.Step(2161); goto B2161 end;
  B2161:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2162, B2171, B2173;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2162: goto B2162;
      2171: goto B2171;
      2173: goto B2173;
    else D.Trap('invalid continuation') end;
  B2162:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(2173); goto B2173 end else begin D.Step(2171); goto B2171 end;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2175, B2184, B2186;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2175: goto B2175;
      2184: goto B2184;
      2186: goto B2186;
    else D.Trap('invalid continuation') end;
  B2175:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2186); goto B2186 end else begin D.Step(2184); goto B2184 end;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2186:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2188, B2263, B2296, B2298, B2310, B2316, B2328, B2334, B2348, B2354, B2366, B2370;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51: LongInt;
  begin
    case PC of
      2188: goto B2188;
      2263: goto B2263;
      2296: goto B2296;
      2298: goto B2298;
      2310: goto B2310;
      2316: goto B2316;
      2328: goto B2328;
      2334: goto B2334;
      2348: goto B2348;
      2354: goto B2354;
      2366: goto B2366;
      2370: goto B2370;
    else D.Trap('invalid continuation') end;
  B2188:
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
    if v51=0 then begin D.ResultWord(0); begin D.Step(2296); goto B2296 end end else begin D.Step(2263); goto B2263 end;
  B2263:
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
    begin D.Step(2296); goto B2296 end;
  B2296:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2370); goto B2370 end end else begin D.Step(2298); goto B2298 end;
  B2298:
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
    PC := 2310;
    D.Enter(13,D.Frame^);
    Exit;
  B2310:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2370); goto B2370 end end else begin D.Step(2316); goto B2316 end;
  B2316:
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
    PC := 2328;
    D.Enter(13,D.Frame^);
    Exit;
  B2328:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2370); goto B2370 end end else begin D.Step(2334); goto B2334 end;
  B2334:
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
    PC := 2348;
    D.Enter(13,D.Frame^);
    Exit;
  B2348:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2370); goto B2370 end end else begin D.Step(2354); goto B2354 end;
  B2354:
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
    PC := 2366;
    D.Enter(13,D.Frame^);
    Exit;
  B2366:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := Ord(v2 < v1);
    D.ResultWord(v3);
    begin D.Step(2370); goto B2370 end;
  B2370:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2371, B2384, B2386, B2389, B2399, B2401, B2407, B2413, B2415, B2420, B2422, B2430, B2434, B2436, B2442, B2447, B2450, B2489, B2502, B2515, B2528, B2554, B2556, B2573, B2587, B2592, B2599, B2606, B2613, B2620, B2627, B2632, B2635, B2655, B2659, B2668, B2674, B2677, B2686, B2689, B2695, B2704, B2712;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2371: goto B2371;
      2384: goto B2384;
      2386: goto B2386;
      2389: goto B2389;
      2399: goto B2399;
      2401: goto B2401;
      2407: goto B2407;
      2413: goto B2413;
      2415: goto B2415;
      2420: goto B2420;
      2422: goto B2422;
      2430: goto B2430;
      2434: goto B2434;
      2436: goto B2436;
      2442: goto B2442;
      2447: goto B2447;
      2450: goto B2450;
      2489: goto B2489;
      2502: goto B2502;
      2515: goto B2515;
      2528: goto B2528;
      2554: goto B2554;
      2556: goto B2556;
      2573: goto B2573;
      2587: goto B2587;
      2592: goto B2592;
      2599: goto B2599;
      2606: goto B2606;
      2613: goto B2613;
      2620: goto B2620;
      2627: goto B2627;
      2632: goto B2632;
      2635: goto B2635;
      2655: goto B2655;
      2659: goto B2659;
      2668: goto B2668;
      2674: goto B2674;
      2677: goto B2677;
      2686: goto B2686;
      2689: goto B2689;
      2695: goto B2695;
      2704: goto B2704;
      2712: goto B2712;
    else D.Trap('invalid continuation') end;
  B2371:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 2384;
    D.Invoke(D.Target(1),1);
    Exit;
  B2384:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2389); goto B2389 end else begin D.Step(2386); goto B2386 end;
  B2386:
    D.Trap('TRAP 72');
    Exit;
  B2389:
    D.Words[D.Global(27)] := 0;
    D.Words[D.Global(28)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2399;
    D.Invoke(D.Target(3),2);
    Exit;
  B2399:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2415); goto B2415 end else begin D.Step(2407); goto B2407 end;
  B2407:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    PC := 2413;
    D.Invoke(D.Target(3),3);
    Exit;
  B2413:
    begin D.Step(2401); goto B2401 end;
  B2415:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 1);
    if v2=0 then begin D.Step(2422); goto B2422 end else begin D.Step(2420); goto B2420 end;
  B2420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2422:
    v1 := D.Global(26);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2430;
    D.Invoke(D.Target(6),1);
    Exit;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2434;
    D.Invoke(D.Target(3),2);
    Exit;
  B2434:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2436); goto B2436 end;
  B2436:
    v1 := D.ExternalWord(D.Target(3),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2556); goto B2556 end else begin D.Step(2442); goto B2442 end;
  B2442:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(2450); goto B2450 end else begin D.Step(2447); goto B2447 end;
  B2447:
    D.Trap('TRAP 72');
    Exit;
  B2450:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v3)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.ExternalWord(D.Target(3),3);
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.ExternalWord(D.Target(3),4);
    D.Words[D.Check(Int64(v7)+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.ExternalWord(D.Target(3),5);
    D.Words[D.Check(Int64(v9)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.ExternalWord(D.Target(3),6);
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
    PC := 2489;
    D.Enter(23,D.Frame^);
    Exit;
  B2489:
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
    PC := 2502;
    D.Enter(24,D.Frame^);
    Exit;
  B2502:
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
    PC := 2515;
    D.Enter(23,D.Frame^);
    Exit;
  B2515:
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
    PC := 2528;
    D.Enter(24,D.Frame^);
    Exit;
  B2528:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    v6 := D.Argument();
    D.Words[D.Check(Int64(v6)+3)] := v5;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.ExternalWord(D.Target(3),8);
    D.Words[D.Check(Int64(v7)+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := D.Words[D.Global(28)];
    D.Words[D.Check(Int64(v9)+4)] := v10;
    v11 := D.Global(28);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Global(27);
    Inc(D.Words[D.Check(v12)],1);
    v13 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v13)],1);
    PC := 2554;
    D.Invoke(D.Target(3),3);
    Exit;
  B2554:
    begin D.Step(2436); goto B2436 end;
  B2556:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2704); goto B2704 end else begin D.Step(2573); goto B2573 end;
  B2573:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v1)+Int64(v2)*11);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Global(26)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Check(Int64(v4)+Int64(v6)*11);
    D.Words[D.Check(D.Frame^+9)] := v7;
    begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2695); goto B2695 end else begin D.Step(2592); goto B2592 end;
  B2592:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2599); goto B2599 end;
  B2599:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    v5 := v2 and (v4);
    if v5=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2606); goto B2606 end;
  B2606:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2632); goto B2632 end end else begin D.Step(2613); goto B2613 end;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2632); goto B2632 end end else begin D.Step(2620); goto B2620 end;
  B2620:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2632); goto B2632 end end else begin D.Step(2627); goto B2627 end;
  B2627:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v2 >= v4);
    D.ResultWord(v5);
    begin D.Step(2632); goto B2632 end;
  B2632:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2635); goto B2635 end;
  B2635:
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
    PC := 2655;
    D.Enter(25,D.Frame^);
    Exit;
  B2655:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2689); goto B2689 end else begin D.Step(2659); goto B2659 end;
  B2659:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(26)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(2668); goto B2668 end;
  B2668:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2677); goto B2677 end else begin D.Step(2674); goto B2674 end;
  B2674:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2677); goto B2677 end;
  B2677:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2686); goto B2686 end;
  B2686:
    v1 := D.Global(27);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(2689); goto B2689 end;
  B2689:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (11));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(2587); goto B2587 end;
  B2695:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2573); goto B2573 end else begin D.Step(2704); goto B2704 end;
  B2704:
    v1 := D.Global(26);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) * (11));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2712;
    D.Invoke(D.Target(6),3);
    Exit;
  B2712:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2715;
  begin
    case PC of
      2715: goto B2715;
    else D.Trap('invalid continuation') end;
  B2715:
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(25)] := 2147483520;
    D.Words[D.Global(26)] := 2147483520;
    D.Words[D.Global(6)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    104..110: Routine1;
    111..117: Routine2;
    118..153: Routine5;
    154..238: Routine3;
    240..311: Routine4;
    313..391: Routine13;
    427..665: Routine15;
    667..824: Routine16;
    830..876: Routine11;
    877..964: Routine14;
    977..996: Routine17;
    997..997: Routine18;
    1020..1020: Routine19;
    1040..1382: Routine6;
    1384..1708: Routine7;
    1709..1709: Routine20;
    1732..1732: Routine21;
    1752..1976: Routine8;
    1978..2041: Routine9;
    2042..2098: Routine22;
    2100..2161: Routine10;
    2162..2173: Routine23;
    2175..2186: Routine24;
    2188..2370: Routine25;
    2371..2712: Routine12;
    2715..2715: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
