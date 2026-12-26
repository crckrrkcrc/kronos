unit ExAot699_r2;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/r2.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init699(var Image: TCodeModule);
procedure Run699(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init699(var Image: TCodeModule);
  const DataBytes: array[0..939] of Byte = (
    114,50,0,0,46,114,111,98,111,116,46,112,105,99,116,0,77,105,115,115,105,110,103,32,46,114,111,98,111,116,46,112,
    105,99,116,0,46,114,111,98,111,116,46,37,100,0,0,0,77,105,115,115,105,110,103,32,37,115,0,0,32,32,32,32,
    55,32,32,32,32,32,32,32,51,49,53,32,32,32,32,32,32,50,54,52,32,32,32,32,51,49,32,48,32,49,53,32,
    100,50,98,48,32,48,98,52,102,32,99,97,32,48,32,97,101,32,32,32,32,50,54,52,32,32,32,32,32,32,99,97,
    101,32,32,32,32,32,32,32,103,32,32,32,32,0,0,0,127,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,186,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,170,6,0,0,174,6,0,0,108,6,0,0,178,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,166,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,108,6,0,0,
    108,6,0,0,132,6,0,0,139,6,0,0,152,6,0,0,145,6,0,0,158,6,0,0,162,6,0,0,239,6,0,0,
    245,6,0,0,248,6,0,0,242,6,0,0,46,114,50,46,98,101,115,116,0,0,0,0,46,114,50,46,98,101,115,116,
    0,0,0,0,0,0,0,0,76,101,118,101,108,32,37,50,100,58,32,89,111,117,114,32,114,101,115,117,108,116,32,37,
    52,100,32,115,116,101,112,115,46,32,0,0,0,0,0,0,0,0,0,0,32,45,32,67,104,97,109,112,105,111,110,33,
    0,0,0,0,32,67,104,97,109,112,105,111,110,32,37,56,115,44,32,37,52,100,32,115,116,101,112,115,46,32,0,0,
    83,104,111,119,32,112,114,111,103,114,97,109,63,32,91,121,47,110,93,0,92,114,0,0,0,0,0,0,76,101,118,101,
    108,32,37,50,100,58,32,67,104,97,109,112,105,111,110,32,37,56,115,44,32,37,52,100,32,115,116,101,112,115,92,110,
    0,0,0,0,80,108,97,121,101,114,0,0,239,9,0,0,112,0,0,0,218,0,0,0,179,1,0,0,34,2,0,0,
    77,2,0,0,171,2,0,0,217,2,0,0,47,3,0,0,108,3,0,0,70,4,0,0,102,4,0,0,206,4,0,0,
    27,5,0,0,37,5,0,0,83,6,0,0,75,5,0,0,148,5,0,0,197,5,0,0,32,6,0,0,2,8,0,0,
    197,6,0,0,221,6,0,0,0,7,0,0,90,8,0,0,158,8,0,0,103,9,0,0,176,9,0,0,16,0,0,0,
    4,0,0,0,14,0,0,0,86,4,0,0,13,0,0,0,81,0,0,0,10,0,0,0,0,1,0,0,5,0,0,0,
    0,2,0,0,2,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'r2'; Path := Name+'.pas';
    Pool := 195; Procs := 28; Code := Procs;
    Multi := 6; Extra := 2219;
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

procedure Run699(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B112, B140, B193, B205, B217;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      112: goto B112;
      140: goto B140;
      193: goto B193;
      205: goto B205;
      217: goto B217;
    else D.Trap('invalid continuation') end;
  B112:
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
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := LongInt(Cardinal(v9) shl (5 and 31));
    v11 := LongInt(Int64(v8) + (v10));
    D.ForwardWords(v7,v11,32);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(140); goto B140 end;
  B140:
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
    if v23=0 then begin D.Step(140); goto B140 end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(16);
    PC := 205;
    D.Invoke(D.Target(1),5);
    Exit;
  B205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(16);
    PC := 217;
    D.Invoke(D.Target(1),5);
    Exit;
  B217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B218, B238, B243, B247, B306, B315, B323, B410, B422, B434;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      218: goto B218;
      238: goto B238;
      243: goto B243;
      247: goto B247;
      306: goto B306;
      315: goto B315;
      323: goto B323;
      410: goto B410;
      422: goto B422;
      434: goto B434;
    else D.Trap('invalid continuation') end;
  B218:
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
    D.Words[D.Check(D.Frame^+11)] := 15;
    begin D.Step(238); goto B238 end;
  B238:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(306); goto B306 end else begin D.Step(243); goto B243 end;
  B243:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 15;
    begin D.Step(247); goto B247 end;
  B247:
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
    if (v9<0) or (v9>15) then D.Trap('range');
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
    if (v22<0) or (v22>15) then D.Trap('range');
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
    if v31=0 then begin D.Step(247); goto B247 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(238); goto B238 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 15;
    begin D.Step(323); goto B323 end;
  B323:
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
    if v39=0 then begin D.Step(323); goto B323 end else begin D.Step(410); goto B410 end;
  B410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(16);
    PC := 422;
    D.Invoke(D.Target(1),5);
    Exit;
  B422:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(16);
    PC := 434;
    D.Invoke(D.Target(1),5);
    Exit;
  B434:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B435, B446, B462, B468, B490, B496, B518, B530, B542, B545;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      435: goto B435;
      446: goto B446;
      462: goto B462;
      468: goto B468;
      490: goto B490;
      496: goto B496;
      518: goto B518;
      530: goto B530;
      542: goto B542;
      545: goto B545;
    else D.Trap('invalid continuation') end;
  B435:
    D.Reserve(3);
    v1 := D.Reserve(25);
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 24;
    begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(446); goto B446 end else begin D.Step(462); goto B462 end;
  B462:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 299;
    begin D.Step(468); goto B468 end;
  B468:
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
    if v8=0 then begin D.Step(468); goto B468 end else begin D.Step(490); goto B490 end;
  B490:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 299;
    begin D.Step(496); goto B496 end;
  B496:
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
    if v8=0 then begin D.Step(496); goto B496 end else begin D.Step(518); goto B518 end;
  B518:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(800);
    D.ResultWord(300);
    PC := 530;
    D.Invoke(D.Target(1),5);
    Exit;
  B530:
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(800);
    D.ResultWord(300);
    PC := 542;
    D.Invoke(D.Target(1),5);
    Exit;
  B542:
    PC := 545;
    D.Invoke(D.Target(1),6);
    Exit;
  B545:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B546, B552, B556, B570, B579, B588;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      546: goto B546;
      552: goto B552;
      556: goto B556;
      570: goto B570;
      579: goto B579;
      588: goto B588;
    else D.Trap('invalid continuation') end;
  B546:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 15;
    begin D.Step(552); goto B552 end;
  B552:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(556); goto B556 end;
  B556:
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
    PC := 570;
    D.Enter(1,D.Frame^);
    Exit;
  B570:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(556); goto B556 end else begin D.Step(579); goto B579 end;
  B579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(552); goto B552 end else begin D.Step(588); goto B588 end;
  B588:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B589, B597, B616, B625, B638, B649, B664, B673, B682;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      589: goto B589;
      597: goto B597;
      616: goto B616;
      625: goto B625;
      638: goto B638;
      649: goto B649;
      664: goto B664;
      673: goto B673;
      682: goto B682;
    else D.Trap('invalid continuation') end;
  B589:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(597); goto B597 end;
  B597:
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
    begin D.Step(616); goto B616 end;
  B616:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v4) shr (v1 and 31)));
    if v5=0 then begin D.Step(638); goto B638 end else begin D.Step(625); goto B625 end;
  B625:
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
    begin D.Step(638); goto B638 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+16);
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v5) shr (v1 and 31)));
    if v6=0 then begin D.Step(664); goto B664 end else begin D.Step(649); goto B649 end;
  B649:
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
    begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(616); goto B616 end else begin D.Step(673); goto B673 end;
  B673:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(597); goto B597 end else begin D.Step(682); goto B682 end;
  B682:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B683, B691, B728;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      683: goto B683;
      691: goto B691;
      728: goto B728;
    else D.Trap('invalid continuation') end;
  B683:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 15;
    begin D.Step(691); goto B691 end;
  B691:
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
    if v18=0 then begin D.Step(691); goto B691 end else begin D.Step(728); goto B728 end;
  B728:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B729, B738, B744, B751, B761, B769, B779, B787, B797, B809, B814;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      729: goto B729;
      738: goto B738;
      744: goto B744;
      751: goto B751;
      761: goto B761;
      769: goto B769;
      779: goto B779;
      787: goto B787;
      797: goto B797;
      809: goto B809;
      814: goto B814;
    else D.Trap('invalid continuation') end;
  B729:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(738); goto B738 end;
  B738:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 32);
    if v2=0 then begin D.Step(814); goto B814 end else begin D.Step(744); goto B744 end;
  B744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(814); goto B814 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(769); goto B769 end else begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(809); goto B809 end;
  B769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 58);
    if v5=0 then begin D.Step(787); goto B787 end else begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(809); goto B809 end;
  B787:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 42);
    if v5=0 then begin D.Step(809); goto B809 end else begin D.Step(797); goto B797 end;
  B797:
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
    begin D.Step(809); goto B809 end;
  B809:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(738); goto B738 end;
  B814:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B815, B822, B829, B838, B842, B858, B865, B875;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      815: goto B815;
      822: goto B822;
      829: goto B829;
      838: goto B838;
      842: goto B842;
      858: goto B858;
      865: goto B865;
      875: goto B875;
    else D.Trap('invalid continuation') end;
  B815:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 829;
    D.Invoke(D.Target(7),5);
    Exit;
  B829:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 45);
    if v4=0 then begin D.Step(822); goto B822 end else begin D.Step(838); goto B838 end;
  B838:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 15;
    begin D.Step(842); goto B842 end;
  B842:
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
    PC := 858;
    D.Enter(7,D.Frame^);
    Exit;
  B858:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 865;
    D.Invoke(D.Target(7),5);
    Exit;
  B865:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(842); goto B842 end else begin D.Step(875); goto B875 end;
  B875:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B876, B914, B922, B928, B940, B945, B950, B955, B977, B987, B992, B999, B1006, B1008, B1014, B1022, B1062, B1073, B1078, B1087, B1091, B1093;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      876: goto B876;
      914: goto B914;
      922: goto B922;
      928: goto B928;
      940: goto B940;
      945: goto B945;
      950: goto B950;
      955: goto B955;
      977: goto B977;
      987: goto B987;
      992: goto B992;
      999: goto B999;
      1006: goto B1006;
      1008: goto B1008;
      1014: goto B1014;
      1022: goto B1022;
      1062: goto B1062;
      1073: goto B1073;
      1078: goto B1078;
      1087: goto B1087;
      1091: goto B1091;
      1093: goto B1093;
    else D.Trap('invalid continuation') end;
  B876:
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
    v6 := D.Pool()+9;
    D.ResultWord(v6);
    D.ResultWord(9);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 914;
    D.Invoke(D.Target(6),1);
    Exit;
  B914:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 922;
    D.Invoke(D.Target(7),2);
    Exit;
  B922:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(945); goto B945 end else begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Pool()+12;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 940;
    D.Invoke(D.Target(4),1);
    Exit;
  B940:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B945:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 15;
    begin D.Step(950); goto B950 end;
  B950:
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 15;
    begin D.Step(955); goto B955 end;
  B955:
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
    if v9=0 then begin D.Step(955); goto B955 end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(950); goto B950 end else begin D.Step(987); goto B987 end;
  B987:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 999;
    D.Invoke(D.Target(7),5);
    Exit;
  B999:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1006); goto B1006 end;
  B1006:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1014); goto B1014 end;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>79) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := LongInt(Cardinal(v7) shl (4 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+10)];
    if (v10<0) or (v10>15) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+12)];
    if (v11<0) or (v11>15) then D.Trap('range');
    D.Words[D.Check(Int64(v9)+(v10))] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+12)];
    v14 := Ord(v13 = 3);
    Inc(D.Words[D.Check(v12)],v14);
    v15 := D.Words[D.Check(D.Frame^+12)];
    v16 := Ord((Cardinal(v15)<32) and Odd(Cardinal(480) shr (v15 and 31)));
    if v16=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1062); goto B1062 end;
  B1062:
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
    begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1008); goto B1008 end;
  B1078:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 >= 16);
    if v3=0 then begin D.Step(992); goto B992 end else begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 1091;
    D.Invoke(D.Target(7),4);
    Exit;
  B1091:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    PC := 1093;
    D.Enter(4,D.Frame^);
    Exit;
  B1093:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1094, B1103, B1109, B1111;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1094: goto B1094;
      1103: goto B1103;
      1109: goto B1109;
      1111: goto B1111;
    else D.Trap('invalid continuation') end;
  B1094:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((Cardinal(2)<32) and Odd(Cardinal(v3) shr (2 and 31)));
    if v4=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1103); goto B1103 end;
  B1103:
    D.Words[D.Check(D.Frame^+6)] := 16384;
    begin D.Step(1111); goto B1111 end;
  B1109:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1111); goto B1111 end;
  B1111:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(RolDWord(Cardinal(v3),9 and 31));
    v5 := v1 or (v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 and (3);
    v8 := LongInt(Int64(v7) + (5));
    if Cardinal(v8)>31 then D.Trap('set element');
    v9 := LongInt(Cardinal(1) shl v8);
    v10 := v5 or (v9);
    D.ResultWord(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1126, B1132, B1136, B1167, B1179, B1186, B1211, B1220, B1229;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1126: goto B1126;
      1132: goto B1132;
      1136: goto B1136;
      1167: goto B1167;
      1179: goto B1179;
      1186: goto B1186;
      1211: goto B1211;
      1220: goto B1220;
      1229: goto B1229;
    else D.Trap('invalid continuation') end;
  B1126:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 8;
    begin D.Step(1132); goto B1132 end;
  B1132:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 8;
    begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>8) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>8) then D.Trap('range');
    v5 := -(1);
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Pool()+15;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) * (9));
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    if (v10<0) or (v10>81) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v6,v10)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := Ord(v11 <> 32);
    if v12=0 then begin D.Step(1211); goto B1211 end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(255) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1186); goto B1186 end else begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (97));
    v3 := LongInt(Int64(v2) + (8));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1186); goto B1186 end;
  B1186:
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
    begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1220); goto B1220 end;
  B1220:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1229); goto B1229 end;
  B1229:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1230, B1238, B1242, B1258, B1266, B1274, B1281, B1290, B1299, B1306;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1230: goto B1230;
      1238: goto B1238;
      1242: goto B1242;
      1258: goto B1258;
      1266: goto B1266;
      1274: goto B1274;
      1281: goto B1281;
      1290: goto B1290;
      1299: goto B1299;
      1306: goto B1306;
    else D.Trap('invalid continuation') end;
  B1230:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 8;
    begin D.Step(1238); goto B1238 end;
  B1238:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 8;
    begin D.Step(1242); goto B1242 end;
  B1242:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>8) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*9);
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>8) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1281); goto B1281 end else begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1266;
    D.Enter(1,D.Frame^);
    Exit;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1274;
    D.Enter(10,D.Frame^);
    Exit;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1281;
    D.Enter(2,D.Frame^);
    Exit;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(4) + (v1));
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(20);
    PC := 1306;
    D.Enter(1,D.Frame^);
    Exit;
  B1306:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1307, B1311, B1316;
  var v1, v2: LongInt;
  begin
    case PC of
      1307: goto B1307;
      1311: goto B1311;
      1316: goto B1316;
    else D.Trap('invalid continuation') end;
  B1307:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1311;
    D.Enter(12,D.Frame^);
    Exit;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    D.ResultWord(9);
    PC := 1316;
    D.Enter(12,D.Frame^);
    Exit;
  B1316:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1317, B1325, B1345, B1354;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1317: goto B1317;
      1325: goto B1325;
      1345: goto B1345;
      1354: goto B1354;
    else D.Trap('invalid continuation') end;
  B1317:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 63;
    begin D.Step(1325); goto B1325 end;
  B1325:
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
    if v9=0 then begin D.Step(1325); goto B1325 end else begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(Int64(v1)+16);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v2,v3,16);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 1354;
    D.Enter(13,D.Frame^);
    Exit;
  B1354:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1355, B1371, B1387, B1393, B1399, B1403, B1405, B1415, B1427;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1355: goto B1355;
      1371: goto B1371;
      1387: goto B1387;
      1393: goto B1393;
      1399: goto B1399;
      1403: goto B1403;
      1405: goto B1405;
      1415: goto B1415;
      1427: goto B1427;
    else D.Trap('invalid continuation') end;
  B1355:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Check(Int64(v9)+16);
    D.ResultWord(16);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 1371;
    D.Enter(2,D.Frame^);
    Exit;
  B1371:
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
    if v9<>0 then begin D.ResultWord(1); begin D.Step(1403); goto B1403 end end else begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1403); goto B1403 end end else begin D.Step(1393); goto B1393 end;
  B1393:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 > 8);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1403); goto B1403 end end else begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 > 8);
    D.ResultWord(v3);
    begin D.Step(1403); goto B1403 end;
  B1403:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1405); goto B1405 end;
  B1405:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v5)],v6);
    begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Check(Int64(v7)+16);
    D.ResultWord(16);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1427;
    D.Enter(2,D.Frame^);
    Exit;
  B1427:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1428, B1440, B1446, B1455, B1464, B1476;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1428: goto B1428;
      1440: goto B1440;
      1446: goto B1446;
      1455: goto B1455;
      1464: goto B1464;
      1476: goto B1476;
    else D.Trap('invalid continuation') end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Check(Int64(v7)+16);
    D.ResultWord(16);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1440;
    D.Enter(2,D.Frame^);
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(1455); goto B1455 end else begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    begin D.Step(1464); goto B1464 end;
  B1455:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Check(Int64(v3)+16);
    D.Words[D.Check(Int64(v1)+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+7)] := 9;
    begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Check(Int64(v7)+16);
    D.ResultWord(16);
    D.ResultWord(v5);
    D.ResultWord(v8);
    PC := 1476;
    D.Enter(2,D.Frame^);
    Exit;
  B1476:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1477, B1497, B1498, B1510, B1524, B1529, B1530, B1567;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1477: goto B1477;
      1497: goto B1497;
      1498: goto B1498;
      1510: goto B1510;
      1524: goto B1524;
      1529: goto B1529;
      1530: goto B1530;
      1567: goto B1567;
    else D.Trap('invalid continuation') end;
  B1477:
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
    if v8=0 then begin D.Step(1498); goto B1498 end else begin D.Step(1497); goto B1497 end;
  B1497:
    D.ReturnFrame();
    Exit;
  B1498:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    v5 := v4 and (3);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+6)] := v5;
    begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (3);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(1510); goto B1510 end else begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1530); goto B1530 end else begin D.Step(1529); goto B1529 end;
  B1529:
    D.ReturnFrame();
    Exit;
  B1530:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>63) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) - (v10));
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v12) + (5));
    if Cardinal(v13)>31 then D.Trap('set element');
    v14 := LongInt(Cardinal(1) shl v13);
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v15) + (5));
    if Cardinal(v16)>31 then D.Trap('set element');
    v17 := LongInt(Cardinal(1) shl v16);
    v18 := v14 or (v17);
    v19 := D.Words[D.Check(D.Frame^)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^)];
    v25 := D.Words[D.Check(Int64(v24)+6)];
    v26 := D.Check(Int64(v25)+16);
    D.ResultWord(v18);
    D.ResultWord(v23);
    D.ResultWord(v26);
    PC := 1567;
    D.Enter(2,D.Frame^);
    Exit;
  B1567:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1568, B1588, B1589, B1618;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1568: goto B1568;
      1588: goto B1588;
      1589: goto B1589;
      1618: goto B1618;
    else D.Trap('invalid continuation') end;
  B1568:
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
    if v8=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1588); goto B1588 end;
  B1588:
    D.ReturnFrame();
    Exit;
  B1589:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>63) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>63) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := v7 xor (4);
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^)];
    v15 := D.Words[D.Check(Int64(v14)+6)];
    v16 := D.Check(Int64(v15)+16);
    D.ResultWord(16384);
    D.ResultWord(v13);
    D.ResultWord(v16);
    PC := 1618;
    D.Enter(2,D.Frame^);
    Exit;
  B1618:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1619, B1634, B1644, B1649, B1660, B1663, B1666, B1668, B1673, B1675, B1679, B1681, B1686, B1688, B1692, B1694, B1696, B1698, B1700, B1702, B1704, B1706, B1708, B1710, B1714, B1719, B1722, B1731;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1619: goto B1619;
      1634: goto B1634;
      1644: goto B1644;
      1649: goto B1649;
      1660: goto B1660;
      1663: goto B1663;
      1666: goto B1666;
      1668: goto B1668;
      1673: goto B1673;
      1675: goto B1675;
      1679: goto B1679;
      1681: goto B1681;
      1686: goto B1686;
      1688: goto B1688;
      1692: goto B1692;
      1694: goto B1694;
      1696: goto B1696;
      1698: goto B1698;
      1700: goto B1700;
      1702: goto B1702;
      1704: goto B1704;
      1706: goto B1706;
      1708: goto B1708;
      1710: goto B1710;
      1714: goto B1714;
      1719: goto B1719;
      1722: goto B1722;
      1731: goto B1731;
    else D.Trap('invalid continuation') end;
  B1619:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+36;
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.ResultWord(16);
    D.ResultWord(4);
    D.ResultWord(20);
    PC := 1634;
    D.Enter(2,D.Frame^);
    Exit;
  B1634:
    D.Words[D.Check(D.Frame^+5)] := 4;
    D.Words[D.Check(D.Frame^+6)] := 4;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1649;
    D.Invoke(D.Target(2),1);
    Exit;
  B1649:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := LongInt(Int64(v1) - (27));
    v3 := Ord((v2>=0) and (v2<=106));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1719); goto B1719 end else begin D.Step(1660); goto B1660 end;
  B1660:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1663:
    D.Finished^ := True;
    Exit;
  B1666:
    begin D.Step(1644); goto B1644 end;
  B1668:
    v1 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1673;
    D.Enter(16,D.Frame^);
    Exit;
  B1673:
    begin D.Step(1644); goto B1644 end;
  B1675:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1679;
    D.Enter(16,D.Frame^);
    Exit;
  B1679:
    begin D.Step(1644); goto B1644 end;
  B1681:
    v1 := -(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1686;
    D.Enter(16,D.Frame^);
    Exit;
  B1686:
    begin D.Step(1644); goto B1644 end;
  B1688:
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1692;
    D.Enter(16,D.Frame^);
    Exit;
  B1692:
    begin D.Step(1644); goto B1644 end;
  B1694:
    PC := 1696;
    D.Enter(17,D.Frame^);
    Exit;
  B1696:
    begin D.Step(1644); goto B1644 end;
  B1698:
    PC := 1700;
    D.Enter(17,D.Frame^);
    Exit;
  B1700:
    begin D.Step(1644); goto B1644 end;
  B1702:
    PC := 1704;
    D.Enter(18,D.Frame^);
    Exit;
  B1704:
    begin D.Step(1644); goto B1644 end;
  B1706:
    PC := 1708;
    D.Enter(19,D.Frame^);
    Exit;
  B1708:
    begin D.Step(1644); goto B1644 end;
  B1710:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(1722); goto B1722 end;
  B1714:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1722); goto B1722 end;
  B1719:
    v1 := D.Argument();
    begin D.Step(1644); goto B1644 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(Int64(v4)+16);
    D.ResultWord(16);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1731;
    D.Enter(2,D.Frame^);
    Exit;
  B1731:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1733, B1756;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1733: goto B1733;
      1756: goto B1756;
    else D.Trap('invalid continuation') end;
  B1733:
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
    if (v9<0) or (v9>15) then D.Trap('range');
    D.Words[D.Check(Int64(v7)+(v8))] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1756;
    D.Enter(1,D.Frame^);
    Exit;
  B1756:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1757, B1772, B1775, B1778, B1781, B1784, B1787, B1791;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1757: goto B1757;
      1772: goto B1772;
      1775: goto B1775;
      1778: goto B1778;
      1781: goto B1781;
      1784: goto B1784;
      1787: goto B1787;
      1791: goto B1791;
    else D.Trap('invalid continuation') end;
  B1757:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+143;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1787); goto B1787 end else begin D.Step(1772); goto B1772 end;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1784:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1787:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B1791:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1792, B1800, B1806, B1807, B1845, B1849, B1868, B1872, B1891, B1895, B1914, B1918, B1939, B1946, B1953, B1968, B1980, B1985, B1991, B1998, B2002, B2006, B2008, B2014, B2031, B2049;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1792: goto B1792;
      1800: goto B1800;
      1806: goto B1806;
      1807: goto B1807;
      1845: goto B1845;
      1849: goto B1849;
      1868: goto B1868;
      1872: goto B1872;
      1891: goto B1891;
      1895: goto B1895;
      1914: goto B1914;
      1918: goto B1918;
      1939: goto B1939;
      1946: goto B1946;
      1953: goto B1953;
      1968: goto B1968;
      1980: goto B1980;
      1985: goto B1985;
      1991: goto B1991;
      1998: goto B1998;
      2002: goto B2002;
      2006: goto B2006;
      2008: goto B2008;
      2014: goto B2014;
      2031: goto B2031;
      2049: goto B2049;
    else D.Trap('invalid continuation') end;
  B1792:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1807); goto B1807 end else begin D.Step(1800); goto B1800 end;
  B1800:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1807); goto B1807 end else begin D.Step(1806); goto B1806 end;
  B1806:
    D.ReturnFrame();
    Exit;
  B1807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if (v5<0) or (v5>15) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (4 and 31));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    if (v9<0) or (v9>15) then D.Trap('range');
    v10 := D.Words[D.Check(Int64(v7)+(v9))];
    if (v10<0) or (v10>15) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) - (1));
    if (v14<0) or (v14>15) then D.Trap('range');
    v15 := LongInt(Cardinal(v14) shl (4 and 31));
    v16 := LongInt(Int64(v11) + (v15));
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    if (v18<0) or (v18>15) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v16)+(v18))];
    v20 := Ord(v19 = 1);
    if v20=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1845); goto B1845 end;
  B1845:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 2);
    begin D.Step(1849); goto B1849 end;
  B1849:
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
    if v10=0 then begin D.Step(1872); goto B1872 end else begin D.Step(1868); goto B1868 end;
  B1868:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 5);
    begin D.Step(1872); goto B1872 end;
  B1872:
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
    if v10=0 then begin D.Step(1895); goto B1895 end else begin D.Step(1891); goto B1891 end;
  B1891:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 3);
    begin D.Step(1895); goto B1895 end;
  B1895:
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
    if v10=0 then begin D.Step(1918); goto B1918 end else begin D.Step(1914); goto B1914 end;
  B1914:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 4);
    begin D.Step(1918); goto B1918 end;
  B1918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := LongInt(Cardinal(v4) shl (4 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    if (v7<0) or (v7>63) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v6,v7)];
    D.Words[D.Check(Int64(v1)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10 >= 4);
    if v11=0 then begin D.Step(1985); goto B1985 end else begin D.Step(1939); goto B1939 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1968); goto B1968 end else begin D.Step(1946); goto B1946 end;
  B1946:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1985); goto B1985 end else begin D.Step(1953); goto B1953 end;
  B1953:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and (3);
    D.Words[D.Check(Int64(v1)+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+10)] := v9;
    begin D.Step(1985); goto B1985 end;
  B1968:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := -(2);
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1980;
    D.Enter(21,v7);
    Exit;
  B1980:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (4));
    Inc(D.Words[D.Check(v2)],1);
    D.ReturnFrame();
    Exit;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1991;
    D.Enter(1,D.Frame^);
    Exit;
  B1991:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1998;
    D.Enter(22,v5);
    Exit;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2006); goto B2006 end else begin D.Step(2002); goto B2002 end;
  B2002:
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(2008); goto B2008 end;
  B2006:
    D.Words[D.Check(D.Frame^+9)] := 15;
    begin D.Step(2008); goto B2008 end;
  B2008:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 2014;
    D.Enter(1,D.Frame^);
    Exit;
  B2014:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>15) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v5)+(v7))];
    v9 := Ord(v8 = 3);
    if v9=0 then begin D.Step(2049); goto B2049 end else begin D.Step(2031); goto B2031 end;
  B2031:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Cardinal(v3) shl (4 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    if (v7<0) or (v7>15) then D.Trap('range');
    D.Words[D.Check(Int64(v5)+(v7))] := 0;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (4));
    Dec(D.Words[D.Check(v9)],1);
    begin D.Step(2049); goto B2049 end;
  B2049:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2050, B2073, B2077, B2082, B2084, B2089, B2091, B2096, B2105, B2114, B2122, B2127, B2131, B2136;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2050: goto B2050;
      2073: goto B2073;
      2077: goto B2077;
      2082: goto B2082;
      2084: goto B2084;
      2089: goto B2089;
      2091: goto B2091;
      2096: goto B2096;
      2105: goto B2105;
      2114: goto B2114;
      2122: goto B2122;
      2127: goto B2127;
      2131: goto B2131;
      2136: goto B2136;
    else D.Trap('invalid continuation') end;
  B2050:
    D.SaveValues();
    D.Reserve(6);
    v1 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(5) + (v4));
    if (v5<0) or (v5>15) then D.Trap('range');
    D.Words[D.Check(D.Frame^+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(D.Frame^+7);
    v8 := D.Check(D.Frame^+6);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2073;
    D.Enter(22,D.Frame^);
    Exit;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2077;
    D.Enter(1,D.Frame^);
    Exit;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2082;
    D.Enter(21,D.Frame^);
    Exit;
  B2082:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(2084); goto B2084 end;
  B2084:
    D.ResultWord(100);
    PC := 2089;
    D.Invoke(D.Target(2),1);
    Exit;
  B2089:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2096); goto B2096 end else begin D.Step(2091); goto B2091 end;
  B2091:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(2136); goto B2136 end;
  B2096:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2105;
    D.Enter(23,D.Frame^);
    Exit;
  B2105:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2114;
    D.Enter(23,D.Frame^);
    Exit;
  B2114:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2122); goto B2122 end;
  B2122:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2127); goto B2127 end;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2131); goto B2131 end;
  B2131:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2136); goto B2136 end;
  B2136:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2138, B2147, B2153, B2160, B2166, B2188, B2189, B2197, B2204;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2138: goto B2138;
      2147: goto B2147;
      2153: goto B2153;
      2160: goto B2160;
      2166: goto B2166;
      2188: goto B2188;
      2189: goto B2189;
      2197: goto B2197;
      2204: goto B2204;
    else D.Trap('invalid continuation') end;
  B2138:
    D.Reserve(2);
    v1 := D.Pool()+147;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2147;
    D.Invoke(D.Target(7),2);
    Exit;
  B2147:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2189); goto B2189 end else begin D.Step(2153); goto B2153 end;
  B2153:
    v1 := D.Pool()+150;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2160;
    D.Invoke(D.Target(7),3);
    Exit;
  B2160:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 29;
    begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>29) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*37);
    v4 := D.Pool()+153;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2188); goto B2188 end;
  B2188:
    D.ReturnFrame();
    Exit;
  B2189:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4440);
    PC := 2197;
    D.Invoke(D.Target(7),6);
    Exit;
  B2197:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2204;
    D.Invoke(D.Target(7),8);
    Exit;
  B2204:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2206, B2223, B2238, B2248, B2253, B2259, B2262, B2264, B2265, B2267, B2286, B2290, B2292, B2324, B2326, B2342, B2355, B2360, B2365, B2369, B2376, B2386, B2389, B2392, B2400, B2401, B2405;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2206: goto B2206;
      2223: goto B2223;
      2238: goto B2238;
      2248: goto B2248;
      2253: goto B2253;
      2259: goto B2259;
      2262: goto B2262;
      2264: goto B2264;
      2265: goto B2265;
      2267: goto B2267;
      2286: goto B2286;
      2290: goto B2290;
      2292: goto B2292;
      2324: goto B2324;
      2326: goto B2326;
      2342: goto B2342;
      2355: goto B2355;
      2360: goto B2360;
      2365: goto B2365;
      2369: goto B2369;
      2376: goto B2376;
      2386: goto B2386;
      2389: goto B2389;
      2392: goto B2392;
      2400: goto B2400;
      2401: goto B2401;
      2405: goto B2405;
    else D.Trap('invalid continuation') end;
  B2206:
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
    PC := 2223;
    D.Invoke(D.Target(4),10);
    Exit;
  B2223:
    v1 := D.Pool()+154;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2238;
    D.Invoke(D.Target(4),1);
    Exit;
  B2238:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Pool()+163;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2262); goto B2262 end end else begin D.Step(2248); goto B2248 end;
  B2248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2262); goto B2262 end end else begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 29);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2262); goto B2262 end end else begin D.Step(2259); goto B2259 end;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(2262); goto B2262 end;
  B2262:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2264); goto B2264 end;
  B2264:
    D.ReturnFrame();
    Exit;
  B2265:
    PC := 2267;
    D.Enter(24,D.Frame^);
    Exit;
  B2267:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>29) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*37);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Pool()+164;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(2290); goto B2290 end end else begin D.Step(2286); goto B2286 end;
  B2286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(2290); goto B2290 end;
  B2290:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2326); goto B2326 end else begin D.Step(2292); goto B2292 end;
  B2292:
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
    D.ForwardWords(v9,v10,32);
    D.Words[D.Check(D.Frame^+10)] := 1;
    v11 := D.Pool()+165;
    v12 := -(1);
    D.ResultWord(v11);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v12);
    PC := 2324;
    D.Invoke(D.Target(4),1);
    Exit;
  B2324:
    begin D.Step(2389); goto B2389 end;
  B2326:
    v1 := D.Pool()+169;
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
    PC := 2342;
    D.Invoke(D.Target(4),1);
    Exit;
  B2342:
    D.Release(2);
    v1 := D.Pool()+176;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2355;
    D.Invoke(D.Target(4),1);
    Exit;
  B2355:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 2360;
    D.Invoke(D.Target(2),1);
    Exit;
  B2360:
    v1 := D.Argument();
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(2376); goto B2376 end else begin D.Step(2365); goto B2365 end;
  B2365:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 2369;
    D.Enter(13,D.Frame^);
    Exit;
  B2369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Int64(v2) + (5));
    D.ForwardWords(v1,v3,32);
    begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Pool()+181;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2386;
    D.Invoke(D.Target(4),1);
    Exit;
  B2386:
    PC := 2389;
    D.Invoke(D.Target(4),7);
    Exit;
  B2389:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(2401); goto B2401 end else begin D.Step(2392); goto B2392 end;
  B2392:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4440);
    PC := 2400;
    D.Invoke(D.Target(7),7);
    Exit;
  B2400:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2405;
    D.Invoke(D.Target(7),4);
    Exit;
  B2405:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2407, B2411, B2415, B2421, B2436, B2468, B2470, B2479;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2407: goto B2407;
      2411: goto B2411;
      2415: goto B2415;
      2421: goto B2421;
      2436: goto B2436;
      2468: goto B2468;
      2470: goto B2470;
      2479: goto B2479;
    else D.Trap('invalid continuation') end;
  B2407:
    D.Reserve(2);
    PC := 2411;
    D.Enter(24,D.Frame^);
    Exit;
  B2411:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2415;
    D.Invoke(D.Target(7),4);
    Exit;
  B2415:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 29;
    begin D.Step(2421); goto B2421 end;
  B2421:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>29) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*37);
    v4 := D.Pool()+182;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 <> v6);
    if v7=0 then begin D.Step(2470); goto B2470 end else begin D.Step(2436); goto B2436 end;
  B2436:
    v1 := D.Pool()+183;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>29) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*37);
    D.Store(v6);
    v7 := D.Words[D.Global(14)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    if (v8<0) or (v8>29) then D.Trap('range');
    v9 := D.Check(Int64(v7)+Int64(v8)*37);
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 2468;
    D.Invoke(D.Target(4),1);
    Exit;
  B2468:
    D.Release(3);
    begin D.Step(2470); goto B2470 end;
  B2470:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2421); goto B2421 end else begin D.Step(2479); goto B2479 end;
  B2479:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2480, B2487, B2489, B2500, B2502, B2506, B2519, B2526, B2532, B2541;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2480: goto B2480;
      2487: goto B2487;
      2489: goto B2489;
      2500: goto B2500;
      2502: goto B2502;
      2506: goto B2506;
      2519: goto B2519;
      2526: goto B2526;
      2532: goto B2532;
      2541: goto B2541;
    else D.Trap('invalid continuation') end;
  B2480:
    D.Reserve(6);
    v1 := D.Reserve(32);
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 2487;
    D.Enter(3,D.Frame^);
    Exit;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2489;
    D.Enter(14,D.Frame^);
    Exit;
  B2489:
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
    PC := 2500;
    D.Enter(9,D.Frame^);
    Exit;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 2502;
    D.Enter(15,D.Frame^);
    Exit;
  B2502:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(2519); goto B2519 end else begin D.Step(2506); goto B2506 end;
  B2506:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (2));
    v5 := KronosDivide(v4,3,kdMod);
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Global(17)] := v6;
    D.ReturnFrame();
    Exit;
  B2519:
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
    PC := 2526;
    D.Enter(20,D.Frame^);
    Exit;
  B2526:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2489); goto B2489 end else begin D.Step(2532); goto B2532 end;
  B2532:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2541;
    D.Enter(25,D.Frame^);
    Exit;
  B2541:
    begin D.Step(2489); goto B2489 end;
  end;
  procedure Routine0;
  label B2543, B2554, B2560, B2571, B2574, B2580, B2603, B2607, B2611, B2615, B2619, B2623, B2630, B2634, B2643, B2649, B2660, B2666, B2677, B2683, B2689, B2695, B2699, B2715, B2731, B2760, B2764, B2769, B2771, B2774, B2780, B2784, B2786, B2789, B2795, B2802, B2804;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2543: goto B2543;
      2554: goto B2554;
      2560: goto B2560;
      2571: goto B2571;
      2574: goto B2574;
      2580: goto B2580;
      2603: goto B2603;
      2607: goto B2607;
      2611: goto B2611;
      2615: goto B2615;
      2619: goto B2619;
      2623: goto B2623;
      2630: goto B2630;
      2634: goto B2634;
      2643: goto B2643;
      2649: goto B2649;
      2660: goto B2660;
      2666: goto B2666;
      2677: goto B2677;
      2683: goto B2683;
      2689: goto B2689;
      2695: goto B2695;
      2699: goto B2699;
      2715: goto B2715;
      2731: goto B2731;
      2760: goto B2760;
      2764: goto B2764;
      2769: goto B2769;
      2771: goto B2771;
      2774: goto B2774;
      2780: goto B2780;
      2784: goto B2784;
      2786: goto B2786;
      2789: goto B2789;
      2795: goto B2795;
      2802: goto B2802;
      2804: goto B2804;
    else D.Trap('invalid continuation') end;
  B2543:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Pool()+1;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2554;
    D.Invoke(D.Target(7),2);
    Exit;
  B2554:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2574); goto B2574 end else begin D.Step(2560); goto B2560 end;
  B2560:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2571;
    D.Invoke(D.Target(4),1);
    Exit;
  B2571:
    D.Finished^ := True;
    Exit;
  B2574:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(9)] := 15;
    begin D.Step(2580); goto B2580 end;
  B2580:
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
    if v9=0 then begin D.Step(2580); goto B2580 end else begin D.Step(2603); goto B2603 end;
  B2603:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+32);
    D.ResultWord(v2);
    PC := 2607;
    D.Enter(8,D.Frame^);
    Exit;
  B2607:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+64);
    D.ResultWord(v2);
    PC := 2611;
    D.Enter(8,D.Frame^);
    Exit;
  B2611:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+96);
    D.ResultWord(v2);
    PC := 2615;
    D.Enter(8,D.Frame^);
    Exit;
  B2615:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+128);
    D.ResultWord(v2);
    PC := 2619;
    D.Enter(8,D.Frame^);
    Exit;
  B2619:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+224);
    D.ResultWord(v2);
    PC := 2623;
    D.Enter(8,D.Frame^);
    Exit;
  B2623:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+192);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+224);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2630;
    D.Enter(5,D.Frame^);
    Exit;
  B2630:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+160);
    D.ResultWord(v2);
    PC := 2634;
    D.Enter(8,D.Frame^);
    Exit;
  B2634:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (256));
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+160);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2643;
    D.Enter(6,D.Frame^);
    Exit;
  B2643:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (352));
    D.ResultWord(v2);
    PC := 2649;
    D.Enter(8,D.Frame^);
    Exit;
  B2649:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (320));
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (352));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2660;
    D.Enter(5,D.Frame^);
    Exit;
  B2660:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (288));
    D.ResultWord(v2);
    PC := 2666;
    D.Enter(8,D.Frame^);
    Exit;
  B2666:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (384));
    v3 := D.Words[D.Global(5)];
    v4 := LongInt(Int64(v3) + (288));
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2677;
    D.Enter(6,D.Frame^);
    Exit;
  B2677:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (416));
    D.ResultWord(v2);
    PC := 2683;
    D.Enter(8,D.Frame^);
    Exit;
  B2683:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (448));
    D.ResultWord(v2);
    PC := 2689;
    D.Enter(8,D.Frame^);
    Exit;
  B2689:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (480));
    D.ResultWord(v2);
    PC := 2695;
    D.Enter(8,D.Frame^);
    Exit;
  B2695:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 2699;
    D.Invoke(D.Target(7),4);
    Exit;
  B2699:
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
    begin D.Step(2715); goto B2715 end;
  B2715:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2715); goto B2715 end else begin D.Step(2731); goto B2731 end;
  B2731:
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
    PC := 2760;
    D.Enter(11,D.Frame^);
    Exit;
  B2760:
    D.ResultWord(0);
    PC := 2764;
    D.Invoke(D.Target(1),1);
    Exit;
  B2764:
    v1 := D.Global(17);
    D.ResultWord(v1);
    PC := 2769;
    D.Invoke(D.Target(9),7);
    Exit;
  B2769:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2774); goto B2774 end else begin D.Step(2771); goto B2771 end;
  B2771:
    D.Words[D.Global(17)] := 1;
    begin D.Step(2774); goto B2774 end;
  B2774:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 < 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2784); goto B2784 end end else begin D.Step(2780); goto B2780 end;
  B2780:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 > 3);
    D.ResultWord(v2);
    begin D.Step(2784); goto B2784 end;
  B2784:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2789); goto B2789 end else begin D.Step(2786); goto B2786 end;
  B2786:
    D.Words[D.Global(17)] := 1;
    begin D.Step(2789); goto B2789 end;
  B2789:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 2795;
    D.Invoke(D.Target(4),10);
    Exit;
  B2795:
    v1 := D.Words[D.Global(16)];
    v2 := D.Pool()+193;
    D.ForwardWords(v1,v2,2);
    begin D.Step(2802); goto B2802 end;
  B2802:
    PC := 2804;
    D.Enter(27,D.Frame^);
    Exit;
  B2804:
    begin D.Step(2802); goto B2802 end;
  end;
begin
  case PC of
    112..217: Routine1;
    218..434: Routine2;
    435..545: Routine3;
    546..588: Routine4;
    589..682: Routine5;
    683..728: Routine6;
    729..814: Routine7;
    815..875: Routine8;
    876..1093: Routine9;
    1094..1111: Routine10;
    1126..1229: Routine11;
    1230..1306: Routine12;
    1307..1316: Routine13;
    1317..1354: Routine14;
    1355..1427: Routine16;
    1428..1476: Routine17;
    1477..1567: Routine18;
    1568..1618: Routine19;
    1619..1731: Routine15;
    1733..1756: Routine21;
    1757..1791: Routine22;
    1792..2049: Routine23;
    2050..2136: Routine20;
    2138..2204: Routine24;
    2206..2405: Routine25;
    2407..2479: Routine26;
    2480..2541: Routine27;
    2543..2804: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
