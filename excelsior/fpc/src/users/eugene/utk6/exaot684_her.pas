unit ExAot684_her;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from utk6/her.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init684(var Image: TCodeModule);
procedure Run684(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init684(var Image: TCodeModule);
  const DataBytes: array[0..91] of Byte = (
    104,101,114,0,100,97,116,37,36,51,100,0,99,109,100,63,63,63,0,0,42,0,0,0,46,0,0,0,209,1,0,0,
    48,0,0,0,119,0,0,0,173,0,0,0,218,0,0,0,249,0,0,0,47,1,0,0,76,1,0,0,131,1,0,0,
    148,1,0,0,197,1,0,0,203,1,0,0,5,0,0,0,4,0,0,0,2,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'her'; Path := Name+'.pas';
    Pool := 7; Procs := 12; Code := Procs;
    Multi := 2; Extra := 14;
    Globals := 13; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 847;
    Imports[2].Target := 55;
  end end;

procedure Run684(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B48, B59, B96, B99, B116;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      48: goto B48;
      59: goto B59;
      96: goto B96;
      99: goto B99;
      116: goto B116;
    else D.Trap('invalid continuation') end;
  B48:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 < 192);
    if v5=0 then begin D.Step(99); goto B99 end else begin D.Step(59); goto B59 end;
  B59:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+1;
    D.ResultWord(v5);
    D.ResultWord(7);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := KronosDivide(v7,6,kdDiv);
    v9 := LongInt(Int64(31) - (v8));
    v10 := LongInt(Int64(v9) * (6));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := KronosDivide(v11,6,kdMod);
    v13 := LongInt(Int64(v10) + (v12));
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v6)+0)] := v14;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 96;
    D.Invoke(D.Target(3),1);
    Exit;
  B96:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B99:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Pool()+3;
    v5 := -(1);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 116;
    D.Invoke(D.Target(3),1);
    Exit;
  B116:
    D.Release(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B119, B145, B164;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      119: goto B119;
      145: goto B145;
      164: goto B164;
    else D.Trap('invalid continuation') end;
  B119:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.WritePort(29697,16);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.WritePort(29702,v3);
    D.WritePort(29697,24);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 35;
    begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>36) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.WritePort(29698,v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(145); goto B145 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,36)];
    D.WritePort(29698,v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B173, B198, B217;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      173: goto B173;
      198: goto B198;
      217: goto B217;
    else D.Trap('invalid continuation') end;
  B173:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.WritePort(29697,13);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.WritePort(29702,v3);
    D.WritePort(29697,25);
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 36;
    begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>36) then D.Trap('range');
    v3 := D.Ports[Word(29701)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(198); goto B198 end else begin D.Step(217); goto B217 end;
  B217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B218, B226, B242;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      218: goto B218;
      226: goto B226;
      242: goto B242;
    else D.Trap('invalid continuation') end;
  B218:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 36;
    begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>36) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(226); goto B226 end else begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,33)] := Byte(63);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B249, B267, B268;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      249: goto B249;
      267: goto B267;
      268: goto B268;
    else D.Trap('invalid continuation') end;
  B249:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := KronosDivide(v3,6,kdMod);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := KronosDivide(v6,6,kdDiv);
    if (v7<0) or (v7>36) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    v9 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v8) shr (v4 and 31)));
    if v9=0 then begin D.Step(268); goto B268 end else begin D.Step(267); goto B267 end;
  B267:
    D.ReturnFrame();
    Exit;
  B268:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := KronosDivide(v2,6,kdDiv);
    if (v3<0) or (v3>36) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := KronosDivide(v5,6,kdDiv);
    if (v6<0) or (v6>36) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := KronosDivide(v8,6,kdMod);
    if Cardinal(v9)>31 then D.Trap('set element');
    v10 := LongInt(Cardinal(1) shl v9);
    v11 := v7 or (v10);
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Bytes[D.ByteIndex(v13,33)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := KronosDivide(v15,6,kdMod);
    if Cardinal(v16)>31 then D.Trap('set element');
    v17 := LongInt(Cardinal(1) shl v16);
    v18 := v14 xor (v17);
    D.Bytes[D.ByteIndex(v12,33)] := Byte(v18);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B303;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      303: goto B303;
    else D.Trap('invalid continuation') end;
  B303:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(31) - (v5));
    if (v6<0) or (v6>36) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(31) - (v8));
    if (v9<0) or (v9>36) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(5) - (v11));
    if Cardinal(v12)>31 then D.Trap('set element');
    v13 := LongInt(Cardinal(1) shl v12);
    v14 := v10 or (v13);
    D.Bytes[D.ByteIndex(v4,v6)] := Byte(v14);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B332, B351, B352;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      332: goto B332;
      351: goto B351;
      352: goto B352;
    else D.Trap('invalid continuation') end;
  B332:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := KronosDivide(v3,6,kdMod);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := KronosDivide(v6,6,kdDiv);
    if (v7<0) or (v7>36) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    v9 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v8) shr (v4 and 31)));
    v10 := Ord(v9=0);
    if v10=0 then begin D.Step(352); goto B352 end else begin D.Step(351); goto B351 end;
  B351:
    D.ReturnFrame();
    Exit;
  B352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := KronosDivide(v2,6,kdDiv);
    if (v3<0) or (v3>36) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := KronosDivide(v5,6,kdDiv);
    if (v6<0) or (v6>36) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := KronosDivide(v8,6,kdMod);
    if Cardinal(v9)>31 then D.Trap('set element');
    v10 := LongInt(Cardinal(1) shl v9);
    v11 := v7 and not (v10);
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v11);
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Bytes[D.ByteIndex(v13,33)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := KronosDivide(v15,6,kdMod);
    if Cardinal(v16)>31 then D.Trap('set element');
    v17 := LongInt(Cardinal(1) shl v16);
    v18 := v14 xor (v17);
    D.Bytes[D.ByteIndex(v12,33)] := Byte(v18);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B387;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      387: goto B387;
    else D.Trap('invalid continuation') end;
  B387:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := KronosDivide(v3,6,kdMod);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := KronosDivide(v6,6,kdDiv);
    if (v7<0) or (v7>36) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    v9 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v8) shr (v4 and 31)));
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B404, B416, B419, B421, B431, B433, B443, B452;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      404: goto B404;
      416: goto B416;
      419: goto B419;
      421: goto B421;
      431: goto B431;
      433: goto B433;
      443: goto B443;
      452: goto B452;
    else D.Trap('invalid continuation') end;
  B404:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 9+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 69;
    begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 419;
    D.Enter(8,D.Frame^);
    Exit;
  B419:
    v1 := D.Argument();
    if v1=0 then begin D.Step(433); goto B433 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Pool()+5;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 431;
    D.Invoke(D.Target(2),1);
    Exit;
  B431:
    begin D.Step(443); goto B443 end;
  B433:
    v1 := D.Pool()+6;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 443;
    D.Invoke(D.Target(2),1);
    Exit;
  B443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(416); goto B416 end else begin D.Step(452); goto B452 end;
  B452:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B453;
  begin
    case PC of
      453: goto B453;
    else D.Trap('invalid continuation') end;
  B453:
    D.WritePort(29697,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B459;
  begin
    case PC of
      459: goto B459;
    else D.Trap('invalid continuation') end;
  B459:
    D.WritePort(29697,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B465, B473, B478, B494, B498, B502, B506, B510, B514, B518, B522, B526, B530, B534, B538, B542, B546, B550, B554, B558, B562, B566, B570, B574, B578, B582, B586, B590, B594, B598, B602, B606, B611, B616, B621, B626, B631, B636, B641, B646, B651, B656, B661, B664, B674, B697, B707, B716;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      465: goto B465;
      473: goto B473;
      478: goto B478;
      494: goto B494;
      498: goto B498;
      502: goto B502;
      506: goto B506;
      510: goto B510;
      514: goto B514;
      518: goto B518;
      522: goto B522;
      526: goto B526;
      530: goto B530;
      534: goto B534;
      538: goto B538;
      542: goto B542;
      546: goto B546;
      550: goto B550;
      554: goto B554;
      558: goto B558;
      562: goto B562;
      566: goto B566;
      570: goto B570;
      574: goto B574;
      578: goto B578;
      582: goto B582;
      586: goto B586;
      590: goto B590;
      594: goto B594;
      598: goto B598;
      602: goto B602;
      606: goto B606;
      611: goto B611;
      616: goto B616;
      621: goto B621;
      626: goto B626;
      631: goto B631;
      636: goto B636;
      641: goto B641;
      646: goto B646;
      651: goto B651;
      656: goto B656;
      661: goto B661;
      664: goto B664;
      674: goto B674;
      697: goto B697;
      707: goto B707;
      716: goto B716;
    else D.Trap('invalid continuation') end;
  B465:
    D.Words[D.Global(6)] := 0;
    D.WritePort(29697,14);
    PC := 473;
    D.Enter(10,D.Frame^);
    Exit;
  B473:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(8)] := 36;
    begin D.Step(478); goto B478 end;
  B478:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>36) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(3)] := v4;
    v5 := D.Words[D.Global(8)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(478); goto B478 end else begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 498;
    D.Enter(6,D.Frame^);
    Exit;
  B498:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 502;
    D.Enter(6,D.Frame^);
    Exit;
  B502:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 506;
    D.Enter(6,D.Frame^);
    Exit;
  B506:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 510;
    D.Enter(6,D.Frame^);
    Exit;
  B510:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(4);
    PC := 514;
    D.Enter(6,D.Frame^);
    Exit;
  B514:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(5);
    PC := 518;
    D.Enter(6,D.Frame^);
    Exit;
  B518:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(0);
    PC := 522;
    D.Enter(6,D.Frame^);
    Exit;
  B522:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 526;
    D.Enter(6,D.Frame^);
    Exit;
  B526:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2);
    PC := 530;
    D.Enter(6,D.Frame^);
    Exit;
  B530:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 534;
    D.Enter(6,D.Frame^);
    Exit;
  B534:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 538;
    D.Enter(6,D.Frame^);
    Exit;
  B538:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(5);
    PC := 542;
    D.Enter(6,D.Frame^);
    Exit;
  B542:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 546;
    D.Enter(6,D.Frame^);
    Exit;
  B546:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(1);
    PC := 550;
    D.Enter(6,D.Frame^);
    Exit;
  B550:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(2);
    PC := 554;
    D.Enter(6,D.Frame^);
    Exit;
  B554:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(3);
    PC := 558;
    D.Enter(6,D.Frame^);
    Exit;
  B558:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(4);
    PC := 562;
    D.Enter(6,D.Frame^);
    Exit;
  B562:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(5);
    PC := 566;
    D.Enter(6,D.Frame^);
    Exit;
  B566:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(3);
    PC := 570;
    D.Enter(6,D.Frame^);
    Exit;
  B570:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(4);
    PC := 574;
    D.Enter(6,D.Frame^);
    Exit;
  B574:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(5);
    PC := 578;
    D.Enter(6,D.Frame^);
    Exit;
  B578:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(5);
    PC := 582;
    D.Enter(6,D.Frame^);
    Exit;
  B582:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(4);
    PC := 586;
    D.Enter(6,D.Frame^);
    Exit;
  B586:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(3);
    PC := 590;
    D.Enter(6,D.Frame^);
    Exit;
  B590:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2);
    PC := 594;
    D.Enter(6,D.Frame^);
    Exit;
  B594:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(1);
    PC := 598;
    D.Enter(6,D.Frame^);
    Exit;
  B598:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(0);
    PC := 602;
    D.Enter(6,D.Frame^);
    Exit;
  B602:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(1);
    PC := 606;
    D.Enter(6,D.Frame^);
    Exit;
  B606:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2);
    PC := 611;
    D.Enter(6,D.Frame^);
    Exit;
  B611:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(3);
    PC := 616;
    D.Enter(6,D.Frame^);
    Exit;
  B616:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(4);
    PC := 621;
    D.Enter(6,D.Frame^);
    Exit;
  B621:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(5);
    PC := 626;
    D.Enter(6,D.Frame^);
    Exit;
  B626:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(4);
    PC := 631;
    D.Enter(6,D.Frame^);
    Exit;
  B631:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(3);
    PC := 636;
    D.Enter(6,D.Frame^);
    Exit;
  B636:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(2);
    PC := 641;
    D.Enter(6,D.Frame^);
    Exit;
  B641:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(1);
    PC := 646;
    D.Enter(6,D.Frame^);
    Exit;
  B646:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(19);
    D.ResultWord(0);
    PC := 651;
    D.Enter(6,D.Frame^);
    Exit;
  B651:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(5);
    PC := 656;
    D.Enter(6,D.Frame^);
    Exit;
  B656:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(5);
    PC := 661;
    D.Enter(6,D.Frame^);
    Exit;
  B661:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 664;
    D.Enter(2,D.Frame^);
    Exit;
  B664:
    v1 := D.Words[D.Global(2)];
    v2 := D.Bytes[D.ByteIndex(v1,31)];
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(3)] := 31;
    D.Words[D.Global(8)] := 1;
    begin D.Step(674); goto B674 end;
  B674:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>36) then D.Trap('range');
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) - (1));
    if (v5<0) or (v5>36) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Words[D.Global(3)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Global(3)] := v8;
    v9 := D.Words[D.Global(8)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(674); goto B674 end else begin D.Step(697); goto B697 end;
  B697:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(7)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v2);
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(8)] := 9999;
    begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(707); goto B707 end else begin D.Step(716); goto B716 end;
  B716:
    begin D.Step(661); goto B661 end;
  end;
begin
  case PC of
    48..116: Routine1;
    119..164: Routine2;
    173..217: Routine3;
    218..242: Routine4;
    249..268: Routine5;
    303..303: Routine6;
    332..352: Routine7;
    387..387: Routine8;
    404..452: Routine9;
    453..453: Routine10;
    459..459: Routine11;
    465..716: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
