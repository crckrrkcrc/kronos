unit ExAot579_Heap;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib286p/Heap.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init579(var Image: TCodeModule);
procedure Run579(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init579(var Image: TCodeModule);
  const DataBytes: array[0..55] of Byte = (
    72,101,97,112,0,0,0,0,9,2,0,0,48,0,0,0,72,0,0,0,80,0,0,0,100,0,0,0,239,0,0,0,
    167,1,0,0,234,1,0,0,238,1,0,0,242,1,0,0,244,1,0,0,246,1,0,0);

  begin with Image do begin
    Name := 'Heap'; Path := Name+'.pas';
    Pool := 2; Procs := 12; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 862;
    Imports[2].Target := 56;
  end end;

procedure Run579(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B48, B55, B60, B66, B71;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      48: goto B48;
      55: goto B55;
      60: goto B60;
      66: goto B66;
      71: goto B71;
    else D.Trap('invalid continuation') end;
  B48:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 55;
    D.Enter(4,D.Frame^);
    Exit;
  B55:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(71); goto B71 end else begin D.Step(60); goto B60 end;
  B60:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(71); goto B71 end else begin D.Step(66); goto B66 end;
  B66:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B71:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B72, B79;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      72: goto B72;
      79: goto B79;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 79;
    D.Enter(5,D.Frame^);
    Exit;
  B79:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B80, B86, B94, B99;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      80: goto B80;
      86: goto B86;
      94: goto B94;
      99: goto B99;
    else D.Trap('invalid continuation') end;
  B80:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 86;
    D.Enter(6,D.Frame^);
    Exit;
  B86:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(99); goto B99 end else begin D.Step(94); goto B94 end;
  B94:
    D.ResultWord(128);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B99:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B100, B113, B117, B120, B126, B130, B141, B144, B151, B174, B183, B232;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      100: goto B100;
      113: goto B113;
      117: goto B117;
      120: goto B120;
      126: goto B126;
      130: goto B130;
      141: goto B141;
      144: goto B144;
      151: goto B151;
      174: goto B174;
      183: goto B183;
      232: goto B232;
    else D.Trap('invalid continuation') end;
  B100:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(117); goto B117 end else begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B117:
    v1 := D.Global(6);
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(130); goto B130 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B130:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 8733497);
    if v4=0 then begin D.Step(144); goto B144 end else begin D.Step(141); goto B141 end;
  B141:
    D.Trap('TRAP 72');
    Exit;
  B144:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(174); goto B174 end else begin D.Step(151); goto B151 end;
  B151:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v6)+1)] := 2147483520;
    v7 := D.Global(8);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (3));
    Dec(D.Words[D.Check(v7)],v9);
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v11) + (3));
    D.Words[D.Check(Int64(v10)+0)] := v12;
    D.ReturnFrame();
    Exit;
  B174:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(232); goto B232 end else begin D.Step(183); goto B183 end;
  B183:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (3));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v12)+0)] := 8733497;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    D.Words[D.Check(Int64(v14)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v17)+1)] := 2147483520;
    v18 := D.Words[D.Check(D.Frame^+6)];
    v19 := D.Words[D.Check(Int64(v18)+0)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(Int64(v20)+2)];
    v22 := D.Words[D.Check(D.Frame^+4)];
    v23 := LongInt(Int64(v21) - (v22));
    v24 := LongInt(Int64(v23) - (3));
    D.Words[D.Check(Int64(v19)+2)] := v24;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v25)+2)] := v26;
    v27 := D.Global(8);
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := LongInt(Int64(v28) + (3));
    Dec(D.Words[D.Check(v27)],v29);
    D.ReturnFrame();
    Exit;
  B232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(120); goto B120 end;
  end;
  procedure Routine5;
  label B239, B252, B256, B274, B277, B283, B286, B292, B295, B315, B322, B328, B355, B362, B374, B396, B403;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      239: goto B239;
      252: goto B252;
      256: goto B256;
      274: goto B274;
      277: goto B277;
      283: goto B283;
      286: goto B286;
      292: goto B292;
      295: goto B295;
      315: goto B315;
      322: goto B322;
      328: goto B328;
      355: goto B355;
      362: goto B362;
      374: goto B374;
      396: goto B396;
      403: goto B403;
    else D.Trap('invalid continuation') end;
  B239:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(256); goto B256 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (3));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v6 <> 8733497);
    if v7=0 then begin D.Step(277); goto B277 end else begin D.Step(274); goto B274 end;
  B274:
    D.Trap('TRAP 72');
    Exit;
  B277:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(286); goto B286 end else begin D.Step(283); goto B283 end;
  B283:
    D.Trap('TRAP 72');
    Exit;
  B286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(295); goto B295 end else begin D.Step(292); goto B292 end;
  B292:
    D.Trap('TRAP 72');
    Exit;
  B295:
    v1 := D.Global(8);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (3));
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(3) + (v6));
    v8 := LongInt(Int64(v5) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Global(6);
    D.Words[D.Check(D.Frame^+7)] := v9;
    begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(403); goto B403 end else begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(355); goto B355 end else begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(3) + (v6));
    v8 := LongInt(Int64(v3) + (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(3) + (v12));
    v14 := LongInt(Int64(v9) + (v13));
    D.Words[D.Check(D.Frame^+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    D.Words[D.Check(Int64(v15)+0)] := v17;
    begin D.Step(315); goto B315 end;
  B355:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(403); goto B403 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(3) + (v6));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := Ord(v1 = v8);
    if v9=0 then begin D.Step(396); goto B396 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(3) + (v8));
    v10 := LongInt(Int64(v5) + (v9));
    D.Words[D.Check(D.Frame^+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    begin D.Step(315); goto B315 end;
  B396:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(315); goto B315 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := 8733497;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+2)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B423, B441, B446, B451, B452, B457, B462, B469, B471, B478, B481;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      423: goto B423;
      441: goto B441;
      446: goto B446;
      451: goto B451;
      452: goto B452;
      457: goto B457;
      462: goto B462;
      469: goto B469;
      471: goto B471;
      478: goto B478;
      481: goto B481;
    else D.Trap('invalid continuation') end;
  B423:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) * (v2));
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) * (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Check(D.Frame^+8);
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 441;
    D.Enter(4,D.Frame^);
    Exit;
  B441:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(478); goto B478 end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(452); goto B452 end else begin D.Step(451); goto B451 end;
  B451:
    D.ReturnFrame();
    Exit;
  B452:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(478); goto B478 end else begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(471); goto B471 end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 469;
    D.Invoke(D.Target(3),1);
    Exit;
  B469:
    begin D.Step(478); goto B478 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 478;
    D.Invoke(D.Target(3),1);
    Exit;
  B478:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 481;
    D.Enter(5,D.Frame^);
    Exit;
  B481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B490;
  var v1, v2: LongInt;
  begin
    case PC of
      490: goto B490;
    else D.Trap('invalid continuation') end;
  B490:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B494;
  var v1, v2: LongInt;
  begin
    case PC of
      494: goto B494;
    else D.Trap('invalid continuation') end;
  B494:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(4)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B498;
  var v1: LongInt;
  begin
    case PC of
      498: goto B498;
    else D.Trap('invalid continuation') end;
  B498:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B500;
  var v1: LongInt;
  begin
    case PC of
      500: goto B500;
    else D.Trap('invalid continuation') end;
  B500:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B502;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      502: goto B502;
    else D.Trap('invalid continuation') end;
  B502:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(Int64(v10) - (v12));
    D.Words[D.Check(Int64(v8)+0)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B521;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      521: goto B521;
    else D.Trap('invalid continuation') end;
  B521:
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(5)] := 100;
    D.Words[D.Global(4)] := 100;
    D.Words[D.Global(7)] := 393216;
    D.Words[D.Global(8)] := 393216;
    D.Words[D.Global(6)] := 269484032;
    D.Words[D.Check(Int64(269484032)+0)] := 8733497;
    v1 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(Int64(v3) - (3));
    D.Words[D.Check(Int64(v2)+2)] := v4;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..71: Routine1;
    72..79: Routine2;
    80..99: Routine3;
    100..232: Routine4;
    239..403: Routine5;
    423..481: Routine6;
    490..490: Routine7;
    494..494: Routine8;
    498..498: Routine9;
    500..500: Routine10;
    502..502: Routine11;
    521..521: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
