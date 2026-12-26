unit ExAot82_LEXICON;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv/LEXICON.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init82(var Image: TCodeModule);
procedure Run82(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init82(var Image: TCodeModule);
  const DataBytes: array[0..315] of Byte = (
    76,69,88,73,67,79,78,0,92,110,0,0,32,32,32,34,76,69,88,73,67,79,78,34,32,32,32,108,101,120,105,99,
    111,110,115,32,100,114,105,118,101,114,32,112,114,111,103,114,97,109,32,32,32,32,40,99,41,32,75,82,79,78,79,83,
    92,110,0,0,117,115,97,103,101,58,92,110,0,0,0,0,32,32,32,32,38,32,76,69,88,73,67,79,78,32,32,100,
    101,118,105,99,101,95,110,97,109,101,32,70,73,76,69,48,32,70,73,76,69,49,32,46,46,46,46,92,110,0,0,0,
    92,110,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,76,101,111,44,32,74,97,110,32,49,57,32,57,48,92,110,0,0,0,99,97,110,39,
    116,32,37,115,32,102,105,108,101,32,34,37,115,34,58,32,37,48,52,104,104,92,110,0,114,0,0,0,111,112,101,110,
    0,0,0,0,114,101,97,100,0,0,0,0,99,108,111,115,101,0,0,0,167,3,0,0,175,3,0,0,0,0,0,0,
    0,0,0,0,100,101,102,105,110,101,32,100,114,105,118,101,114,0,0,0,32,0,0,0,174,4,0,0,28,0,0,0,
    92,0,0,0,215,0,0,0,218,1,0,0,117,3,0,0,202,3,0,0,4,0,0,0,2,0,0,0);

  begin with Image do begin
    Name := 'LEXICON'; Path := Name+'.pas';
    Pool := 70; Procs := 7; Code := Procs;
    Multi := 1; Extra := 2;
    Globals := 18; SetLength(Imports,11);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 0;
    Imports[1].Target := 32;
    Imports[2].Target := 34;
    Imports[3].Target := 45;
    Imports[4].Target := 7;
    Imports[5].Target := 36;
    Imports[6].Target := 37;
    Imports[7].Target := 46;
    Imports[8].Target := 56;
    Imports[9].Target := 58;
    Imports[10].Target := 50;
  end end;

procedure Run82(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28, B32, B38, B49, B59, B70, B80, B91;
  var v1, v2: LongInt;
  begin
    case PC of
      28: goto B28;
      32: goto B32;
      38: goto B38;
      49: goto B49;
      59: goto B59;
      70: goto B70;
      80: goto B80;
      91: goto B91;
    else D.Trap('invalid continuation') end;
  B28:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(2);
    begin D.Step(32); goto B32 end;
  B32:
    v1 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    PC := 38;
    D.Invoke(D.Target(7),5);
    Exit;
  B38:
    v1 := D.Pool()+3;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(54);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 49;
    D.Invoke(D.Target(7),5);
    Exit;
  B49:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 59;
    D.Invoke(D.Target(7),5);
    Exit;
  B59:
    v1 := D.Pool()+20;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 70;
    D.Invoke(D.Target(7),5);
    Exit;
  B70:
    v1 := D.Pool()+32;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 80;
    D.Invoke(D.Target(7),5);
    Exit;
  B80:
    v1 := D.Pool()+33;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 91;
    D.Invoke(D.Target(7),5);
    Exit;
  B91:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B92, B101, B110, B114, B121, B122, B126, B133, B138, B149, B155, B165, B172, B177, B184, B187, B192, B201;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      92: goto B92;
      101: goto B101;
      110: goto B110;
      114: goto B114;
      121: goto B121;
      122: goto B122;
      126: goto B126;
      133: goto B133;
      138: goto B138;
      149: goto B149;
      155: goto B155;
      165: goto B165;
      172: goto B172;
      177: goto B177;
      184: goto B184;
      187: goto B187;
      192: goto B192;
      201: goto B201;
    else D.Trap('invalid continuation') end;
  B92:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(2147483520);
    begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(3)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    v2 := D.Argument();
    if (v2<0) or (v2>v1) then D.Trap('range');
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.ResultWord(v5);
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Argument();
    v2 := D.Argument();
    D.ForwardWords(v2,v1,2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(122); goto B122 end else begin D.Step(121); goto B121 end;
  B121:
    D.ReturnFrame();
    Exit;
  B122:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(192); goto B192 end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(149); goto B149 end else begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (8));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 149;
    D.Invoke(D.Target(5),3);
    Exit;
  B149:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 30);
    if v5=0 then begin D.Step(177); goto B177 end else begin D.Step(165); goto B165 end;
  B165:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(177); goto B177 end else begin D.Step(172); goto B172 end;
  B172:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(155); goto B155 end;
  B177:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(187); goto B187 end else begin D.Step(184); goto B184 end;
  B184:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(187); goto B187 end;
  B187:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(126); goto B126 end;
  B192:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 201;
    D.Invoke(D.Target(5),3);
    Exit;
  B201:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Check(D.Frame^+9);
    D.ForwardWords(v6,v7,2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B215, B227, B239, B286, B292, B313, B316, B335, B342, B365, B369, B375, B396, B413, B418, B419, B442, B448, B469, B471, B473;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      215: goto B215;
      227: goto B227;
      239: goto B239;
      286: goto B286;
      292: goto B292;
      313: goto B313;
      316: goto B316;
      335: goto B335;
      342: goto B342;
      365: goto B365;
      369: goto B369;
      375: goto B375;
      396: goto B396;
      413: goto B413;
      418: goto B418;
      419: goto B419;
      442: goto B442;
      448: goto B448;
      469: goto B469;
      471: goto B471;
      473: goto B473;
    else D.Trap('invalid continuation') end;
  B215:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 < v5);
    if v6=0 then begin D.Step(239); goto B239 end else begin D.Step(227); goto B227 end;
  B227:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(16);
    PC := 239;
    D.Invoke(D.Target(5),3);
    Exit;
  B239:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 2147483520;
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(3)];
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := LongInt(Cardinal(v9) shl (2 and 31));
    v12 := LongInt(Int64(v8) + (v11));
    v13 := LongInt(Int64(v12) + (2));
    v14 := LongInt(Int64(v13) + (1));
    v15 := -(1);
    D.Words[D.Check(Int64(v14)+0)] := v15;
    D.Words[D.Check(Int64(v13)+0)] := 2147483520;
    v16 := D.Check(D.Frame^+7);
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Pool()+54;
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    D.ResultWord(1);
    PC := 286;
    D.Invoke(D.Target(6),1);
    Exit;
  B286:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(316); goto B316 end else begin D.Step(292); goto B292 end;
  B292:
    v1 := D.Pool()+47;
    v2 := D.Reserve(0);
    v3 := D.Pool()+55;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(6),9);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 313;
    D.Invoke(D.Target(7),5);
    Exit;
  B313:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B316:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := -(1);
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 335;
    D.Invoke(D.Target(6),18);
    Exit;
  B335:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 342;
    D.Invoke(D.Target(5),3);
    Exit;
  B342:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(3)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v6)+1)];
    v9 := LongInt(Int64(v8) + (4));
    v10 := SarLongInt(v9,2 and 31);
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v1);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.SaveValues();
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v12);
    PC := 365;
    D.Invoke(D.Target(6),18);
    Exit;
  B365:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 369;
    D.Invoke(D.Target(6),34);
    Exit;
  B369:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(419); goto B419 end else begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Pool()+47;
    v2 := D.Reserve(0);
    v3 := D.Pool()+57;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(6),9);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 396;
    D.Invoke(D.Target(7),5);
    Exit;
  B396:
    D.Release(3);
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 413;
    D.Invoke(D.Target(5),3);
    Exit;
  B413:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 418;
    D.Invoke(D.Target(6),3);
    Exit;
  B418:
    D.ReturnFrame();
    Exit;
  B419:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Cardinal(v2) shl (2 and 31));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(3)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := LongInt(Cardinal(v7) shl (2 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    v11 := D.Words[D.Check(Int64(v10)+1)];
    v12 := D.Check(v5);
    if (v11<0) or (v11>D.Words[D.Check(v12+1)]) then D.Trap('dynamic array range');
    v13 := D.Words[v12];
    D.Bytes[D.ByteIndex(v13,v11)] := Byte(0);
    v14 := D.Check(D.Frame^+7);
    D.ResultWord(v14);
    PC := 442;
    D.Invoke(D.Target(6),3);
    Exit;
  B442:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(471); goto B471 end else begin D.Step(448); goto B448 end;
  B448:
    v1 := D.Pool()+47;
    v2 := D.Reserve(0);
    v3 := D.Pool()+59;
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v4);
    v5 := D.ExternalWord(D.Target(6),9);
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 469;
    D.Invoke(D.Target(7),5);
    Exit;
  B469:
    D.Release(3);
    begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 473;
    D.Enter(2,D.Frame^);
    Exit;
  B473:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B474, B532, B537, B541, B547, B553, B563, B568, B574, B580, B585, B599, B606, B620, B627, B634, B651, B663, B669, B673, B683, B688, B698, B701, B708, B714, B719, B735, B758, B760, B773, B791, B796, B819, B825, B835, B842, B845, B850, B865, B874, B880;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      474: goto B474;
      532: goto B532;
      537: goto B537;
      541: goto B541;
      547: goto B547;
      553: goto B553;
      563: goto B563;
      568: goto B568;
      574: goto B574;
      580: goto B580;
      585: goto B585;
      599: goto B599;
      606: goto B606;
      620: goto B620;
      627: goto B627;
      634: goto B634;
      651: goto B651;
      663: goto B663;
      669: goto B669;
      673: goto B673;
      683: goto B683;
      688: goto B688;
      698: goto B698;
      701: goto B701;
      708: goto B708;
      714: goto B714;
      719: goto B719;
      735: goto B735;
      758: goto B758;
      760: goto B760;
      773: goto B773;
      791: goto B791;
      796: goto B796;
      819: goto B819;
      825: goto B825;
      835: goto B835;
      842: goto B842;
      845: goto B845;
      850: goto B850;
      865: goto B865;
      874: goto B874;
      880: goto B880;
    else D.Trap('invalid continuation') end;
  B474:
    D.SaveValues();
    D.Reserve(12);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+20)] := v3;
    v4 := D.Check(D.Frame^+10);
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Global(3)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v5) + (v8));
    D.ForwardWords(v4,v9,2);
    v10 := D.Check(D.Frame^+12);
    v11 := D.Words[D.Global(2)];
    v12 := D.Words[D.Check(D.Frame^-1)];
    v13 := D.Words[D.Global(3)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := LongInt(Cardinal(v12) shl (2 and 31));
    v15 := LongInt(Int64(v11) + (v14));
    v16 := LongInt(Int64(v15) + (2));
    D.ForwardWords(v10,v16,2);
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v17)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v19)+0)] := 0;
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v20)+0)] := 0;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := Ord(v22 = 2147483520);
    if v23=0 then begin D.Step(537); goto B537 end else begin D.Step(532); goto B532 end;
  B532:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 163;
    D.ReturnFrame();
    Exit;
  B537:
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(541); goto B541 end;
  B541:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(880); goto B880 end else begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(568); goto B568 end else begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(553); goto B553 end;
  B568:
    D.Words[D.Check(D.Frame^+18)] := 0;
    D.Words[D.Check(D.Frame^+19)] := 0;
    begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 > 15);
    if v2=0 then begin D.Step(585); goto B585 end else begin D.Step(580); goto B580 end;
  B580:
    D.Words[D.Check(D.Frame^+18)] := 0;
    begin D.Step(663); goto B663 end;
  B585:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+16)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(48 <= v5);
    if v6=0 then begin D.Step(620); goto B620 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(620); goto B620 end else begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) - (48));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    begin D.Step(651); goto B651 end;
  B620:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(65 <= v1);
    if v2=0 then begin D.Step(663); goto B663 end else begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(663); goto B663 end else begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(D.Frame^+18)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := LongInt(Int64(v3) - (65));
    v5 := LongInt(Int64(v4) + (10));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    D.Words[D.Check(D.Frame^+19)] := 1;
    begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+18)] := v2;
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+14)] := v4;
    begin D.Step(574); goto B574 end;
  B663:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(874); goto B874 end else begin D.Step(669); goto B669 end;
  B669:
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(688); goto B688 end else begin D.Step(673); goto B673 end;
  B673:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 104);
    if v5=0 then begin D.Step(688); goto B688 end else begin D.Step(683); goto B683 end;
  B683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 139;
    D.ReturnFrame();
    Exit;
  B688:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 104);
    if v5=0 then begin D.Step(701); goto B701 end else begin D.Step(698); goto B698 end;
  B698:
    D.Words[D.Check(D.Frame^+19)] := 1;
    begin D.Step(701); goto B701 end;
  B701:
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Words[D.Check(D.Frame^+19)];
    if v1=0 then begin D.Step(760); goto B760 end else begin D.Step(708); goto B708 end;
  B708:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(719); goto B719 end else begin D.Step(714); goto B714 end;
  B714:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 139;
    D.ReturnFrame();
    Exit;
  B719:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+15)] := 0;
    v2 := D.Words[D.Check(D.Frame^+18)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+21)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(819); goto B819 end else begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := v2 or (v5);
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+21)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(735); goto B735 end else begin D.Step(758); goto B758 end;
  B758:
    begin D.Step(819); goto B819 end;
  B760:
    D.Words[D.Check(D.Frame^+15)] := 0;
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(819); goto B819 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v2) - (v5));
    v7 := KronosDivide(v6,10,kdDiv);
    v8 := D.Words[D.Check(D.Frame^+17)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(796); goto B796 end else begin D.Step(791); goto B791 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 139;
    D.ReturnFrame();
    Exit;
  B796:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    if (v4<0) or (v4>15) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+17)] := v6;
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+21)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(773); goto B773 end else begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(874); goto B874 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(842); goto B842 end else begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(845); goto B845 end;
  B842:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(865); goto B865 end else begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+13)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v2)+(v4))];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v6) - (v8));
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B865:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B874:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(541); goto B541 end;
  B880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 143;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B885, B909, B914, B932, B935, B943, B961, B964;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      885: goto B885;
      909: goto B909;
      914: goto B914;
      932: goto B932;
      935: goto B935;
      943: goto B943;
      961: goto B961;
      964: goto B964;
    else D.Trap('invalid continuation') end;
  B885:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+61;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (255);
    v8 := Ord(v7 <> 7);
    if v8=0 then begin D.Step(914); goto B914 end else begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 133;
    D.ReturnFrame();
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := SarLongInt(v5,8 and 31);
    v7 := Ord((v6>=0) and (v6<=1));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(964); goto B964 end else begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B935:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 4998488;
    D.ReturnFrame();
    Exit;
  B943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (4));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (5));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (6));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (2));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    PC := 961;
    D.Enter(4,D.Frame^);
    Exit;
  B961:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B964:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 133;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B970, B980, B1011, B1016, B1022, B1024, B1039, B1040, B1044, B1046, B1053, B1072, B1077, B1096, B1126, B1132, B1151, B1157, B1165, B1175, B1184, B1197;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      970: goto B970;
      980: goto B980;
      1011: goto B1011;
      1016: goto B1016;
      1022: goto B1022;
      1024: goto B1024;
      1039: goto B1039;
      1040: goto B1040;
      1044: goto B1044;
      1046: goto B1046;
      1053: goto B1053;
      1072: goto B1072;
      1077: goto B1077;
      1096: goto B1096;
      1126: goto B1126;
      1132: goto B1132;
      1151: goto B1151;
      1157: goto B1157;
      1165: goto B1165;
      1175: goto B1175;
      1184: goto B1184;
      1197: goto B1197;
    else D.Trap('invalid continuation') end;
  B970:
    D.Reserve(4);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(2);
    PC := 980;
    D.Invoke(D.Target(5),7);
    Exit;
  B980:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v4 := D.Words[D.Global(4)];
    v5 := D.ExternalWord(D.Target(8),2);
    v6 := D.ExternalWord(D.Target(8),3);
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := LongInt(Int64(0) + (0));
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v8)+1)];
    D.ResultWord(v4);
    D.ResultWord(7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1011;
    D.Invoke(D.Target(9),3);
    Exit;
  B1011:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1016;
    D.Invoke(D.Target(9),1);
    Exit;
  B1016:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    v2 := Ord(v1 > 6);
    if v2=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1022); goto B1022 end;
  B1022:
    D.Words[D.Global(5)] := 6;
    begin D.Step(1024); goto B1024 end;
  B1024:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>7) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v4 := D.ExternalWord(D.Target(8),3);
    v5 := Ord(v4 < 1);
    if v5=0 then begin D.Step(1044); goto B1044 end else begin D.Step(1039); goto B1039 end;
  B1039:
    PC := 1040;
    D.Enter(1,D.Frame^);
    Exit;
  B1040:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1044:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(1046); goto B1046 end;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(8),3);
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1077); goto B1077 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.ExternalWord(D.Target(8),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(8),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    D.ResultWord(v2);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1072;
    D.Enter(3,D.Frame^);
    Exit;
  B1072:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1046); goto B1046 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+63;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v4 := D.ExternalWord(D.Target(8),3);
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1184); goto B1184 end else begin D.Step(1096); goto B1096 end;
  B1096:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(48) + (v3));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Reserve(2);
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 7;
    v7 := D.Pool()+64;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Token(0,5);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(256);
    D.ResultWord(v9);
    PC := 1126;
    D.Invoke(D.Target(1),33);
    Exit;
  B1126:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    if v1=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Pool()+47;
    v2 := D.Reserve(0);
    v3 := D.Pool()+65;
    D.Store(v3);
    v4 := D.Words[D.Global(4)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1151;
    D.Invoke(D.Target(7),5);
    Exit;
  B1151:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 1165;
    D.Invoke(D.Target(9),2);
    Exit;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Pool()+69;
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1175;
    D.Invoke(D.Target(9),2);
    Exit;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1096); goto B1096 end else begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.ExternalWord(D.Target(4),1);
    v2 := D.Check(Int64(v1)+22);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(79);
    D.ResultWord(1);
    PC := 1197;
    D.Invoke(D.Target(4),4);
    Exit;
  B1197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1198, B1210, B1211, B1214, B1215, B1218, B1221, B1226;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1198: goto B1198;
      1210: goto B1210;
      1211: goto B1211;
      1214: goto B1214;
      1215: goto B1215;
      1218: goto B1218;
      1221: goto B1221;
      1226: goto B1226;
    else D.Trap('invalid continuation') end;
  B1198:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    v2 := D.ExternalWord(D.Target(8),3);
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1214); goto B1214 end else begin D.Step(1210); goto B1210 end;
  B1210:
    PC := 1211;
    D.Enter(1,D.Frame^);
    Exit;
  B1211:
    D.Finished^ := True;
    Exit;
  B1214:
    PC := 1215;
    D.Enter(6,D.Frame^);
    Exit;
  B1215:
    PC := 1218;
    D.Invoke(D.Target(4),8);
    Exit;
  B1218:
    PC := 1221;
    D.Invoke(D.Target(11),1);
    Exit;
  B1221:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1226;
    D.Invoke(D.Target(11),9);
    Exit;
  B1226:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..91: Routine1;
    92..201: Routine2;
    215..473: Routine3;
    474..880: Routine4;
    885..964: Routine5;
    970..1197: Routine6;
    1198..1226: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
