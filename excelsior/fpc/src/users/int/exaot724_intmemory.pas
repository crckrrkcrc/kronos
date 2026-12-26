unit ExAot724_intMemory;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from int/intMemory.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init724(var Image: TCodeModule);
procedure Run724(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init724(var Image: TCodeModule);
  const DataBytes: array[0..267] of Byte = (
    105,110,116,77,101,109,111,114,121,0,0,0,243,212,193,212,201,211,212,201,203,193,32,203,197,219,193,58,92,110,0,0,
    32,32,215,211,197,199,207,32,207,208,197,210,193,195,201,202,32,218,193,208,201,211,201,32,32,58,32,37,53,100,92,110,
    0,0,0,0,32,32,215,211,197,199,207,32,207,208,197,210,193,195,201,202,32,222,212,197,206,201,209,32,32,58,32,37,
    53,100,92,110,0,0,0,0,32,32,222,212,197,206,201,202,32,201,218,32,239,250,245,32,32,32,32,32,32,32,32,32,
    32,58,32,37,53,100,92,110,0,0,0,0,32,32,215,217,222,201,211,204,197,206,201,202,32,198,201,218,46,32,193,196,
    210,197,211,193,32,58,32,37,53,100,92,110,0,0,0,0,32,32,206,193,210,213,219,197,206,201,202,32,218,193,221,201,
    212,217,32,218,193,208,201,211,201,58,32,37,53,100,92,110,0,0,0,0,46,3,0,0,56,0,0,0,15,1,0,0,
    202,1,0,0,46,2,0,0,100,2,0,0,37,3,0,0,206,2,0,0,40,0,0,0,48,0,0,0,3,0,0,0,
    0,16,0,0,2,0,0,0,0,0,1,0);

  begin with Image do begin
    Name := 'intMemory'; Path := Name+'.pas';
    Pool := 53; Procs := 10; Code := Procs;
    Multi := 2; Extra := 69632;
    Globals := 19; SetLength(Imports,4);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 851;
    Imports[1].Target := 865;
    Imports[2].Target := 55;
    Imports[3].Target := 847;
  end end;

procedure Run724(var PC: Integer; const D: TDirectContext);
  procedure Routine8;
  label B40, B47;
  var v1: LongInt;
  begin
    case PC of
      40: goto B40;
      47: goto B47;
    else D.Trap('invalid continuation') end;
  B40:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(3);
    PC := 47;
    D.Invoke(D.Target(3),4);
    Exit;
  B47:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B48, B55;
  var v1: LongInt;
  begin
    case PC of
      48: goto B48;
      55: goto B55;
    else D.Trap('invalid continuation') end;
  B48:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ResultWord(4);
    PC := 55;
    D.Invoke(D.Target(3),4);
    Exit;
  B55:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B56, B83, B95, B106, B107, B140, B149, B153, B171, B182, B183, B260, B269, B270;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      56: goto B56;
      83: goto B83;
      95: goto B95;
      106: goto B106;
      107: goto B107;
      140: goto B140;
      149: goto B149;
      153: goto B153;
      171: goto B171;
      182: goto B182;
      183: goto B183;
      260: goto B260;
      269: goto B269;
      270: goto B270;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Global(6);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := SarLongInt(v5,10 and 31);
    v7 := v6 and (63);
    if (v7<0) or (v7>63) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (6 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(140); goto B140 end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(107); goto B107 end else begin D.Step(106); goto B106 end;
  B106:
    PC := 107;
    D.Enter(9,D.Frame^);
    Exit;
  B107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Cardinal(v11) shl (10 and 31));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := v13 and (1023);
    v15 := LongInt(Int64(v12) + (v14));
    if (v15<0) or (v15>65535) then D.Trap('range');
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+(v15))] := v16;
    D.ReturnFrame();
    Exit;
  B140:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(83); goto B83 end else begin D.Step(149); goto B149 end;
  B149:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v5 xor (v6);
    v8 := -(1024);
    v9 := v7 and (v8);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(260); goto B260 end else begin D.Step(171); goto B171 end;
  B171:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(183); goto B183 end else begin D.Step(182); goto B182 end;
  B182:
    PC := 183;
    D.Enter(9,D.Frame^);
    Exit;
  B183:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v7) + (1));
    v9 := v8 and (15);
    D.Words[D.Global(4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>15) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := LongInt(Cardinal(v16) shl (2 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v18)+1)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    if (v21<0) or (v21>15) then D.Trap('range');
    v22 := LongInt(Cardinal(v21) shl (2 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    D.Words[D.Check(Int64(v23)+3)] := 1;
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(D.Frame^+6)];
    if (v25<0) or (v25>15) then D.Trap('range');
    v26 := LongInt(Cardinal(v25) shl (2 and 31));
    v27 := LongInt(Int64(v24) + (v26));
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v27)+2)] := v28;
    v29 := D.Words[D.Global(2)];
    v30 := D.Words[D.Check(D.Frame^+7)];
    v31 := D.Words[D.Check(D.Frame^+6)];
    if (v31<0) or (v31>15) then D.Trap('range');
    v32 := LongInt(Cardinal(v31) shl (2 and 31));
    v33 := LongInt(Int64(v30) + (v32));
    v34 := D.Words[D.Check(Int64(v33)+1)];
    v35 := LongInt(Cardinal(v34) shl (10 and 31));
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := v36 and (1023);
    v38 := LongInt(Int64(v35) + (v37));
    if (v38<0) or (v38>65535) then D.Trap('range');
    v39 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v29)+(v38))] := v39;
    D.ReturnFrame();
    Exit;
  B260:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(153); goto B153 end else begin D.Step(269); goto B269 end;
  B269:
    PC := 270;
    D.Enter(8,D.Frame^);
    Exit;
  B270:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B271, B297, B309, B318, B327, B331, B349, B444, B453, B454, B457;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50: LongInt;
  begin
    case PC of
      271: goto B271;
      297: goto B297;
      309: goto B309;
      318: goto B318;
      327: goto B327;
      331: goto B331;
      349: goto B349;
      444: goto B444;
      453: goto B453;
      454: goto B454;
      457: goto B457;
    else D.Trap('invalid continuation') end;
  B271:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Global(5);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,10 and 31);
    v6 := v5 and (63);
    if (v6<0) or (v6>63) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (6 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(297); goto B297 end;
  B297:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(318); goto B318 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  B318:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(297); goto B297 end else begin D.Step(327); goto B327 end;
  B327:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v5 xor (v6);
    v8 := -(1024);
    v9 := v7 and (v8);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(444); goto B444 end else begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+5)] := v11;
    v12 := D.Words[D.Global(4)];
    v13 := LongInt(Int64(v12) + (1));
    v14 := v13 and (15);
    D.Words[D.Global(4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := LongInt(Cardinal(v16) shl (2 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+0)] := v19;
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    if (v21<0) or (v21>15) then D.Trap('range');
    v22 := LongInt(Cardinal(v21) shl (2 and 31));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v23)+1)] := v24;
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := D.Words[D.Check(D.Frame^+5)];
    if (v26<0) or (v26>15) then D.Trap('range');
    v27 := LongInt(Cardinal(v26) shl (2 and 31));
    v28 := LongInt(Int64(v25) + (v27));
    v29 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v28)+3)] := v29;
    v30 := D.Global(7);
    Inc(D.Words[D.Check(v30)],1);
    v31 := D.Words[D.Check(D.Frame^+6)];
    v32 := D.Words[D.Check(D.Frame^+5)];
    if (v32<0) or (v32>15) then D.Trap('range');
    v33 := LongInt(Cardinal(v32) shl (2 and 31));
    v34 := LongInt(Int64(v31) + (v33));
    v35 := D.Words[D.Global(2)];
    v36 := D.Words[D.Check(D.Frame^+6)];
    v37 := D.Words[D.Check(D.Frame^+5)];
    if (v37<0) or (v37>15) then D.Trap('range');
    v38 := LongInt(Cardinal(v37) shl (2 and 31));
    v39 := LongInt(Int64(v36) + (v38));
    v40 := D.Words[D.Check(Int64(v39)+1)];
    v41 := LongInt(Cardinal(v40) shl (10 and 31));
    v42 := D.Words[D.Check(D.Frame^+4)];
    v43 := v42 and (1023);
    v44 := LongInt(Int64(v41) + (v43));
    if (v44<0) or (v44>65535) then D.Trap('range');
    v45 := D.Words[D.Check(Int64(v35)+(v44))];
    D.Words[D.Check(Int64(v34)+2)] := v45;
    v46 := D.Words[D.Check(D.Frame^+6)];
    v47 := D.Words[D.Check(D.Frame^+5)];
    if (v47<0) or (v47>15) then D.Trap('range');
    v48 := LongInt(Cardinal(v47) shl (2 and 31));
    v49 := LongInt(Int64(v46) + (v48));
    v50 := D.Words[D.Check(Int64(v49)+2)];
    D.ResultWord(v50);
    D.ReturnFrame();
    Exit;
  B444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(331); goto B331 end else begin D.Step(453); goto B453 end;
  B453:
    PC := 454;
    D.Enter(8,D.Frame^);
    Exit;
  B454:
    D.Trap('TRAP 70');
    Exit;
  B457:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B458, B484, B502, B544, B553, B554, B557;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      458: goto B458;
      484: goto B484;
      502: goto B502;
      544: goto B544;
      553: goto B553;
      554: goto B554;
      557: goto B557;
    else D.Trap('invalid continuation') end;
  B458:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Global(5);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,10 and 31);
    v6 := v5 and (63);
    if (v6<0) or (v6>63) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (6 and 31));
    v8 := LongInt(Int64(v3) + (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(484); goto B484 end;
  B484:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v5 xor (v6);
    v8 := -(1024);
    v9 := v7 and (v8);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(544); goto B544 end else begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := LongInt(Cardinal(v11) shl (10 and 31));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := v13 and (1023);
    v15 := LongInt(Int64(v12) + (v14));
    if (v15<0) or (v15>65535) then D.Trap('range');
    v16 := D.Words[D.Check(Int64(v6)+(v15))];
    D.Words[D.Check(Int64(v5)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    if (v18<0) or (v18>15) then D.Trap('range');
    v19 := LongInt(Cardinal(v18) shl (2 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    v21 := D.Words[D.Check(Int64(v20)+2)];
    D.ResultWord(v21);
    D.ReturnFrame();
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(484); goto B484 end else begin D.Step(553); goto B553 end;
  B553:
    PC := 554;
    D.Enter(8,D.Frame^);
    Exit;
  B554:
    D.Trap('TRAP 70');
    Exit;
  B557:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B558, B581, B599, B601, B610;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      558: goto B558;
      581: goto B581;
      599: goto B599;
      601: goto B601;
      610: goto B610;
    else D.Trap('invalid continuation') end;
  B558:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := SarLongInt(v3,10 and 31);
    v5 := v4 and (63);
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (6 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(581); goto B581 end;
  B581:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v5 xor (v6);
    v8 := -(1024);
    v9 := v7 and (v8);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(601); goto B601 end else begin D.Step(599); goto B599 end;
  B599:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(581); goto B581 end else begin D.Step(610); goto B610 end;
  B610:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B612, B639, B657, B669, B678, B682, B717;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      612: goto B612;
      639: goto B639;
      657: goto B657;
      669: goto B669;
      678: goto B678;
      682: goto B682;
      717: goto B717;
    else D.Trap('invalid continuation') end;
  B612:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := SarLongInt(v5,10 and 31);
    v7 := v6 and (63);
    if (v7<0) or (v7>63) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (6 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(639); goto B639 end;
  B639:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := v5 xor (v6);
    v8 := -(1024);
    v9 := v7 and (v8);
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(669); goto B669 end else begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(639); goto B639 end else begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(717); goto B717 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := v3 and (15);
    D.Words[D.Global(4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := LongInt(Cardinal(v6) shl (2 and 31));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    if (v11<0) or (v11>15) then D.Trap('range');
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v13)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := LongInt(Cardinal(v16) shl (2 and 31));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+3)] := v19;
    begin D.Step(717); goto B717 end;
  B717:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B718, B729, B742, B757, B772, B787, B802;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      718: goto B718;
      729: goto B729;
      742: goto B742;
      757: goto B757;
      772: goto B772;
      787: goto B787;
      802: goto B802;
    else D.Trap('invalid continuation') end;
  B718:
    v1 := D.Pool()+3;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 729;
    D.Invoke(D.Target(1),1);
    Exit;
  B729:
    v1 := D.Pool()+8;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 742;
    D.Invoke(D.Target(1),1);
    Exit;
  B742:
    D.Release(1);
    v1 := D.Pool()+17;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 757;
    D.Invoke(D.Target(1),1);
    Exit;
  B757:
    D.Release(1);
    v1 := D.Pool()+26;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 772;
    D.Invoke(D.Target(1),1);
    Exit;
  B772:
    D.Release(1);
    v1 := D.Pool()+35;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 787;
    D.Invoke(D.Target(1),1);
    Exit;
  B787:
    D.Release(1);
    v1 := D.Pool()+44;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(9)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 802;
    D.Invoke(D.Target(1),1);
    Exit;
  B802:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B805;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      805: goto B805;
    else D.Trap('invalid continuation') end;
  B805:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>65535) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B814, B819, B823, B852, B861;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      814: goto B814;
      819: goto B819;
      823: goto B823;
      852: goto B852;
      861: goto B861;
    else D.Trap('invalid continuation') end;
  B814:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(12)] := 63;
    begin D.Step(819); goto B819 end;
  B819:
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(13)] := 15;
    begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(10)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (6 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(11)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(Int64(v7)+0)] := -1073741824;
    v8 := D.Words[D.Global(11)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Global(11)] := v9;
    v10 := D.Words[D.Global(13)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(823); goto B823 end else begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(819); goto B819 end else begin D.Step(861); goto B861 end;
  B861:
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..47: Routine8;
    48..55: Routine9;
    56..270: Routine1;
    271..457: Routine2;
    458..557: Routine3;
    558..610: Routine4;
    612..717: Routine5;
    718..802: Routine7;
    805..805: Routine6;
    814..861: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
