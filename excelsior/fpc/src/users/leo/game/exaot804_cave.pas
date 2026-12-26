unit ExAot804_cave;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/cave.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init804(var Image: TCodeModule);
procedure Run804(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init804(var Image: TCodeModule);
  const DataBytes: array[0..715] of Byte = (
    99,97,118,101,0,0,0,0,46,99,97,118,101,46,112,105,99,116,0,0,46,99,97,118,101,46,37,100,0,0,0,0,
    77,65,67,82,79,58,32,37,99,92,114,0,127,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,103,5,0,0,130,5,0,0,
    115,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,15,5,0,0,130,5,0,0,
    78,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,130,5,0,0,
    130,5,0,0,130,5,0,0,130,5,0,0,247,4,0,0,254,4,0,0,10,5,0,0,4,5,0,0,37,53,100,92,
    114,0,0,0,46,99,97,118,101,46,98,101,115,116,0,0,46,99,97,118,101,46,98,101,115,116,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,76,101,118,101,108,32,37,50,100,58,32,67,104,97,109,112,105,111,110,32,37,56,115,44,
    32,37,52,100,32,115,116,101,112,115,0,0,76,101,118,101,108,32,37,50,100,58,32,89,111,117,114,32,114,101,115,117,
    108,116,32,37,52,100,32,115,116,101,112,115,92,110,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    37,115,92,110,0,0,0,0,80,108,97,121,101,114,0,0,130,7,0,0,76,0,0,0,209,0,0,0,255,0,0,0,
    128,1,0,0,222,1,0,0,12,2,0,0,118,2,0,0,179,2,0,0,111,3,0,0,48,4,0,0,87,4,0,0,
    162,4,0,0,157,5,0,0,215,4,0,0,238,5,0,0,55,6,0,0,125,6,0,0,33,7,0,0,23,0,0,0,
    4,0,0,0,19,0,0,0,104,1,0,0,15,0,0,0,26,26,0,0,12,0,0,0,0,1,0,0,7,0,0,0,
    144,0,0,0,2,0,0,0,214,6,0,0);

  begin with Image do begin
    Name := 'cave'; Path := Name+'.pas';
    Pool := 148; Procs := 19; Code := Procs;
    Multi := 6; Extra := 9196;
    Globals := 34; SetLength(Imports,9);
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

procedure Run804(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B76, B107, B115, B119, B123, B208;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45: LongInt;
  begin
    case PC of
      76: goto B76;
      107: goto B107;
      115: goto B115;
      119: goto B119;
      123: goto B123;
      208: goto B208;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := KronosDivide(v3,50,kdDiv);
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v5) + (5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := KronosDivide(v7,50,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Check(D.Frame^+8)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := v10 and (1);
    if v11=0 then begin D.Step(115); goto B115 end else begin D.Step(107); goto B107 end;
  B107:
    D.Words[D.Check(D.Frame^+10)] := -65536;
    begin D.Step(119); goto B119 end;
  B115:
    D.Words[D.Check(D.Frame^+10)] := 65535;
    begin D.Step(119); goto B119 end;
  B119:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 7;
    begin D.Step(123); goto B123 end;
  B123:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>299) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v4)*25);
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>24) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) + (v10));
    if (v11<0) or (v11>299) then D.Trap('range');
    v12 := D.Check(Int64(v8)+Int64(v11)*25);
    v13 := D.Words[D.Check(D.Frame^+8)];
    if (v13<0) or (v13>24) then D.Trap('range');
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+12)] := v14;
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    v18 := v16 and not (v17);
    v19 := D.Words[D.Global(7)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    if (v20<0) or (v20>8) then D.Trap('range');
    v21 := LongInt(Cardinal(v20) shl (4 and 31));
    v22 := LongInt(Int64(v19) + (v21));
    v23 := LongInt(Int64(v22) + (8));
    v24 := D.Words[D.Check(D.Frame^+9)];
    if (v24<0) or (v24>7) then D.Trap('range');
    v25 := D.Words[D.Check(Int64(v23)+(v24))];
    v26 := D.Words[D.Check(D.Frame^+10)];
    v27 := v25 and (v26);
    v28 := v18 or (v27);
    D.Words[D.Check(Int64(v15)+0)] := v28;
    v29 := D.Words[D.Check(D.Frame^+12)];
    v30 := D.Words[D.Check(Int64(v29)+0)];
    v31 := D.Words[D.Check(D.Frame^+10)];
    v32 := v30 and not (v31);
    v33 := D.Words[D.Global(7)];
    v34 := D.Words[D.Check(D.Frame^+5)];
    if (v34<0) or (v34>8) then D.Trap('range');
    v35 := LongInt(Cardinal(v34) shl (4 and 31));
    v36 := LongInt(Int64(v33) + (v35));
    v37 := D.Words[D.Check(D.Frame^+9)];
    if (v37<0) or (v37>7) then D.Trap('range');
    v38 := D.Words[D.Check(Int64(v36)+(v37))];
    v39 := D.Words[D.Check(D.Frame^+10)];
    v40 := v38 and (v39);
    v41 := v32 or (v40);
    D.Words[D.Check(Int64(v29)+0)] := v41;
    v42 := D.Words[D.Check(D.Frame^+9)];
    v43 := LongInt(Int64(v42) + (1));
    D.Words[D.Check(D.Frame^+9)] := v43;
    v44 := D.Words[D.Check(D.Frame^+13)];
    v45 := Ord(v43 > v44);
    if v45=0 then begin D.Step(123); goto B123 end else begin D.Step(208); goto B208 end;
  B208:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B209, B232, B243, B254;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      209: goto B209;
      232: goto B232;
      243: goto B243;
      254: goto B254;
    else D.Trap('invalid continuation') end;
  B209:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := KronosDivide(v3,50,kdDiv);
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v5) + (5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := KronosDivide(v7,50,kdMod);
    v9 := SarLongInt(v8,1 and 31);
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 232;
    D.Enter(1,D.Frame^);
    Exit;
  B232:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(8);
    PC := 243;
    D.Invoke(D.Target(1),5);
    Exit;
  B243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(8);
    PC := 254;
    D.Invoke(D.Target(1),5);
    Exit;
  B254:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B255, B266, B282, B288, B323, B329, B338, B347, B356, B359, B371, B383;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      255: goto B255;
      266: goto B266;
      282: goto B282;
      288: goto B288;
      323: goto B323;
      329: goto B329;
      338: goto B338;
      347: goto B347;
      356: goto B356;
      359: goto B359;
      371: goto B371;
      383: goto B383;
    else D.Trap('invalid continuation') end;
  B255:
    D.Reserve(4);
    v1 := D.Reserve(25);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 24;
    begin D.Step(266); goto B266 end;
  B266:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(266); goto B266 end else begin D.Step(282); goto B282 end;
  B282:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 299;
    begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>299) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*25);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v3,v4,25);
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>299) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*25);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v7,v8,25);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(288); goto B288 end else begin D.Step(323); goto B323 end;
  B323:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1749;
    begin D.Step(329); goto B329 end;
  B329:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    if v3=0 then begin D.Step(347); goto B347 end else begin D.Step(338); goto B338 end;
  B338:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 347;
    D.Enter(1,D.Frame^);
    Exit;
  B347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(329); goto B329 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 359;
    D.Enter(1,D.Frame^);
    Exit;
  B359:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(800);
    D.ResultWord(300);
    PC := 371;
    D.Invoke(D.Target(1),5);
    Exit;
  B371:
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(800);
    D.ResultWord(300);
    PC := 383;
    D.Invoke(D.Target(1),5);
    Exit;
  B383:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B384, B392, B411, B420, B433, B444, B459, B468, B477;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      384: goto B384;
      392: goto B392;
      411: goto B411;
      420: goto B420;
      433: goto B433;
      444: goto B444;
      459: goto B459;
      468: goto B468;
      477: goto B477;
    else D.Trap('invalid continuation') end;
  B384:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 7;
    begin D.Step(392); goto B392 end;
  B392:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>7) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 31;
    begin D.Step(411); goto B411 end;
  B411:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v4) shr (v1 and 31)));
    if v5=0 then begin D.Step(433); goto B433 end else begin D.Step(420); goto B420 end;
  B420:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(31) - (v4));
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(v3);
    if Cardinal(v5)>31 then D.Trap('set element');
    D.Words[v6] := D.Words[v6] or (1 shl v5);
    begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v5) shr (v1 and 31)));
    if v6=0 then begin D.Step(459); goto B459 end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(31) - (v5));
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Check(v4);
    if Cardinal(v6)>31 then D.Trap('set element');
    D.Words[v7] := D.Words[v7] or (1 shl v6);
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(411); goto B411 end else begin D.Step(468); goto B468 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(392); goto B392 end else begin D.Step(477); goto B477 end;
  B477:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B478, B486, B523;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      478: goto B478;
      486: goto B486;
      523: goto B523;
    else D.Trap('invalid continuation') end;
  B478:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(486); goto B486 end;
  B486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(7) - (v4));
    if (v5<0) or (v5>7) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    D.Words[D.Check(Int64(v1)+(v2))] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (8));
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>7) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (8));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(7) - (v12));
    if (v13<0) or (v13>7) then D.Trap('range');
    v14 := D.Words[D.Check(Int64(v11)+(v13))];
    D.Words[D.Check(Int64(v8)+(v9))] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(D.Frame^+6)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := Ord(v16 > v17);
    if v18=0 then begin D.Step(486); goto B486 end else begin D.Step(523); goto B523 end;
  B523:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B524, B533, B540, B546, B556, B564, B574, B582, B592, B604, B609;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      524: goto B524;
      533: goto B533;
      540: goto B540;
      546: goto B546;
      556: goto B556;
      564: goto B564;
      574: goto B574;
      582: goto B582;
      592: goto B592;
      604: goto B604;
      609: goto B609;
    else D.Trap('invalid continuation') end;
  B524:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(533); goto B533 end;
  B533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(609); goto B609 end else begin D.Step(540); goto B540 end;
  B540:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(609); goto B609 end else begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(564); goto B564 end else begin D.Step(556); goto B556 end;
  B556:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(604); goto B604 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 58);
    if v5=0 then begin D.Step(582); goto B582 end else begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(604); goto B604 end;
  B582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 42);
    if v5=0 then begin D.Step(604); goto B604 end else begin D.Step(592); goto B592 end;
  B592:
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
    begin D.Step(604); goto B604 end;
  B604:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(533); goto B533 end;
  B609:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(RolDWord(Cardinal(v4),16 and 31));
    v6 := v2 or (v5);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := LongInt(RolDWord(Cardinal(v10),16 and 31));
    v12 := v8 or (v11);
    D.Words[D.Check(Int64(v7)+0)] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B630, B637, B644, B653, B657, B673, B680, B690;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      630: goto B630;
      637: goto B637;
      644: goto B644;
      653: goto B653;
      657: goto B657;
      673: goto B673;
      680: goto B680;
      690: goto B690;
    else D.Trap('invalid continuation') end;
  B630:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(637); goto B637 end;
  B637:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 644;
    D.Invoke(D.Target(7),5);
    Exit;
  B644:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 45);
    if v4=0 then begin D.Step(637); goto B637 end else begin D.Step(653); goto B653 end;
  B653:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 7;
    begin D.Step(657); goto B657 end;
  B657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>7) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(255);
    PC := 673;
    D.Enter(6,D.Frame^);
    Exit;
  B673:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 680;
    D.Invoke(D.Target(7),5);
    Exit;
  B680:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(657); goto B657 end else begin D.Step(690); goto B690 end;
  B690:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B691, B728, B736, B742, B745, B751, B768, B773, B782, B789, B795, B803, B822, B824, B830, B843, B858, B863, B872, B876, B878;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      691: goto B691;
      728: goto B728;
      736: goto B736;
      742: goto B742;
      745: goto B745;
      751: goto B751;
      768: goto B768;
      773: goto B773;
      782: goto B782;
      789: goto B789;
      795: goto B795;
      803: goto B803;
      822: goto B822;
      824: goto B824;
      830: goto B830;
      843: goto B843;
      858: goto B858;
      863: goto B863;
      872: goto B872;
      876: goto B876;
      878: goto B878;
    else D.Trap('invalid continuation') end;
  B691:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Reserve(2);
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    D.Words[D.Check(Int64(v6)+0)] := 79;
    v8 := D.Pool()+5;
    D.ResultWord(v8);
    D.ResultWord(8);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 728;
    D.Invoke(D.Target(6),1);
    Exit;
  B728:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 736;
    D.Invoke(D.Target(7),2);
    Exit;
  B736:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(745); goto B745 end else begin D.Step(742); goto B742 end;
  B742:
    D.Finished^ := True;
    Exit;
  B745:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 1749;
    begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(751); goto B751 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(773); goto B773 end;
  B773:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 782;
    D.Invoke(D.Target(7),5);
    Exit;
  B782:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(872); goto B872 end else begin D.Step(789); goto B789 end;
  B789:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 50);
    if v2=0 then begin D.Step(863); goto B863 end else begin D.Step(795); goto B795 end;
  B795:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(863); goto B863 end else begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>79) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    if (v5<0) or (v5>8) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v5 = 7);
    if v6=0 then begin D.Step(824); goto B824 end else begin D.Step(822); goto B822 end;
  B822:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(824); goto B824 end;
  B824:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(120) shr (v1 and 31)));
    if v2=0 then begin D.Step(843); goto B843 end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) * (50));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Global(3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    if (v5<0) or (v5>8) then D.Trap('range');
    D.Words[D.Global(4)] := v5;
    begin D.Step(858); goto B858 end;
  B843:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    if (v5<0) or (v5>1749) then D.Trap('range');
    v6 := D.Words[D.Check(D.Frame^+9)];
    if (v6<0) or (v6>8) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v5))] := v6;
    begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(789); goto B789 end;
  B863:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 >= 35);
    if v3=0 then begin D.Step(773); goto B773 end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 876;
    D.Invoke(D.Target(7),4);
    Exit;
  B876:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    PC := 878;
    D.Enter(3,D.Frame^);
    Exit;
  B878:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B879, B899, B906, B920, B922, B924, B933, B944, B948, B954, B958, B964, B968, B973, B975, B978, B985, B992, B1005, B1013, B1030, B1037, B1039, B1044, B1061, B1063, B1068, B1070;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      879: goto B879;
      899: goto B899;
      906: goto B906;
      920: goto B920;
      922: goto B922;
      924: goto B924;
      933: goto B933;
      944: goto B944;
      948: goto B948;
      954: goto B954;
      958: goto B958;
      964: goto B964;
      968: goto B968;
      973: goto B973;
      975: goto B975;
      978: goto B978;
      985: goto B985;
      992: goto B992;
      1005: goto B1005;
      1013: goto B1013;
      1030: goto B1030;
      1037: goto B1037;
      1039: goto B1039;
      1044: goto B1044;
      1061: goto B1061;
      1063: goto B1063;
      1068: goto B1068;
      1070: goto B1070;
    else D.Trap('invalid continuation') end;
  B879:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    if (v5<0) or (v5>1749) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v5))];
    if (v6<0) or (v6>8) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := Ord(v6 = 1);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(920); goto B920 end end else begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(384) shr (v1 and 31)));
    if v2=0 then begin D.Step(924); goto B924 end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(2) * (v3));
    v5 := LongInt(Int64(v2) + (v4));
    if (v5<0) or (v5>1749) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    v7 := Ord((Cardinal(v6)<32) and Odd(Cardinal(5) shr (v6 and 31)));
    v8 := Ord(v7=0);
    D.ResultWord(v8);
    begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Argument();
    if v1=0 then begin D.Step(924); goto B924 end else begin D.Step(922); goto B922 end;
  B922:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B924:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 933;
    D.Enter(2,D.Frame^);
    Exit;
  B933:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(50);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(948); goto B948 end else begin D.Step(944); goto B944 end;
  B944:
    D.Words[D.Global(4)] := 3;
    begin D.Step(975); goto B975 end;
  B948:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(958); goto B958 end else begin D.Step(954); goto B954 end;
  B954:
    D.Words[D.Global(4)] := 4;
    begin D.Step(975); goto B975 end;
  B958:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(968); goto B968 end else begin D.Step(964); goto B964 end;
  B964:
    D.Words[D.Global(4)] := 5;
    begin D.Step(975); goto B975 end;
  B968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(975); goto B975 end else begin D.Step(973); goto B973 end;
  B973:
    D.Words[D.Global(4)] := 6;
    begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 978;
    D.Enter(2,D.Frame^);
    Exit;
  B978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(384) shr (v1 and 31)));
    if v2=0 then begin D.Step(1070); goto B1070 end else begin D.Step(985); goto B985 end;
  B985:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(1005); goto B1005 end else begin D.Step(992); goto B992 end;
  B992:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2;
    v3 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(1013); goto B1013 end;
  B1005:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>1749) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    if (v5<0) or (v5>8) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(1037); goto B1037 end else begin D.Step(1030); goto B1030 end;
  B1030:
    D.Words[D.Check(D.Frame^+6)] := 8;
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1039); goto B1039 end;
  B1037:
    D.Words[D.Check(D.Frame^+6)] := 7;
    begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1044;
    D.Enter(2,D.Frame^);
    Exit;
  B1044:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>1749) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>8) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v6 > 0);
    if v7=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1061); goto B1061 end;
  B1061:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1070); goto B1070 end else begin D.Step(1068); goto B1068 end;
  B1068:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B1070:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1072, B1079, B1099;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1072: goto B1072;
      1079: goto B1079;
      1099: goto B1099;
    else D.Trap('invalid continuation') end;
  B1072:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 25;
    begin D.Step(1079); goto B1079 end;
  B1079:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*257);
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1079); goto B1079 end else begin D.Step(1099); goto B1099 end;
  B1099:
    v1 := -(1);
    D.Words[D.Global(16)] := v1;
    D.Words[D.Global(18)] := 0;
    v2 := -(1);
    D.Words[D.Global(17)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1111, B1120, B1127, B1132, B1134, B1143, B1161, B1170;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1111: goto B1111;
      1120: goto B1120;
      1127: goto B1127;
      1132: goto B1132;
      1134: goto B1134;
      1143: goto B1143;
      1161: goto B1161;
      1170: goto B1170;
    else D.Trap('invalid continuation') end;
  B1111:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1132); goto B1132 end end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 > 25);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1132); goto B1132 end end else begin D.Step(1127); goto B1127 end;
  B1127:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1134); goto B1134 end;
  B1134:
    D.Words[D.Global(18)] := 0;
    v1 := -(1);
    D.Words[D.Global(16)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1143:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*257);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(18)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 >= v6);
    if v7=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1161); goto B1161 end;
  B1161:
    D.Words[D.Global(18)] := 0;
    v1 := -(1);
    D.Words[D.Global(16)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Global(18)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Global(18);
    Inc(D.Words[D.Check(v6)],1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1186, B1195, B1200, B1202, B1203, B1221, B1226;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1186: goto B1186;
      1195: goto B1195;
      1200: goto B1200;
      1202: goto B1202;
      1203: goto B1203;
      1221: goto B1221;
      1226: goto B1226;
    else D.Trap('invalid continuation') end;
  B1186:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1200); goto B1200 end end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 > 25);
    D.ResultWord(v2);
    begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1202); goto B1202 end;
  B1202:
    D.ReturnFrame();
    Exit;
  B1203:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    if (v2<0) or (v2>25) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*257);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 > 255);
    if v5=0 then begin D.Step(1226); goto B1226 end else begin D.Step(1221); goto B1221 end;
  B1221:
    v1 := -(1);
    D.Words[D.Global(17)] := v1;
    D.ReturnFrame();
    Exit;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v6)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1239, B1248, B1250, B1252, B1257, B1268, B1271, B1278, B1284, B1290, B1295, B1300, B1311, B1317, B1339, B1351, B1353, B1358, B1372, B1375, B1381, B1383, B1393, B1395, B1405, B1407, B1409, B1410, B1420, B1426, B1432, B1435;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1239: goto B1239;
      1248: goto B1248;
      1250: goto B1250;
      1252: goto B1252;
      1257: goto B1257;
      1268: goto B1268;
      1271: goto B1271;
      1278: goto B1278;
      1284: goto B1284;
      1290: goto B1290;
      1295: goto B1295;
      1300: goto B1300;
      1311: goto B1311;
      1317: goto B1317;
      1339: goto B1339;
      1351: goto B1351;
      1353: goto B1353;
      1358: goto B1358;
      1372: goto B1372;
      1375: goto B1375;
      1381: goto B1381;
      1383: goto B1383;
      1393: goto B1393;
      1395: goto B1395;
      1405: goto B1405;
      1407: goto B1407;
      1409: goto B1409;
      1410: goto B1410;
      1420: goto B1420;
      1426: goto B1426;
      1432: goto B1432;
      1435: goto B1435;
    else D.Trap('invalid continuation') end;
  B1239:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1248;
    D.Enter(11,D.Frame^);
    Exit;
  B1248:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1252); goto B1252 end else begin D.Step(1250); goto B1250 end;
  B1250:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1252:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1257;
    D.Invoke(D.Target(2),1);
    Exit;
  B1257:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) - (32));
    v3 := Ord((v2>=0) and (v2<=99));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1268); goto B1268 end;
  B1268:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(50);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1435); goto B1435 end;
  B1278:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 50;
    begin D.Step(1435); goto B1435 end;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1435); goto B1435 end;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1435); goto B1435 end;
  B1295:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1300;
    D.Invoke(D.Target(2),1);
    Exit;
  B1300:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := LongInt(Int64(v1) - (97));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1311); goto B1311 end;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 25);
    if v2=0 then begin D.Step(1353); goto B1353 end else begin D.Step(1317); goto B1317 end;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(17)];
    if (v3<0) or (v3>25) then D.Trap('range');
    v4 := D.Check(Int64(v2)+Int64(v3)*257);
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.ResultWord(24);
    D.ResultWord(40);
    PC := 1339;
    D.Invoke(D.Target(4),10);
    Exit;
  B1339:
    v1 := D.Pool()+8;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1351;
    D.Invoke(D.Target(4),1);
    Exit;
  B1351:
    D.Release(1);
    begin D.Step(1353); goto B1353 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1358:
    v1 := -(1);
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.ResultWord(24);
    D.ResultWord(40);
    PC := 1372;
    D.Invoke(D.Target(4),10);
    Exit;
  B1372:
    PC := 1375;
    D.Invoke(D.Target(4),7);
    Exit;
  B1375:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1381;
    D.Invoke(D.Target(4),10);
    Exit;
  B1381:
    begin D.Step(1435); goto B1435 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(23) - (v5));
    D.Words[D.Check(Int64(v2)+0)] := v6;
    PC := 1393;
    D.Enter(10,D.Frame^);
    Exit;
  B1393:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1395:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(23) - (v5));
    D.Words[D.Check(Int64(v2)+0)] := v6;
    PC := 1405;
    D.Enter(10,D.Frame^);
    Exit;
  B1405:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1407:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1409:
    v1 := D.Argument();
    begin D.Step(1410); goto B1410 end;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (97));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1420); goto B1420 end;
  B1420:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 25);
    if v2=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(16)] := v1;
    D.Words[D.Global(18)] := 0;
    begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1435); goto B1435 end;
  B1435:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1437, B1445, B1449, B1452, B1454, B1457, B1460, B1462, B1470, B1473, B1478, B1481, B1486, B1490, B1505, B1507, B1510, B1512, B1516;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1437: goto B1437;
      1445: goto B1445;
      1449: goto B1449;
      1452: goto B1452;
      1454: goto B1454;
      1457: goto B1457;
      1460: goto B1460;
      1462: goto B1462;
      1470: goto B1470;
      1473: goto B1473;
      1478: goto B1478;
      1481: goto B1481;
      1486: goto B1486;
      1490: goto B1490;
      1505: goto B1505;
      1507: goto B1507;
      1510: goto B1510;
      1512: goto B1512;
      1516: goto B1516;
    else D.Trap('invalid continuation') end;
  B1437:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1445;
    D.Enter(8,D.Frame^);
    Exit;
  B1445:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1452;
    D.Enter(14,D.Frame^);
    Exit;
  B1452:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1457); goto B1457 end else begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1457:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1462;
    D.Enter(9,D.Frame^);
    Exit;
  B1462:
    v1 := D.Argument();
    if (v1<0) or (v1>3) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1473); goto B1473 end else begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1473); goto B1473 end;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1478); goto B1478 end;
  B1478:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1481); goto B1481 end;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1490); goto B1490 end else begin D.Step(1486); goto B1486 end;
  B1486:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1507); goto B1507 end;
  B1490:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+111;
    v3 := D.Reserve(0);
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v4);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1505;
    D.Invoke(D.Target(4),1);
    Exit;
  B1505:
    D.Release(1);
    begin D.Step(1507); goto B1507 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1512); goto B1512 end else begin D.Step(1510); goto B1510 end;
  B1510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1512;
    D.Enter(12,D.Frame^);
    Exit;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1449); goto B1449 end else begin D.Step(1516); goto B1516 end;
  B1516:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1518, B1527, B1534, B1541, B1548, B1570, B1571, B1581, B1589;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1518: goto B1518;
      1527: goto B1527;
      1534: goto B1534;
      1541: goto B1541;
      1548: goto B1548;
      1570: goto B1570;
      1571: goto B1571;
      1581: goto B1581;
      1589: goto B1589;
    else D.Trap('invalid continuation') end;
  B1518:
    D.Reserve(2);
    v1 := D.Pool()+113;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1527;
    D.Invoke(D.Target(7),2);
    Exit;
  B1527:
    v1 := D.Argument();
    D.Words[D.Global(20)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1571); goto B1571 end else begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Pool()+116;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1541;
    D.Invoke(D.Target(7),3);
    Exit;
  B1541:
    v1 := D.Argument();
    D.Words[D.Global(20)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 59;
    begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>59) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    v4 := D.Pool()+119;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1548); goto B1548 end else begin D.Step(1570); goto B1570 end;
  B1570:
    D.ReturnFrame();
    Exit;
  B1571:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1440);
    PC := 1581;
    D.Invoke(D.Target(7),6);
    Exit;
  B1581:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(20)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1589;
    D.Invoke(D.Target(7),8);
    Exit;
  B1589:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1591, B1613, B1626, B1658;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1591: goto B1591;
      1613: goto B1613;
      1626: goto B1626;
      1658: goto B1658;
    else D.Trap('invalid continuation') end;
  B1591:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(19)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>59) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*6);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Pool()+120;
    D.CompareText(v6,v7,v8,v9);
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(1626); goto B1626 end else begin D.Step(1613); goto B1613 end;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+121;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    D.ReturnFrame();
    Exit;
  B1626:
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+122;
    D.ResultWord(v5);
    D.ResultWord(34);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v6)+2)] := v10;
    D.RestoreValues(v6);
    D.ResultWord(2);
    PC := 1658;
    D.Invoke(D.Target(6),1);
    Exit;
  B1658:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1661, B1678, B1693, B1703, B1708, B1714, B1717, B1719, B1720, B1721, B1740, B1744, B1746, B1764, B1768, B1774, B1782, B1791, B1794, B1804, B1805, B1810, B1816, B1824;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1661: goto B1661;
      1678: goto B1678;
      1693: goto B1693;
      1703: goto B1703;
      1708: goto B1708;
      1714: goto B1714;
      1717: goto B1717;
      1719: goto B1719;
      1720: goto B1720;
      1721: goto B1721;
      1740: goto B1740;
      1744: goto B1744;
      1746: goto B1746;
      1764: goto B1764;
      1768: goto B1768;
      1774: goto B1774;
      1782: goto B1782;
      1791: goto B1791;
      1794: goto B1794;
      1804: goto B1804;
      1805: goto B1805;
      1810: goto B1810;
      1816: goto B1816;
      1824: goto B1824;
    else D.Trap('invalid continuation') end;
  B1661:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+10)] := v5;
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 1678;
    D.Invoke(D.Target(4),10);
    Exit;
  B1678:
    v1 := D.Pool()+131;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1693;
    D.Invoke(D.Target(4),1);
    Exit;
  B1693:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+140;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1717); goto B1717 end end else begin D.Step(1703); goto B1703 end;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1717); goto B1717 end end else begin D.Step(1708); goto B1708 end;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 59);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1717); goto B1717 end end else begin D.Step(1714); goto B1714 end;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1717); goto B1717 end;
  B1717:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1720); goto B1720 end else begin D.Step(1719); goto B1719 end;
  B1719:
    D.ReturnFrame();
    Exit;
  B1720:
    PC := 1721;
    D.Enter(15,D.Frame^);
    Exit;
  B1721:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>59) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Pool()+141;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1744); goto B1744 end end else begin D.Step(1740); goto B1740 end;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(1744); goto B1744 end;
  B1744:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1768); goto B1768 end else begin D.Step(1746); goto B1746 end;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v8);
    D.SaveValues();
    PC := 1764;
    D.Invoke(D.Target(5),2);
    Exit;
  B1764:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(1768); goto B1768 end;
  B1768:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1774;
    D.Enter(16,D.Frame^);
    Exit;
  B1774:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+142;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1791;
    D.Invoke(D.Target(4),1);
    Exit;
  B1791:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1794); goto B1794 end;
  B1794:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1440);
    PC := 1804;
    D.Invoke(D.Target(7),7);
    Exit;
  B1804:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 1810;
    D.Invoke(D.Target(7),4);
    Exit;
  B1810:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := -(1);
    D.ResultWord(v2);
    PC := 1816;
    D.Invoke(D.Target(2),1);
    Exit;
  B1816:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1824;
    D.Invoke(D.Target(4),10);
    Exit;
  B1824:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1825, B1832, B1837, B1841, B1848, B1854, B1862, B1874, B1885, B1892, B1897, B1900, B1903, B1905, B1906, B1915, B1920;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1825: goto B1825;
      1832: goto B1832;
      1837: goto B1837;
      1841: goto B1841;
      1848: goto B1848;
      1854: goto B1854;
      1862: goto B1862;
      1874: goto B1874;
      1885: goto B1885;
      1892: goto B1892;
      1897: goto B1897;
      1900: goto B1900;
      1903: goto B1903;
      1905: goto B1905;
      1906: goto B1906;
      1915: goto B1915;
      1920: goto B1920;
    else D.Trap('invalid continuation') end;
  B1825:
    D.Reserve(4);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 1832;
    D.Enter(15,D.Frame^);
    Exit;
  B1832:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 1837;
    D.Invoke(D.Target(7),4);
    Exit;
  B1837:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1841;
    D.Invoke(D.Target(4),9);
    Exit;
  B1841:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 59;
    begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1854;
    D.Enter(16,D.Frame^);
    Exit;
  B1854:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+143;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1906); goto B1906 end else begin D.Step(1862); goto B1862 end;
  B1862:
    v1 := D.Pool()+144;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1874;
    D.Invoke(D.Target(4),1);
    Exit;
  B1874:
    D.Release(1);
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 24);
    if v3=0 then begin D.Step(1906); goto B1906 end else begin D.Step(1885); goto B1885 end;
  B1885:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1892;
    D.Invoke(D.Target(2),1);
    Exit;
  B1892:
    v1 := D.Argument();
    v2 := Ord(v1 = 121);
    if v2=0 then begin D.Step(1905); goto B1905 end else begin D.Step(1897); goto B1897 end;
  B1897:
    PC := 1900;
    D.Invoke(D.Target(4),9);
    Exit;
  B1900:
    PC := 1903;
    D.Invoke(D.Target(4),8);
    Exit;
  B1903:
    begin D.Step(1906); goto B1906 end;
  B1905:
    D.ReturnFrame();
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1915); goto B1915 end;
  B1915:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1920;
    D.Invoke(D.Target(2),1);
    Exit;
  B1920:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1922, B1933, B1939, B1942, B1948, B1971, B1975, B1979, B1986, B1990, B1997, B2001, B2005, B2009, B2013, B2029, B2045, B2085, B2090, B2092, B2097, B2099, B2102, B2114, B2116, B2122, B2123, B2126, B2133, B2142;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1922: goto B1922;
      1933: goto B1933;
      1939: goto B1939;
      1942: goto B1942;
      1948: goto B1948;
      1971: goto B1971;
      1975: goto B1975;
      1979: goto B1979;
      1986: goto B1986;
      1990: goto B1990;
      1997: goto B1997;
      2001: goto B2001;
      2005: goto B2005;
      2009: goto B2009;
      2013: goto B2013;
      2029: goto B2029;
      2045: goto B2045;
      2085: goto B2085;
      2090: goto B2090;
      2092: goto B2092;
      2097: goto B2097;
      2099: goto B2099;
      2102: goto B2102;
      2114: goto B2114;
      2116: goto B2116;
      2122: goto B2122;
      2123: goto B2123;
      2126: goto B2126;
      2133: goto B2133;
      2142: goto B2142;
    else D.Trap('invalid continuation') end;
  B1922:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(6)] := 2147483520;
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1933;
    D.Invoke(D.Target(7),2);
    Exit;
  B1933:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1942); goto B1942 end else begin D.Step(1939); goto B1939 end;
  B1939:
    D.Finished^ := True;
    Exit;
  B1942:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(10)] := v1;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(11)] := 7;
    begin D.Step(1948); goto B1948 end;
  B1948:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(9)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(10)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Global(9)];
    if (v5<0) or (v5>7) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Words[D.Global(9)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(9)] := v7;
    v8 := D.Words[D.Global(11)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1948); goto B1948 end else begin D.Step(1971); goto B1971 end;
  B1971:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    PC := 1975;
    D.Enter(7,D.Frame^);
    Exit;
  B1975:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(Int64(v1)+96);
    D.ResultWord(v2);
    PC := 1979;
    D.Enter(7,D.Frame^);
    Exit;
  B1979:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(Int64(v1)+80);
    v3 := D.Words[D.Global(7)];
    v4 := D.Check(Int64(v3)+96);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1986;
    D.Enter(4,D.Frame^);
    Exit;
  B1986:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(Int64(v1)+48);
    D.ResultWord(v2);
    PC := 1990;
    D.Enter(7,D.Frame^);
    Exit;
  B1990:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(Int64(v1)+64);
    v3 := D.Words[D.Global(7)];
    v4 := D.Check(Int64(v3)+48);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1997;
    D.Enter(5,D.Frame^);
    Exit;
  B1997:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(Int64(v1)+112);
    D.ResultWord(v2);
    PC := 2001;
    D.Enter(7,D.Frame^);
    Exit;
  B2001:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(Int64(v1)+32);
    D.ResultWord(v2);
    PC := 2005;
    D.Enter(7,D.Frame^);
    Exit;
  B2005:
    v1 := D.Words[D.Global(7)];
    v2 := D.Check(Int64(v1)+128);
    D.ResultWord(v2);
    PC := 2009;
    D.Enter(7,D.Frame^);
    Exit;
  B2009:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 2013;
    D.Invoke(D.Target(7),4);
    Exit;
  B2013:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    v2 := D.ExternalWord(D.Target(1),2);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Global(5)] := v3;
    v4 := D.ExternalWord(D.Target(1),2);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Global(6)] := v5;
    D.Words[D.Global(13)] := 0;
    D.Words[D.Global(14)] := 255;
    begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(13)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(13)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(14)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2029); goto B2029 end else begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+32)] := 0;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+251)] := 1;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+65)] := 3;
    v4 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v4)+86)] := 4;
    v5 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v5)+62)] := 6;
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v6)+60)] := 5;
    v7 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v7)+79)] := 7;
    v8 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v8)+46)] := 2;
    v9 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v9)+64)] := 8;
    D.ResultWord(0);
    PC := 2085;
    D.Invoke(D.Target(1),1);
    Exit;
  B2085:
    v1 := D.Global(21);
    D.ResultWord(v1);
    PC := 2090;
    D.Invoke(D.Target(9),7);
    Exit;
  B2090:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2097); goto B2097 end end else begin D.Step(2092); goto B2092 end;
  B2092:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 22);
    D.ResultWord(v2);
    begin D.Step(2097); goto B2097 end;
  B2097:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2102); goto B2102 end else begin D.Step(2099); goto B2099 end;
  B2099:
    D.Words[D.Global(21)] := 1;
    begin D.Step(2102); goto B2102 end;
  B2102:
    v1 := D.Words[D.Global(23)];
    v2 := D.Pool()+146;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Global(21)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2116); goto B2116 end else begin D.Step(2114); goto B2114 end;
  B2114:
    PC := 2116;
    D.Enter(18,D.Frame^);
    Exit;
  B2116:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 2122;
    D.Invoke(D.Target(4),10);
    Exit;
  B2122:
    PC := 2123;
    D.Enter(10,D.Frame^);
    Exit;
  B2123:
    v1 := D.Global(21);
    D.ResultWord(v1);
    PC := 2126;
    D.Enter(13,D.Frame^);
    Exit;
  B2126:
    v1 := D.Argument();
    D.Words[D.Global(22)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2123); goto B2123 end else begin D.Step(2133); goto B2133 end;
  B2133:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2142;
    D.Enter(17,D.Frame^);
    Exit;
  B2142:
    begin D.Step(2123); goto B2123 end;
  end;
begin
  case PC of
    76..208: Routine1;
    209..254: Routine2;
    255..383: Routine3;
    384..477: Routine4;
    478..523: Routine5;
    524..609: Routine6;
    630..690: Routine7;
    691..878: Routine8;
    879..1070: Routine9;
    1072..1099: Routine10;
    1111..1170: Routine11;
    1186..1226: Routine12;
    1239..1435: Routine14;
    1437..1516: Routine13;
    1518..1589: Routine15;
    1591..1658: Routine16;
    1661..1824: Routine17;
    1825..1920: Routine18;
    1922..2142: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
