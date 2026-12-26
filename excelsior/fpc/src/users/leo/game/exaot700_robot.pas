unit ExAot700_robot;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/robot.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init700(var Image: TCodeModule);
procedure Run700(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init700(var Image: TCodeModule);
  const DataBytes: array[0..923] of Byte = (
    114,111,98,111,116,0,0,0,46,114,111,98,111,116,46,112,105,99,116,0,77,105,115,115,105,110,103,32,46,114,111,98,
    111,116,46,112,105,99,116,0,46,114,111,98,111,116,46,37,100,0,0,0,77,105,115,115,105,110,103,32,37,115,0,0,
    32,32,32,32,55,32,32,32,32,32,32,32,51,49,53,32,32,32,32,32,32,50,54,52,32,32,32,32,51,49,32,48,
    32,49,53,32,100,50,98,48,32,48,98,52,102,32,99,97,32,48,32,97,101,32,32,32,32,50,54,52,32,32,32,32,
    32,32,99,97,101,32,32,32,32,32,32,32,103,32,32,32,32,0,0,0,199,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,242,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,230,5,0,0,180,5,0,0,234,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,226,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,180,5,0,0,
    180,5,0,0,180,5,0,0,204,5,0,0,210,5,0,0,221,5,0,0,215,5,0,0,37,6,0,0,43,6,0,0,
    46,6,0,0,40,6,0,0,46,114,111,98,111,116,46,98,101,115,116,0,46,114,111,98,111,116,46,98,101,115,116,0,
    0,0,0,0,76,101,118,101,108,32,37,50,100,58,32,89,111,117,114,32,114,101,115,117,108,116,32,37,52,100,32,115,
    116,101,112,115,46,32,0,0,0,0,0,0,0,0,0,0,32,45,32,67,104,97,109,112,105,111,110,33,0,0,0,0,
    32,67,104,97,109,112,105,111,110,32,37,56,115,44,32,37,52,100,32,115,116,101,112,115,46,32,0,0,83,104,111,119,
    32,112,114,111,103,114,97,109,63,32,91,121,47,110,93,0,92,114,0,0,0,0,0,0,76,101,118,101,108,32,37,50,
    100,58,32,67,104,97,109,112,105,111,110,32,37,56,115,44,32,37,52,100,32,115,116,101,112,115,92,110,0,0,0,0,
    80,108,97,121,101,114,0,0,192,8,0,0,100,0,0,0,206,0,0,0,167,1,0,0,6,2,0,0,49,2,0,0,
    143,2,0,0,189,2,0,0,19,3,0,0,80,3,0,0,42,4,0,0,62,4,0,0,166,4,0,0,241,4,0,0,
    161,5,0,0,16,5,0,0,83,5,0,0,171,6,0,0,251,5,0,0,19,6,0,0,54,6,0,0,31,7,0,0,
    99,7,0,0,56,8,0,0,129,8,0,0,16,0,0,0,4,0,0,0,14,0,0,0,236,4,0,0,13,0,0,0,
    81,0,0,0,10,0,0,0,0,1,0,0,5,0,0,0,192,1,0,0,2,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'robot'; Path := Name+'.pas';
    Pool := 194; Procs := 25; Code := Procs;
    Multi := 6; Extra := 2305;
    Globals := 28; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 845;
    Imports[1].Target := 848;
    Imports[2].Target := 849;
    Imports[3].Target := 846;
    Imports[4].Target := 863;
    Imports[5].Target := 847;
    Imports[6].Target := 859;
    Imports[7].Target := 866;
    Imports[8].Target := 267;
  end end;

procedure Run700(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B100, B116, B128, B181, B193, B205;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      100: goto B100;
      116: goto B116;
      128: goto B128;
      181: goto B181;
      193: goto B193;
      205: goto B205;
    else D.Trap('invalid continuation') end;
  B100:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    begin D.Step(116); goto B116 end;
  B116:
    v1 := D.Argument();
    if (v1<0) or (v1>13) then D.Trap('range');
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.ForwardWords(v5,v4,32);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>299) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v4)*25);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>24) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Check(Int64(v7)+16);
    v9 := D.Words[D.Check(D.Frame^+8)];
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v8)+(v9))];
    D.Words[D.Check(Int64(v5)+(v6))] := v10;
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v12) + (v13));
    if (v14<0) or (v14>299) then D.Trap('range');
    v15 := D.Check(Int64(v11)+Int64(v14)*25);
    v16 := D.Words[D.Check(D.Frame^+4)];
    if (v16<0) or (v16>24) then D.Trap('range');
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    if (v18<0) or (v18>15) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(v18))];
    D.Words[D.Check(Int64(v15)+(v16))] := v19;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := LongInt(Int64(v20) + (1));
    D.Words[D.Check(D.Frame^+8)] := v21;
    v22 := D.Words[D.Check(D.Frame^+9)];
    v23 := Ord(v21 > v22);
    if v23=0 then begin D.Step(128); goto B128 end else begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(16);
    PC := 193;
    D.Invoke(D.Target(1),5);
    Exit;
  B193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(16);
    PC := 205;
    D.Invoke(D.Target(1),5);
    Exit;
  B205:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B206, B226, B231, B235, B294, B303, B311, B398, B410, B422;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      206: goto B206;
      226: goto B226;
      231: goto B231;
      235: goto B235;
      294: goto B294;
      303: goto B303;
      311: goto B311;
      398: goto B398;
      410: goto B410;
      422: goto B422;
    else D.Trap('invalid continuation') end;
  B206:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(5)];
    D.ForwardWords(v4,v5,32);
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 13;
    begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(294); goto B294 end else begin D.Step(231); goto B231 end;
  B231:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 15;
    begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    if (v9<0) or (v9>13) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (5 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Check(Int64(v11)+16);
    v13 := D.Words[D.Check(D.Frame^+8)];
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v12)+(v13))];
    v15 := v7 xor (v14);
    D.Words[D.Check(Int64(v2)+(v3))] := v15;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Check(D.Frame^+8)];
    if (v17<0) or (v17>15) then D.Trap('range');
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    if (v19<0) or (v19>15) then D.Trap('range');
    v20 := D.Words[D.Check(Int64(v18)+(v19))];
    v21 := D.Words[D.Global(5)];
    v22 := D.Words[D.Check(D.Frame^+9)];
    if (v22<0) or (v22>13) then D.Trap('range');
    v23 := LongInt(Cardinal(v22) shl (5 and 31));
    v24 := LongInt(Int64(v21) + (v23));
    v25 := D.Words[D.Check(D.Frame^+8)];
    if (v25<0) or (v25>15) then D.Trap('range');
    v26 := D.Words[D.Check(Int64(v24)+(v25))];
    v27 := v20 xor (v26);
    D.Words[D.Check(Int64(v16)+(v17))] := v27;
    v28 := D.Words[D.Check(D.Frame^+8)];
    v29 := LongInt(Int64(v28) + (1));
    D.Words[D.Check(D.Frame^+8)] := v29;
    v30 := D.Words[D.Check(D.Frame^+12)];
    v31 := Ord(v29 > v30);
    if v31=0 then begin D.Step(235); goto B235 end else begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(226); goto B226 end else begin D.Step(303); goto B303 end;
  B303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(311); goto B311 end;
  B311:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>299) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v4)*25);
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>24) then D.Trap('range');
    v7 := D.Words[D.Global(3)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    if (v10<0) or (v10>299) then D.Trap('range');
    v11 := D.Check(Int64(v7)+Int64(v10)*25);
    v12 := D.Words[D.Check(D.Frame^+4)];
    if (v12<0) or (v12>24) then D.Trap('range');
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Check(Int64(v14)+16);
    v16 := D.Words[D.Check(D.Frame^+8)];
    if (v16<0) or (v16>15) then D.Trap('range');
    v17 := D.Words[D.Check(Int64(v15)+(v16))];
    v18 := v13 xor (v17);
    D.Words[D.Check(Int64(v5)+(v6))] := v18;
    v19 := D.Words[D.Global(4)];
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(D.Frame^+5)];
    v22 := LongInt(Int64(v20) + (v21));
    if (v22<0) or (v22>299) then D.Trap('range');
    v23 := D.Check(Int64(v19)+Int64(v22)*25);
    v24 := D.Words[D.Check(D.Frame^+4)];
    if (v24<0) or (v24>24) then D.Trap('range');
    v25 := D.Words[D.Global(4)];
    v26 := D.Words[D.Check(D.Frame^+8)];
    v27 := D.Words[D.Check(D.Frame^+5)];
    v28 := LongInt(Int64(v26) + (v27));
    if (v28<0) or (v28>299) then D.Trap('range');
    v29 := D.Check(Int64(v25)+Int64(v28)*25);
    v30 := D.Words[D.Check(D.Frame^+4)];
    if (v30<0) or (v30>24) then D.Trap('range');
    v31 := D.Words[D.Check(Int64(v29)+(v30))];
    v32 := D.Words[D.Check(D.Frame^+7)];
    v33 := D.Words[D.Check(D.Frame^+8)];
    if (v33<0) or (v33>15) then D.Trap('range');
    v34 := D.Words[D.Check(Int64(v32)+(v33))];
    v35 := v31 xor (v34);
    D.Words[D.Check(Int64(v23)+(v24))] := v35;
    v36 := D.Words[D.Check(D.Frame^+8)];
    v37 := LongInt(Int64(v36) + (1));
    D.Words[D.Check(D.Frame^+8)] := v37;
    v38 := D.Words[D.Check(D.Frame^+10)];
    v39 := Ord(v37 > v38);
    if v39=0 then begin D.Step(311); goto B311 end else begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(16);
    PC := 410;
    D.Invoke(D.Target(1),5);
    Exit;
  B410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(16);
    PC := 422;
    D.Invoke(D.Target(1),5);
    Exit;
  B422:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B423, B433, B438, B454, B460, B482, B488, B510, B513, B517;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      423: goto B423;
      433: goto B433;
      438: goto B438;
      454: goto B454;
      460: goto B460;
      482: goto B482;
      488: goto B488;
      510: goto B510;
      513: goto B513;
      517: goto B517;
    else D.Trap('invalid continuation') end;
  B423:
    D.Reserve(3);
    v1 := D.Reserve(25);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(1);
    PC := 433;
    D.Invoke(D.Target(1),1);
    Exit;
  B433:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 24;
    begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(438); goto B438 end else begin D.Step(454); goto B454 end;
  B454:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 299;
    begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>299) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*25);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v3,v4,25);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(460); goto B460 end else begin D.Step(482); goto B482 end;
  B482:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 299;
    begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>299) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*25);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v3,v4,25);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(488); goto B488 end else begin D.Step(510); goto B510 end;
  B510:
    PC := 513;
    D.Invoke(D.Target(1),6);
    Exit;
  B513:
    D.ResultWord(0);
    PC := 517;
    D.Invoke(D.Target(1),1);
    Exit;
  B517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B518, B524, B528, B542, B551, B560;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      518: goto B518;
      524: goto B524;
      528: goto B528;
      542: goto B542;
      551: goto B551;
      560: goto B560;
    else D.Trap('invalid continuation') end;
  B518:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(524); goto B524 end;
  B524:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 542;
    D.Enter(1,D.Frame^);
    Exit;
  B542:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(528); goto B528 end else begin D.Step(551); goto B551 end;
  B551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(524); goto B524 end else begin D.Step(560); goto B560 end;
  B560:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B561, B569, B588, B597, B610, B621, B636, B645, B654;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      561: goto B561;
      569: goto B569;
      588: goto B588;
      597: goto B597;
      610: goto B610;
      621: goto B621;
      636: goto B636;
      645: goto B645;
      654: goto B654;
    else D.Trap('invalid continuation') end;
  B561:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 31;
    begin D.Step(588); goto B588 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v4) shr (v1 and 31)));
    if v5=0 then begin D.Step(610); goto B610 end else begin D.Step(597); goto B597 end;
  B597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(31) - (v4));
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(v3);
    if Cardinal(v5)>31 then D.Trap('set element');
    D.Words[v6] := D.Words[v6] or (1 shl v5);
    begin D.Step(610); goto B610 end;
  B610:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v5) shr (v1 and 31)));
    if v6=0 then begin D.Step(636); goto B636 end else begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(31) - (v5));
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Check(v4);
    if Cardinal(v6)>31 then D.Trap('set element');
    D.Words[v7] := D.Words[v7] or (1 shl v6);
    begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(588); goto B588 end else begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(569); goto B569 end else begin D.Step(654); goto B654 end;
  B654:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B655, B663, B700;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      655: goto B655;
      663: goto B663;
      700: goto B700;
    else D.Trap('invalid continuation') end;
  B655:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(663); goto B663 end;
  B663:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(15) - (v4));
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Check(Int64(v7)+16);
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Check(Int64(v10)+16);
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(15) - (v12));
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    D.Words[D.Check(Int64(v8)+(v9))] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(663); goto B663 end else begin D.Step(700); goto B700 end;
  B700:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B701, B710, B716, B723, B733, B741, B751, B759, B769, B781, B786;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      701: goto B701;
      710: goto B710;
      716: goto B716;
      723: goto B723;
      733: goto B733;
      741: goto B741;
      751: goto B751;
      759: goto B759;
      769: goto B769;
      781: goto B781;
      786: goto B786;
    else D.Trap('invalid continuation') end;
  B701:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(710); goto B710 end;
  B710:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 32);
    if v2=0 then begin D.Step(786); goto B786 end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(786); goto B786 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(741); goto B741 end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(781); goto B781 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 58);
    if v5=0 then begin D.Step(759); goto B759 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(781); goto B781 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 42);
    if v5=0 then begin D.Step(781); goto B781 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(v4);
    if Cardinal(v5)>31 then D.Trap('set element');
    D.Words[v6] := D.Words[v6] or (1 shl v5);
    begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(710); goto B710 end;
  B786:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B787, B794, B801, B810, B814, B830, B837, B847;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      787: goto B787;
      794: goto B794;
      801: goto B801;
      810: goto B810;
      814: goto B814;
      830: goto B830;
      837: goto B837;
      847: goto B847;
    else D.Trap('invalid continuation') end;
  B787:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 801;
    D.Invoke(D.Target(7),5);
    Exit;
  B801:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 45);
    if v4=0 then begin D.Step(794); goto B794 end else begin D.Step(810); goto B810 end;
  B810:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>15) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 830;
    D.Enter(7,D.Frame^);
    Exit;
  B830:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 837;
    D.Invoke(D.Target(7),5);
    Exit;
  B837:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(814); goto B814 end else begin D.Step(847); goto B847 end;
  B847:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B848, B886, B894, B900, B912, B917, B922, B927, B949, B959, B964, B971, B978, B980, B986, B994, B1034, B1045, B1050, B1059, B1063, B1065;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      848: goto B848;
      886: goto B886;
      894: goto B894;
      900: goto B900;
      912: goto B912;
      917: goto B917;
      922: goto B922;
      927: goto B927;
      949: goto B949;
      959: goto B959;
      964: goto B964;
      971: goto B971;
      978: goto B978;
      980: goto B980;
      986: goto B986;
      994: goto B994;
      1034: goto B1034;
      1045: goto B1045;
      1050: goto B1050;
      1059: goto B1059;
      1063: goto B1063;
      1065: goto B1065;
    else D.Trap('invalid continuation') end;
  B848:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Reserve(2);
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    D.Words[D.Check(Int64(v4)+0)] := 79;
    v6 := D.Pool()+10;
    D.ResultWord(v6);
    D.ResultWord(9);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 886;
    D.Invoke(D.Target(6),1);
    Exit;
  B886:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 894;
    D.Invoke(D.Target(7),2);
    Exit;
  B894:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(917); goto B917 end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 912;
    D.Invoke(D.Target(4),1);
    Exit;
  B912:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B917:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 15;
    begin D.Step(922); goto B922 end;
  B922:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 15;
    begin D.Step(927); goto B927 end;
  B927:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+10)];
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(927); goto B927 end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(922); goto B922 end else begin D.Step(959); goto B959 end;
  B959:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 971;
    D.Invoke(D.Target(7),5);
    Exit;
  B971:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1059); goto B1059 end else begin D.Step(978); goto B978 end;
  B978:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(980); goto B980 end;
  B980:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(1050); goto B1050 end else begin D.Step(986); goto B986 end;
  B986:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1050); goto B1050 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>79) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    if (v5<0) or (v5>13) then D.Trap('range');
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (4 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+12)];
    if (v11<0) or (v11>13) then D.Trap('range');
    D.Words[D.Check(Int64(v9)+(v10))] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := Ord(v13 = 3);
    Inc(D.Words[D.Check(v12)],v14);
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := Ord((Cardinal(v15)<32) and Odd(Cardinal(480) shr (v15 and 31)));
    if v16=0 then begin D.Step(1045); goto B1045 end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v6) - (5));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    begin D.Step(1045); goto B1045 end;
  B1045:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(980); goto B980 end;
  B1050:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 >= 16);
    if v3=0 then begin D.Step(964); goto B964 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 1063;
    D.Invoke(D.Target(7),4);
    Exit;
  B1063:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    PC := 1065;
    D.Enter(4,D.Frame^);
    Exit;
  B1065:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1066;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1066: goto B1066;
    else D.Trap('invalid continuation') end;
  B1066:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v2 and (3);
    v4 := LongInt(Int64(v3) + (5));
    if (v4<0) or (v4>13) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(RolDWord(Cardinal(v6),9 and 31));
    v8 := D.Words[D.Check(D.Frame^+5)];
    if Cardinal(v8)>31 then D.Trap('set element');
    v9 := LongInt(Cardinal(1) shl v8);
    v10 := v7 or (v9);
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1086, B1092, B1096, B1127, B1139, B1146, B1171, B1180, B1189;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1086: goto B1086;
      1092: goto B1092;
      1096: goto B1096;
      1127: goto B1127;
      1139: goto B1139;
      1146: goto B1146;
      1171: goto B1171;
      1180: goto B1180;
      1189: goto B1189;
    else D.Trap('invalid continuation') end;
  B1086:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 8;
    begin D.Step(1092); goto B1092 end;
  B1092:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 8;
    begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>8) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>8) then D.Trap('range');
    v5 := -(1);
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Pool()+16;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) * (9));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    if (v10<0) or (v10>81) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v6,v10)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := Ord(v11 <> 32);
    if v12=0 then begin D.Step(1171); goto B1171 end else begin D.Step(1127); goto B1127 end;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(255) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1146); goto B1146 end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (97));
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>8) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>8) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) + (v12));
    v14 := Ord(v13 > 8);
    v15 := LongInt(Int64(2) * (v14));
    v16 := LongInt(Int64(v10) + (v15));
    D.Words[D.Check(Int64(v3)+(v4))] := v16;
    begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1180); goto B1180 end;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1189); goto B1189 end;
  B1189:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1190, B1197, B1201, B1217, B1223, B1236, B1241, B1250, B1259, B1264;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1190: goto B1190;
      1197: goto B1197;
      1201: goto B1201;
      1217: goto B1217;
      1223: goto B1223;
      1236: goto B1236;
      1241: goto B1241;
      1250: goto B1250;
      1259: goto B1259;
      1264: goto B1264;
    else D.Trap('invalid continuation') end;
  B1190:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 8;
    begin D.Step(1197); goto B1197 end;
  B1197:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 8;
    begin D.Step(1201); goto B1201 end;
  B1201:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>8) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>8) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1241); goto B1241 end else begin D.Step(1217); goto B1217 end;
  B1217:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1223;
    D.Enter(1,D.Frame^);
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (3);
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>63) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := LongInt(Int64(v3) + (v6));
    D.ResultWord(v7);
    PC := 1236;
    D.Enter(10,D.Frame^);
    Exit;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1241;
    D.Enter(2,D.Frame^);
    Exit;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1201); goto B1201 end else begin D.Step(1250); goto B1250 end;
  B1250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1259); goto B1259 end;
  B1259:
    D.ResultWord(13);
    D.ResultWord(4);
    D.ResultWord(20);
    PC := 1264;
    D.Enter(1,D.Frame^);
    Exit;
  B1264:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1265, B1273, B1293, B1295;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1265: goto B1265;
      1273: goto B1273;
      1293: goto B1293;
      1295: goto B1295;
    else D.Trap('invalid continuation') end;
  B1265:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 63;
    begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (3);
    v5 := LongInt(Int64(3) - (v4));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1273); goto B1273 end else begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1295;
    D.Enter(12,D.Frame^);
    Exit;
  B1295:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1296, B1309, B1325, B1331, B1337, B1341, B1343, B1353, B1362;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1296: goto B1296;
      1309: goto B1309;
      1325: goto B1325;
      1331: goto B1331;
      1337: goto B1337;
      1341: goto B1341;
      1343: goto B1343;
      1353: goto B1353;
      1362: goto B1362;
    else D.Trap('invalid continuation') end;
  B1296:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Check(Int64(v6)+16);
    D.ResultWord(16);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 1309;
    D.Enter(2,D.Frame^);
    Exit;
  B1309:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := Ord(v8 < 0);
    if v9<>0 then begin D.ResultWord(1); begin D.Step(1341); goto B1341 end end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1341); goto B1341 end end else begin D.Step(1331); goto B1331 end;
  B1331:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1341); goto B1341 end end else begin D.Step(1337); goto B1337 end;
  B1337:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 8);
    D.ResultWord(v3);
    begin D.Step(1341); goto B1341 end;
  B1341:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1343); goto B1343 end;
  B1343:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v5)],v6);
    begin D.Step(1353); goto B1353 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(16);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1362;
    D.Enter(2,D.Frame^);
    Exit;
  B1362:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1363, B1383, B1384, B1396, B1410, B1415, B1416, B1440;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1363: goto B1363;
      1383: goto B1383;
      1384: goto B1384;
      1396: goto B1396;
      1410: goto B1410;
      1415: goto B1415;
      1416: goto B1416;
      1440: goto B1440;
    else D.Trap('invalid continuation') end;
  B1363:
    D.Reserve(3);
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if (v3<0) or (v3>8) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v3)*9);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v6<0) or (v6>8) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v4)+(v6))];
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(1384); goto B1384 end else begin D.Step(1383); goto B1383 end;
  B1383:
    D.ReturnFrame();
    Exit;
  B1384:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := v4 and (3);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1396); goto B1396 end else begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1416); goto B1416 end else begin D.Step(1415); goto B1415 end;
  B1415:
    D.ReturnFrame();
    Exit;
  B1416:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v5) + (5));
    if Cardinal(v6)>31 then D.Trap('set element');
    v7 := LongInt(Cardinal(1) shl v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (5));
    if Cardinal(v9)>31 then D.Trap('set element');
    v10 := LongInt(Cardinal(1) shl v9);
    v11 := v7 or (v10);
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := D.Check(Int64(v15)+16);
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v16);
    PC := 1440;
    D.Enter(2,D.Frame^);
    Exit;
  B1440:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1441, B1454, B1460, B1465, B1476, B1479, B1482, B1484, B1488, B1490, B1493, B1495, B1499, B1501, B1504, B1506, B1508, B1510, B1514, B1519, B1522, B1529;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1441: goto B1441;
      1454: goto B1454;
      1460: goto B1460;
      1465: goto B1465;
      1476: goto B1476;
      1479: goto B1479;
      1482: goto B1482;
      1484: goto B1484;
      1488: goto B1488;
      1490: goto B1490;
      1493: goto B1493;
      1495: goto B1495;
      1499: goto B1499;
      1501: goto B1501;
      1504: goto B1504;
      1506: goto B1506;
      1508: goto B1508;
      1510: goto B1510;
      1514: goto B1514;
      1519: goto B1519;
      1522: goto B1522;
      1529: goto B1529;
    else D.Trap('invalid continuation') end;
  B1441:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+37;
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.ResultWord(16);
    D.ResultWord(4);
    D.ResultWord(20);
    PC := 1454;
    D.Enter(2,D.Frame^);
    Exit;
  B1454:
    D.Words[D.Check(D.Frame^+5)] := 4;
    D.Words[D.Check(D.Frame^+6)] := 4;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1465;
    D.Invoke(D.Target(2),1);
    Exit;
  B1465:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := LongInt(Int64(v1) - (27));
    v3 := Ord((v2>=0) and (v2<=104));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1476); goto B1476 end;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1479:
    D.Finished^ := True;
    Exit;
  B1482:
    begin D.Step(1460); goto B1460 end;
  B1484:
    v1 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1488;
    D.Enter(15,D.Frame^);
    Exit;
  B1488:
    begin D.Step(1460); goto B1460 end;
  B1490:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1493;
    D.Enter(15,D.Frame^);
    Exit;
  B1493:
    begin D.Step(1460); goto B1460 end;
  B1495:
    v1 := -(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1499;
    D.Enter(15,D.Frame^);
    Exit;
  B1499:
    begin D.Step(1460); goto B1460 end;
  B1501:
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1504;
    D.Enter(15,D.Frame^);
    Exit;
  B1504:
    begin D.Step(1460); goto B1460 end;
  B1506:
    PC := 1508;
    D.Enter(16,D.Frame^);
    Exit;
  B1508:
    begin D.Step(1460); goto B1460 end;
  B1510:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(1522); goto B1522 end;
  B1514:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1522); goto B1522 end;
  B1519:
    v1 := D.Argument();
    begin D.Step(1460); goto B1460 end;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1529;
    D.Enter(2,D.Frame^);
    Exit;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1531, B1554;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1531: goto B1531;
      1554: goto B1554;
    else D.Trap('invalid continuation') end;
  B1531:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>13) then D.Trap('range');
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1554;
    D.Enter(1,D.Frame^);
    Exit;
  B1554:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1555, B1570, B1573, B1576, B1579, B1582, B1585, B1589;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1555: goto B1555;
      1570: goto B1570;
      1573: goto B1573;
      1576: goto B1576;
      1579: goto B1579;
      1582: goto B1582;
      1585: goto B1585;
      1589: goto B1589;
    else D.Trap('invalid continuation') end;
  B1555:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+142;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1570); goto B1570 end;
  B1570:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1573:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1576:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1585:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B1589:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1590, B1617, B1621, B1640, B1644, B1663, B1667, B1686, B1690, B1706;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1590: goto B1590;
      1617: goto B1617;
      1621: goto B1621;
      1640: goto B1640;
      1644: goto B1644;
      1663: goto B1663;
      1667: goto B1667;
      1686: goto B1686;
      1690: goto B1690;
      1706: goto B1706;
    else D.Trap('invalid continuation') end;
  B1590:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) - (1));
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (4 and 31));
    v11 := LongInt(Int64(v6) + (v10));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    if (v13<0) or (v13>15) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    v15 := Ord(v14 = 1);
    if v15=0 then begin D.Step(1621); goto B1621 end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (1));
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    v10 := Ord(v9 = 1);
    if v10=0 then begin D.Step(1644); goto B1644 end else begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 5);
    begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (1));
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := Ord(v9 = 1);
    if v10=0 then begin D.Step(1667); goto B1667 end else begin D.Step(1663); goto B1663 end;
  B1663:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 3);
    begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (1));
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v5)+(v8))];
    v10 := Ord(v9 = 1);
    if v10=0 then begin D.Step(1690); goto B1690 end else begin D.Step(1686); goto B1686 end;
  B1686:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 4);
    begin D.Step(1690); goto B1690 end;
  B1690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>63) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1706;
    D.Enter(19,v10);
    Exit;
  B1706:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1707, B1727, B1731, B1736, B1738, B1753, B1768, B1783, B1788, B1793, B1795, B1800, B1804, B1812, B1816, B1821;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1707: goto B1707;
      1727: goto B1727;
      1731: goto B1731;
      1736: goto B1736;
      1738: goto B1738;
      1753: goto B1753;
      1768: goto B1768;
      1783: goto B1783;
      1788: goto B1788;
      1793: goto B1793;
      1795: goto B1795;
      1800: goto B1800;
      1804: goto B1804;
      1812: goto B1812;
      1816: goto B1816;
      1821: goto B1821;
    else D.Trap('invalid continuation') end;
  B1707:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(5) + (v3));
    if (v4<0) or (v4>13) then D.Trap('range');
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(D.Frame^+7);
    v7 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1727;
    D.Enter(19,D.Frame^);
    Exit;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1731;
    D.Enter(1,D.Frame^);
    Exit;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1736;
    D.Enter(18,D.Frame^);
    Exit;
  B1736:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(1738); goto B1738 end;
  B1738:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := Ord(v6 = 3);
    if v7=0 then begin D.Step(1768); goto B1768 end else begin D.Step(1753); goto B1753 end;
  B1753:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(1788); goto B1788 end else begin D.Step(1783); goto B1783 end;
  B1783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1821); goto B1821 end else begin D.Step(1788); goto B1788 end;
  B1788:
    D.ResultWord(200);
    PC := 1793;
    D.Invoke(D.Target(2),1);
    Exit;
  B1793:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1800); goto B1800 end else begin D.Step(1795); goto B1795 end;
  B1795:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1821); goto B1821 end;
  B1800:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1804;
    D.Enter(1,D.Frame^);
    Exit;
  B1804:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1812;
    D.Enter(20,D.Frame^);
    Exit;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1816;
    D.Enter(1,D.Frame^);
    Exit;
  B1816:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1738); goto B1738 end;
  B1821:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1823, B1832, B1838, B1845, B1851, B1873, B1874, B1882, B1889;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1823: goto B1823;
      1832: goto B1832;
      1838: goto B1838;
      1845: goto B1845;
      1851: goto B1851;
      1873: goto B1873;
      1874: goto B1874;
      1882: goto B1882;
      1889: goto B1889;
    else D.Trap('invalid continuation') end;
  B1823:
    D.Reserve(2);
    v1 := D.Pool()+146;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1832;
    D.Invoke(D.Target(7),2);
    Exit;
  B1832:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1874); goto B1874 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Pool()+149;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1845;
    D.Invoke(D.Target(7),3);
    Exit;
  B1845:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 59;
    begin D.Step(1851); goto B1851 end;
  B1851:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>59) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Pool()+152;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1851); goto B1851 end else begin D.Step(1873); goto B1873 end;
  B1873:
    D.ReturnFrame();
    Exit;
  B1874:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5040);
    PC := 1882;
    D.Invoke(D.Target(7),6);
    Exit;
  B1882:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1889;
    D.Invoke(D.Target(7),8);
    Exit;
  B1889:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1891, B1908, B1923, B1933, B1938, B1944, B1947, B1949, B1950, B1952, B1971, B1975, B1977, B2009, B2011, B2017, B2021, B2023, B2039, B2052, B2057, B2062, B2066, B2073, B2083, B2086, B2089, B2097, B2098, B2102;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1891: goto B1891;
      1908: goto B1908;
      1923: goto B1923;
      1933: goto B1933;
      1938: goto B1938;
      1944: goto B1944;
      1947: goto B1947;
      1949: goto B1949;
      1950: goto B1950;
      1952: goto B1952;
      1971: goto B1971;
      1975: goto B1975;
      1977: goto B1977;
      2009: goto B2009;
      2011: goto B2011;
      2017: goto B2017;
      2021: goto B2021;
      2023: goto B2023;
      2039: goto B2039;
      2052: goto B2052;
      2057: goto B2057;
      2062: goto B2062;
      2066: goto B2066;
      2073: goto B2073;
      2083: goto B2083;
      2086: goto B2086;
      2089: goto B2089;
      2097: goto B2097;
      2098: goto B2098;
      2102: goto B2102;
    else D.Trap('invalid continuation') end;
  B1891:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v5;
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1908;
    D.Invoke(D.Target(4),10);
    Exit;
  B1908:
    v1 := D.Pool()+153;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1923;
    D.Invoke(D.Target(4),1);
    Exit;
  B1923:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+162;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1947); goto B1947 end end else begin D.Step(1933); goto B1933 end;
  B1933:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1947); goto B1947 end end else begin D.Step(1938); goto B1938 end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 59);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1947); goto B1947 end end else begin D.Step(1944); goto B1944 end;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1947); goto B1947 end;
  B1947:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1950); goto B1950 end else begin D.Step(1949); goto B1949 end;
  B1949:
    D.ReturnFrame();
    Exit;
  B1950:
    PC := 1952;
    D.Enter(21,D.Frame^);
    Exit;
  B1952:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>59) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Pool()+163;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1975); goto B1975 end end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 > v3);
    D.ResultWord(v4);
    begin D.Step(1975); goto B1975 end;
  B1975:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2011); goto B2011 end else begin D.Step(1977); goto B1977 end;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v8) + (5));
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v9,v10,16);
    D.Words[D.Check(D.Frame^+10)] := 1;
    v11 := D.Pool()+164;
    v12 := -(1);
    D.ResultWord(v11);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 2009;
    D.Invoke(D.Target(4),1);
    Exit;
  B2009:
    begin D.Step(2086); goto B2086 end;
  B2011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 <= v3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2021); goto B2021 end end else begin D.Step(2017); goto B2017 end;
  B2017:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2086); goto B2086 end else begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Pool()+168;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2039;
    D.Invoke(D.Target(4),1);
    Exit;
  B2039:
    D.Release(2);
    v1 := D.Pool()+175;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2052;
    D.Invoke(D.Target(4),1);
    Exit;
  B2052:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 2057;
    D.Invoke(D.Target(2),1);
    Exit;
  B2057:
    v1 := D.Argument();
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(2073); goto B2073 end else begin D.Step(2062); goto B2062 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 2066;
    D.Enter(12,D.Frame^);
    Exit;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (5));
    D.ForwardWords(v1,v3,16);
    begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Pool()+180;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2083;
    D.Invoke(D.Target(4),1);
    Exit;
  B2083:
    PC := 2086;
    D.Invoke(D.Target(4),7);
    Exit;
  B2086:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2098); goto B2098 end else begin D.Step(2089); goto B2089 end;
  B2089:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5040);
    PC := 2097;
    D.Invoke(D.Target(7),7);
    Exit;
  B2097:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2098); goto B2098 end;
  B2098:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2102;
    D.Invoke(D.Target(7),4);
    Exit;
  B2102:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2104, B2108, B2112, B2118, B2133, B2165, B2167, B2176;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2104: goto B2104;
      2108: goto B2108;
      2112: goto B2112;
      2118: goto B2118;
      2133: goto B2133;
      2165: goto B2165;
      2167: goto B2167;
      2176: goto B2176;
    else D.Trap('invalid continuation') end;
  B2104:
    D.Reserve(2);
    PC := 2108;
    D.Enter(21,D.Frame^);
    Exit;
  B2108:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2112;
    D.Invoke(D.Target(7),4);
    Exit;
  B2112:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 59;
    begin D.Step(2118); goto B2118 end;
  B2118:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>59) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Pool()+181;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(2167); goto B2167 end else begin D.Step(2133); goto B2133 end;
  B2133:
    v1 := D.Pool()+182;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>59) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*21);
    D.Store(v6);
    v7 := D.Words[D.Global(14)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>59) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*21);
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2165;
    D.Invoke(D.Target(4),1);
    Exit;
  B2165:
    D.Release(3);
    begin D.Step(2167); goto B2167 end;
  B2167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2176); goto B2176 end;
  B2176:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2177, B2184, B2186, B2197, B2199, B2203, B2216, B2223, B2229, B2238;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2177: goto B2177;
      2184: goto B2184;
      2186: goto B2186;
      2197: goto B2197;
      2199: goto B2199;
      2203: goto B2203;
      2216: goto B2216;
      2223: goto B2223;
      2229: goto B2229;
      2238: goto B2238;
    else D.Trap('invalid continuation') end;
  B2177:
    D.Reserve(6);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 2184;
    D.Enter(3,D.Frame^);
    Exit;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2186;
    D.Enter(13,D.Frame^);
    Exit;
  B2186:
    v1 := D.Words[D.Global(17)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2197;
    D.Enter(9,D.Frame^);
    Exit;
  B2197:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2199;
    D.Enter(14,D.Frame^);
    Exit;
  B2199:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2203); goto B2203 end;
  B2203:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (2));
    v5 := KronosDivide(v4,3,kdMod);
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Global(17)] := v6;
    D.ReturnFrame();
    Exit;
  B2216:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2223;
    D.Enter(17,D.Frame^);
    Exit;
  B2223:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2186); goto B2186 end else begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2238;
    D.Enter(22,D.Frame^);
    Exit;
  B2238:
    begin D.Step(2186); goto B2186 end;
  end;
  procedure Routine0;
  label B2240, B2251, B2257, B2268, B2271, B2277, B2300, B2304, B2308, B2312, B2316, B2320, B2327, B2331, B2340, B2346, B2357, B2363, B2374, B2380, B2384, B2400, B2416, B2445, B2449, B2454, B2456, B2459, B2465, B2469, B2471, B2474, B2480, B2487, B2489;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2240: goto B2240;
      2251: goto B2251;
      2257: goto B2257;
      2268: goto B2268;
      2271: goto B2271;
      2277: goto B2277;
      2300: goto B2300;
      2304: goto B2304;
      2308: goto B2308;
      2312: goto B2312;
      2316: goto B2316;
      2320: goto B2320;
      2327: goto B2327;
      2331: goto B2331;
      2340: goto B2340;
      2346: goto B2346;
      2357: goto B2357;
      2363: goto B2363;
      2374: goto B2374;
      2380: goto B2380;
      2384: goto B2384;
      2400: goto B2400;
      2416: goto B2416;
      2445: goto B2445;
      2449: goto B2449;
      2454: goto B2454;
      2456: goto B2456;
      2459: goto B2459;
      2465: goto B2465;
      2469: goto B2469;
      2471: goto B2471;
      2474: goto B2474;
      2480: goto B2480;
      2487: goto B2487;
      2489: goto B2489;
    else D.Trap('invalid continuation') end;
  B2240:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2251;
    D.Invoke(D.Target(7),2);
    Exit;
  B2251:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2271); goto B2271 end else begin D.Step(2257); goto B2257 end;
  B2257:
    v1 := D.Pool()+5;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2268;
    D.Invoke(D.Target(4),1);
    Exit;
  B2268:
    D.Finished^ := True;
    Exit;
  B2271:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(9)] := 15;
    begin D.Step(2277); goto B2277 end;
  B2277:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(7)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(8)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Global(7)];
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(7)] := v7;
    v8 := D.Words[D.Global(9)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2277); goto B2277 end else begin D.Step(2300); goto B2300 end;
  B2300:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+32);
    D.ResultWord(v2);
    PC := 2304;
    D.Enter(8,D.Frame^);
    Exit;
  B2304:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    PC := 2308;
    D.Enter(8,D.Frame^);
    Exit;
  B2308:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+96);
    D.ResultWord(v2);
    PC := 2312;
    D.Enter(8,D.Frame^);
    Exit;
  B2312:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+128);
    D.ResultWord(v2);
    PC := 2316;
    D.Enter(8,D.Frame^);
    Exit;
  B2316:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+224);
    D.ResultWord(v2);
    PC := 2320;
    D.Enter(8,D.Frame^);
    Exit;
  B2320:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+192);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+224);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2327;
    D.Enter(5,D.Frame^);
    Exit;
  B2327:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+160);
    D.ResultWord(v2);
    PC := 2331;
    D.Enter(8,D.Frame^);
    Exit;
  B2331:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (256));
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+160);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2340;
    D.Enter(6,D.Frame^);
    Exit;
  B2340:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (352));
    D.ResultWord(v2);
    PC := 2346;
    D.Enter(8,D.Frame^);
    Exit;
  B2346:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (320));
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (352));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2357;
    D.Enter(5,D.Frame^);
    Exit;
  B2357:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (288));
    D.ResultWord(v2);
    PC := 2363;
    D.Enter(8,D.Frame^);
    Exit;
  B2363:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (384));
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (288));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2374;
    D.Enter(6,D.Frame^);
    Exit;
  B2374:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (416));
    D.ResultWord(v2);
    PC := 2380;
    D.Enter(8,D.Frame^);
    Exit;
  B2380:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 2384;
    D.Invoke(D.Target(7),4);
    Exit;
  B2384:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    v2 := D.ExternalWord(D.Target(1),2);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Global(3)] := v3;
    v4 := D.ExternalWord(D.Target(1),2);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(4)] := v5;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 255;
    begin D.Step(2400); goto B2400 end;
  B2400:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2400); goto B2400 end else begin D.Step(2416); goto B2416 end;
  B2416:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+32)] := 0;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+251)] := 1;
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+64)] := 3;
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v4)+65)] := 5;
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+86)] := 8;
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v6)+62)] := 7;
    v7 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v7)+60)] := 6;
    PC := 2445;
    D.Enter(11,D.Frame^);
    Exit;
  B2445:
    D.ResultWord(0);
    PC := 2449;
    D.Invoke(D.Target(1),1);
    Exit;
  B2449:
    v1 := D.Global(17);
    D.ResultWord(v1);
    PC := 2454;
    D.Invoke(D.Target(9),7);
    Exit;
  B2454:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2459); goto B2459 end else begin D.Step(2456); goto B2456 end;
  B2456:
    D.Words[D.Global(17)] := 1;
    begin D.Step(2459); goto B2459 end;
  B2459:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 < 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2469); goto B2469 end end else begin D.Step(2465); goto B2465 end;
  B2465:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 > 3);
    D.ResultWord(v2);
    begin D.Step(2469); goto B2469 end;
  B2469:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2474); goto B2474 end else begin D.Step(2471); goto B2471 end;
  B2471:
    D.Words[D.Global(17)] := 1;
    begin D.Step(2474); goto B2474 end;
  B2474:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 2480;
    D.Invoke(D.Target(4),10);
    Exit;
  B2480:
    v1 := D.Words[D.Global(16)];
    v2 := D.Pool()+192;
    D.ForwardWords(v1,v2,2);
    begin D.Step(2487); goto B2487 end;
  B2487:
    PC := 2489;
    D.Enter(24,D.Frame^);
    Exit;
  B2489:
    begin D.Step(2487); goto B2487 end;
  end;
begin
  case PC of
    100..205: Routine1;
    206..422: Routine2;
    423..517: Routine3;
    518..560: Routine4;
    561..654: Routine5;
    655..700: Routine6;
    701..786: Routine7;
    787..847: Routine8;
    848..1065: Routine9;
    1066..1066: Routine10;
    1086..1189: Routine11;
    1190..1264: Routine12;
    1265..1295: Routine13;
    1296..1362: Routine15;
    1363..1440: Routine16;
    1441..1529: Routine14;
    1531..1554: Routine18;
    1555..1589: Routine19;
    1590..1706: Routine20;
    1707..1821: Routine17;
    1823..1889: Routine21;
    1891..2102: Routine22;
    2104..2176: Routine23;
    2177..2238: Routine24;
    2240..2489: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
