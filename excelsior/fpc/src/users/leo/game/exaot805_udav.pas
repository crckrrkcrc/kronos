unit ExAot805_udav;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/udav.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init805(var Image: TCodeModule);
procedure Run805(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init805(var Image: TCodeModule);
  const DataBytes: array[0..647] of Byte = (
    117,100,97,118,0,0,0,0,46,117,100,97,118,46,112,105,99,116,0,0,46,117,100,97,118,46,37,100,0,0,0,0,
    247,4,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,249,4,0,0,52,5,0,0,22,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,242,4,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,52,5,0,0,
    218,4,0,0,225,4,0,0,237,4,0,0,231,4,0,0,76,101,118,101,108,32,37,50,100,58,32,89,111,117,114,32,
    114,101,115,117,108,116,32,37,52,100,32,115,116,101,112,115,92,110,0,0,0,0,0,0,46,117,100,97,118,46,98,101,
    115,116,0,0,46,117,100,97,118,46,98,101,115,116,0,0,0,0,0,0,0,0,0,0,76,101,118,101,108,32,37,50,
    100,58,32,67,104,97,109,112,105,111,110,32,37,56,115,44,32,37,52,100,32,115,116,101,112,115,0,0,80,108,97,121,
    101,114,0,0,99,6,0,0,60,0,0,0,195,0,0,0,241,0,0,0,111,1,0,0,205,1,0,0,251,1,0,0,
    101,2,0,0,161,2,0,0,131,3,0,0,221,3,0,0,20,4,0,0,57,5,0,0,194,4,0,0,144,5,0,0,
    16,0,0,0,4,0,0,0,13,0,0,0,20,0,0,0,10,0,0,0,0,1,0,0,5,0,0,0,64,1,0,0,
    2,0,0,0,214,6,0,0);

  begin with Image do begin
    Name := 'udav'; Path := Name+'.pas';
    Pool := 137; Procs := 15; Code := Procs;
    Multi := 5; Extra := 2350;
    Globals := 28; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 856;
    Imports[1].Target := 845;
    Imports[2].Target := 848;
    Imports[3].Target := 849;
    Imports[4].Target := 846;
    Imports[5].Target := 863;
    Imports[6].Target := 847;
    Imports[7].Target := 859;
    Imports[8].Target := 866;
    Imports[9].Target := 267;
  end end;

procedure Run805(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B60, B91, B99, B103, B107, B194;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41, v42, v43, v44, v45: LongInt;
  begin
    case PC of
      60: goto B60;
      91: goto B91;
      99: goto B99;
      103: goto B103;
      107: goto B107;
      194: goto B194;
    else D.Trap('invalid continuation') end;
  B60:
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
    if v11=0 then begin D.Step(99); goto B99 end else begin D.Step(91); goto B91 end;
  B91:
    D.Words[D.Check(D.Frame^+10)] := -65536;
    begin D.Step(103); goto B103 end;
  B99:
    D.Words[D.Check(D.Frame^+10)] := 65535;
    begin D.Step(103); goto B103 end;
  B103:
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 7;
    begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v2) + (v3));
    if (v4<0) or (v4>299) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v4)*25);
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>24) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Global(4)];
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
    v19 := D.Words[D.Global(5)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    if (v20<0) or (v20>19) then D.Trap('range');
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
    v33 := D.Words[D.Global(5)];
    v34 := D.Words[D.Check(D.Frame^+5)];
    if (v34<0) or (v34>19) then D.Trap('range');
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
    if v45=0 then begin D.Step(107); goto B107 end else begin D.Step(194); goto B194 end;
  B194:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B195, B218, B229, B240;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      195: goto B195;
      218: goto B218;
      229: goto B229;
      240: goto B240;
    else D.Trap('invalid continuation') end;
  B195:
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
    PC := 218;
    D.Enter(1,D.Frame^);
    Exit;
  B218:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(8);
    PC := 229;
    D.Invoke(D.Target(1),5);
    Exit;
  B229:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (5 and 31));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(8);
    PC := 240;
    D.Invoke(D.Target(1),5);
    Exit;
  B240:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B241, B252, B268, B274, B309, B315, B324, B333, B342, B354, B366;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      241: goto B241;
      252: goto B252;
      268: goto B268;
      274: goto B274;
      309: goto B309;
      315: goto B315;
      324: goto B324;
      333: goto B333;
      342: goto B342;
      354: goto B354;
      366: goto B366;
    else D.Trap('invalid continuation') end;
  B241:
    D.Reserve(4);
    v1 := D.Reserve(25);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 24;
    begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(252); goto B252 end else begin D.Step(268); goto B268 end;
  B268:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 299;
    begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>299) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*25);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v3,v4,25);
    v5 := D.Words[D.Global(4)];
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
    if v12=0 then begin D.Step(274); goto B274 end else begin D.Step(309); goto B309 end;
  B309:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 1749;
    begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    if v3=0 then begin D.Step(333); goto B333 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 333;
    D.Enter(1,D.Frame^);
    Exit;
  B333:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(315); goto B315 end else begin D.Step(342); goto B342 end;
  B342:
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(800);
    D.ResultWord(300);
    PC := 354;
    D.Invoke(D.Target(1),5);
    Exit;
  B354:
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(800);
    D.ResultWord(300);
    PC := 366;
    D.Invoke(D.Target(1),5);
    Exit;
  B366:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B367, B375, B394, B403, B416, B427, B442, B451, B460;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      367: goto B367;
      375: goto B375;
      394: goto B394;
      403: goto B403;
      416: goto B416;
      427: goto B427;
      442: goto B442;
      451: goto B451;
      460: goto B460;
    else D.Trap('invalid continuation') end;
  B367:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 7;
    begin D.Step(375); goto B375 end;
  B375:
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
    begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v4) shr (v1 and 31)));
    if v5=0 then begin D.Step(416); goto B416 end else begin D.Step(403); goto B403 end;
  B403:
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
    begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (8));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v5) shr (v1 and 31)));
    if v6=0 then begin D.Step(442); goto B442 end else begin D.Step(427); goto B427 end;
  B427:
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
    begin D.Step(442); goto B442 end;
  B442:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(394); goto B394 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(375); goto B375 end else begin D.Step(460); goto B460 end;
  B460:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B461, B469, B506;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      461: goto B461;
      469: goto B469;
      506: goto B506;
    else D.Trap('invalid continuation') end;
  B461:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(469); goto B469 end;
  B469:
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
    if v18=0 then begin D.Step(469); goto B469 end else begin D.Step(506); goto B506 end;
  B506:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B507, B516, B523, B529, B539, B547, B557, B565, B575, B587, B592;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      507: goto B507;
      516: goto B516;
      523: goto B523;
      529: goto B529;
      539: goto B539;
      547: goto B547;
      557: goto B557;
      565: goto B565;
      575: goto B575;
      587: goto B587;
      592: goto B592;
    else D.Trap('invalid continuation') end;
  B507:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(592); goto B592 end else begin D.Step(523); goto B523 end;
  B523:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(592); goto B592 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 46);
    if v5=0 then begin D.Step(547); goto B547 end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(587); goto B587 end;
  B547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 58);
    if v5=0 then begin D.Step(565); goto B565 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(587); goto B587 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 42);
    if v5=0 then begin D.Step(587); goto B587 end else begin D.Step(575); goto B575 end;
  B575:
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
    begin D.Step(587); goto B587 end;
  B587:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(516); goto B516 end;
  B592:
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
  label B613, B619, B626, B635, B639, B655, B662, B672;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      613: goto B613;
      619: goto B619;
      626: goto B626;
      635: goto B635;
      639: goto B639;
      655: goto B655;
      662: goto B662;
      672: goto B672;
    else D.Trap('invalid continuation') end;
  B613:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 626;
    D.Invoke(D.Target(7),5);
    Exit;
  B626:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3 <> 45);
    if v4=0 then begin D.Step(619); goto B619 end else begin D.Step(635); goto B635 end;
  B635:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 7;
    begin D.Step(639); goto B639 end;
  B639:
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
    D.ResultWord(31);
    PC := 655;
    D.Enter(6,D.Frame^);
    Exit;
  B655:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 662;
    D.Invoke(D.Target(7),5);
    Exit;
  B662:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(639); goto B639 end else begin D.Step(672); goto B672 end;
  B672:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B673, B711, B719, B725, B728, B735, B753, B758, B767, B774, B780, B788, B825, B827, B833, B841, B848, B856, B861, B878, B883, B892, B896, B898;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      673: goto B673;
      711: goto B711;
      719: goto B719;
      725: goto B725;
      728: goto B728;
      735: goto B735;
      753: goto B753;
      758: goto B758;
      767: goto B767;
      774: goto B774;
      780: goto B780;
      788: goto B788;
      825: goto B825;
      827: goto B827;
      833: goto B833;
      841: goto B841;
      848: goto B848;
      856: goto B856;
      861: goto B861;
      878: goto B878;
      883: goto B883;
      892: goto B892;
      896: goto B896;
      898: goto B898;
    else D.Trap('invalid continuation') end;
  B673:
    D.SaveValues();
    D.Reserve(7);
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
    v6 := D.Pool()+5;
    D.ResultWord(v6);
    D.ResultWord(8);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+16)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.RestoreValues(v7);
    D.ResultWord(0);
    PC := 711;
    D.Invoke(D.Target(6),1);
    Exit;
  B711:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 719;
    D.Invoke(D.Target(7),2);
    Exit;
  B719:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(728); goto B728 end else begin D.Step(725); goto B725 end;
  B725:
    D.Finished^ := True;
    Exit;
  B728:
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 1749;
    begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(735); goto B735 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(758); goto B758 end;
  B758:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 767;
    D.Invoke(D.Target(7),5);
    Exit;
  B767:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(892); goto B892 end else begin D.Step(774); goto B774 end;
  B774:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 50);
    if v2=0 then begin D.Step(883); goto B883 end else begin D.Step(780); goto B780 end;
  B780:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>79) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(883); goto B883 end else begin D.Step(788); goto B788 end;
  B788:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    if (v3<0) or (v3>79) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v1)+(v4))];
    if (v5<0) or (v5>19) then D.Trap('range');
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) * (50));
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v8) + (v9));
    if (v10<0) or (v10>1749) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+12)];
    if (v11<0) or (v11>19) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+(v10))] := v11;
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := Ord(v12 = 17);
    if v13=0 then begin D.Step(827); goto B827 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(120) shr (v1 and 31)));
    if v2=0 then begin D.Step(841); goto B841 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(1920) shr (v1 and 31)));
    if v2=0 then begin D.Step(856); goto B856 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(878); goto B878 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) * (50));
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>1749) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+(v8))] := 1;
    begin D.Step(878); goto B878 end;
  B878:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(774); goto B774 end;
  B883:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 >= 35);
    if v3=0 then begin D.Step(758); goto B758 end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 896;
    D.Invoke(D.Target(7),4);
    Exit;
  B896:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    PC := 898;
    D.Enter(3,D.Frame^);
    Exit;
  B898:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B899, B920, B952, B962, B966, B979, B988;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      899: goto B899;
      920: goto B920;
      952: goto B952;
      962: goto B962;
      966: goto B966;
      979: goto B979;
      988: goto B988;
    else D.Trap('invalid continuation') end;
  B899:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    if (v5<0) or (v5>1749) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v3)+(v5))];
    if (v6<0) or (v6>19) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v2)+(v6))];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.ResultWord(0);
    D.ResultWord(v9);
    PC := 920;
    D.Enter(2,D.Frame^);
    Exit;
  B920:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1749) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Check(D.Frame^+5);
    v7 := D.Words[D.Global(13)];
    v8 := D.Words[D.Global(2)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    if (v10<0) or (v10>1749) then D.Trap('range');
    v11 := D.Words[D.Check(Int64(v8)+(v10))];
    if (v11<0) or (v11>19) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v7)+(v11))];
    Inc(D.Words[D.Check(v6)],v12);
    D.Words[D.Check(D.Frame^+6)] := 7;
    D.Words[D.Check(D.Frame^+7)] := 10;
    begin D.Step(952); goto B952 end;
  B952:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(979); goto B979 end else begin D.Step(962); goto B962 end;
  B962:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 966;
    D.Enter(2,D.Frame^);
    Exit;
  B966:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1749) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>19) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    D.ReturnFrame();
    Exit;
  B979:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(952); goto B952 end else begin D.Step(988); goto B988 end;
  B988:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B989, B1001, B1007, B1009, B1011, B1016, B1026, B1031, B1040, B1043;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      989: goto B989;
      1001: goto B1001;
      1007: goto B1007;
      1009: goto B1009;
      1011: goto B1011;
      1016: goto B1016;
      1026: goto B1026;
      1031: goto B1031;
      1040: goto B1040;
      1043: goto B1043;
    else D.Trap('invalid continuation') end;
  B989:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1011); goto B1011 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Abs(v1);
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1009); goto B1009 end else begin D.Step(1007); goto B1007 end;
  B1007:
    D.ResultWord(11);
    D.ReturnFrame();
    Exit;
  B1009:
    D.ResultWord(12);
    D.ReturnFrame();
    Exit;
  B1011:
    D.Words[D.Check(D.Frame^+6)] := 13;
    D.Words[D.Check(D.Frame^+8)] := 16;
    begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1026); goto B1026 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if (v1<0) or (v1>19) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1040); goto B1040 end;
  B1040:
    D.Trap('TRAP 70');
    Exit;
  B1043:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1044, B1072, B1078, B1090, B1092, B1094, B1109, B1117, B1136, B1146, B1150, B1168, B1170, B1176, B1178, B1184, B1191, B1203, B1205, B1214, B1217;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1044: goto B1044;
      1072: goto B1072;
      1078: goto B1078;
      1090: goto B1090;
      1092: goto B1092;
      1094: goto B1094;
      1109: goto B1109;
      1117: goto B1117;
      1136: goto B1136;
      1146: goto B1146;
      1150: goto B1150;
      1168: goto B1168;
      1170: goto B1170;
      1176: goto B1176;
      1178: goto B1178;
      1184: goto B1184;
      1191: goto B1191;
      1203: goto B1203;
      1205: goto B1205;
      1214: goto B1214;
      1217: goto B1217;
    else D.Trap('invalid continuation') end;
  B1044:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) + (v6));
    if (v7<0) or (v7>1749) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v3)+(v7))];
    if (v8<0) or (v8>19) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := Ord((Cardinal(v8)<32) and Odd(Cardinal(917509) shr (v8 and 31)));
    v10 := Ord(v9=0);
    if v10<>0 then begin D.ResultWord(1); begin D.Step(1090); goto B1090 end end else begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1078); goto B1078 end;
  B1078:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(2) * (v4));
    v6 := LongInt(Int64(v3) + (v5));
    if (v6<0) or (v6>1749) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v1)+(v6))];
    D.ResultWord(v7);
    begin D.Step(1090); goto B1090 end;
  B1090:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1094); goto B1094 end else begin D.Step(1092); goto B1092 end;
  B1092:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1094:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    if (v4<0) or (v4>1749) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    if (v5<0) or (v5>19) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v1)+(v5))];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1109;
    D.Enter(10,D.Frame^);
    Exit;
  B1109:
    v1 := D.Argument();
    if (v1<0) or (v1>19) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1117;
    D.Enter(2,D.Frame^);
    Exit;
  B1117:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1749) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>19) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v5)],v6);
    D.Words[D.Check(D.Frame^+8)] := 3;
    D.Words[D.Check(D.Frame^+9)] := 6;
    begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>19) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1150;
    D.Enter(2,D.Frame^);
    Exit;
  B1150:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>1749) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>19) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 17);
    if v6=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1168); goto B1168 end;
  B1168:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 19);
    if v2=0 then begin D.Step(1178); goto B1178 end else begin D.Step(1176); goto B1176 end;
  B1176:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  B1178:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(1203); goto B1203 end else begin D.Step(1184); goto B1184 end;
  B1184:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(18);
    D.ResultWord(v4);
    PC := 1191;
    D.Enter(2,D.Frame^);
    Exit;
  B1191:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    if (v5<0) or (v5>1749) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v5))] := 18;
    begin D.Step(1203); goto B1203 end;
  B1203:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1214); goto B1214 end;
  B1214:
    D.Trap('TRAP 70');
    Exit;
  B1217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1218, B1230, B1239, B1242, B1249, B1255, B1261, B1266, B1271, B1273, B1283, B1289, B1296, B1300, B1302, B1312, B1318, B1325, B1329, B1331, B1332, B1335;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1218: goto B1218;
      1230: goto B1230;
      1239: goto B1239;
      1242: goto B1242;
      1249: goto B1249;
      1255: goto B1255;
      1261: goto B1261;
      1266: goto B1266;
      1271: goto B1271;
      1273: goto B1273;
      1283: goto B1283;
      1289: goto B1289;
      1296: goto B1296;
      1300: goto B1300;
      1302: goto B1302;
      1312: goto B1312;
      1318: goto B1318;
      1325: goto B1325;
      1329: goto B1329;
      1331: goto B1331;
      1332: goto B1332;
      1335: goto B1335;
    else D.Trap('invalid continuation') end;
  B1218:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+8;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := -(1);
    D.ResultWord(v3);
    PC := 1230;
    D.Invoke(D.Target(2),1);
    Exit;
  B1230:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (32));
    v3 := Ord((v2>=0) and (v2<=99));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1331); goto B1331 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(50);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1335); goto B1335 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 50;
    begin D.Step(1335); goto B1335 end;
  B1255:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1335); goto B1335 end;
  B1261:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1335); goto B1335 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1335); goto B1335 end;
  B1271:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1273:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 7);
    if v6=0 then begin D.Step(1289); goto B1289 end else begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    begin D.Step(1300); goto B1300 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 10);
    if v4=0 then begin D.Step(1300); goto B1300 end else begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    begin D.Step(1300); goto B1300 end;
  B1300:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1302:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 8);
    if v6=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1312); goto B1312 end;
  B1312:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 6;
    begin D.Step(1329); goto B1329 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(1329); goto B1329 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(Int64(v2)+0)] := 9;
    begin D.Step(1329); goto B1329 end;
  B1329:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B1331:
    v1 := D.Argument();
    begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1335); goto B1335 end;
  B1335:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1337, B1351, B1355, B1358, B1360, B1363, B1366, B1370, B1377, B1380, B1383, B1388, B1398, B1409, B1414, B1417, B1422;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1337: goto B1337;
      1351: goto B1351;
      1355: goto B1355;
      1358: goto B1358;
      1360: goto B1360;
      1363: goto B1363;
      1366: goto B1366;
      1370: goto B1370;
      1377: goto B1377;
      1380: goto B1380;
      1383: goto B1383;
      1388: goto B1388;
      1398: goto B1398;
      1409: goto B1409;
      1414: goto B1414;
      1417: goto B1417;
      1422: goto B1422;
    else D.Trap('invalid continuation') end;
  B1337:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+6);
    v6 := D.Check(D.Frame^+8);
    v7 := D.Check(D.Frame^+9);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1351;
    D.Enter(8,D.Frame^);
    Exit;
  B1351:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1355); goto B1355 end;
  B1355:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1358;
    D.Enter(13,D.Frame^);
    Exit;
  B1358:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1363); goto B1363 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1370;
    D.Enter(11,D.Frame^);
    Exit;
  B1370:
    v1 := D.Argument();
    if (v1<0) or (v1>3) then D.Trap('range');
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1383); goto B1383 end else begin D.Step(1377); goto B1377 end;
  B1377:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1380;
    D.Enter(9,D.Frame^);
    Exit;
  B1380:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1409); goto B1409 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>1749) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 1409;
    D.Enter(2,D.Frame^);
    Exit;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1355); goto B1355 end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1424, B1442, B1457, B1467, B1472, B1478, B1481, B1483, B1484, B1493, B1499, B1506, B1512, B1533, B1537, B1545, B1552, B1553, B1569, B1573, B1575, B1590, B1608, B1615, B1620, B1628, B1629, B1633;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1424: goto B1424;
      1442: goto B1442;
      1457: goto B1457;
      1467: goto B1467;
      1472: goto B1472;
      1478: goto B1478;
      1481: goto B1481;
      1483: goto B1483;
      1484: goto B1484;
      1493: goto B1493;
      1499: goto B1499;
      1506: goto B1506;
      1512: goto B1512;
      1533: goto B1533;
      1537: goto B1537;
      1545: goto B1545;
      1552: goto B1552;
      1553: goto B1553;
      1569: goto B1569;
      1573: goto B1573;
      1575: goto B1575;
      1590: goto B1590;
      1608: goto B1608;
      1615: goto B1615;
      1620: goto B1620;
      1628: goto B1628;
      1629: goto B1629;
      1633: goto B1633;
    else D.Trap('invalid continuation') end;
  B1424:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Reserve(300);
    D.Words[D.Check(D.Frame^+8)] := v5;
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 1442;
    D.Invoke(D.Target(4),10);
    Exit;
  B1442:
    v1 := D.Pool()+108;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1457;
    D.Invoke(D.Target(4),1);
    Exit;
  B1457:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Pool()+117;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1481); goto B1481 end end else begin D.Step(1467); goto B1467 end;
  B1467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1481); goto B1481 end end else begin D.Step(1472); goto B1472 end;
  B1472:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 59);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1481); goto B1481 end end else begin D.Step(1478); goto B1478 end;
  B1478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1481); goto B1481 end;
  B1481:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1484); goto B1484 end else begin D.Step(1483); goto B1483 end;
  B1483:
    D.ReturnFrame();
    Exit;
  B1484:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Pool()+118;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1493;
    D.Invoke(D.Target(7),2);
    Exit;
  B1493:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1537); goto B1537 end else begin D.Step(1499); goto B1499 end;
  B1499:
    v1 := D.Pool()+121;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1506;
    D.Invoke(D.Target(7),3);
    Exit;
  B1506:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 59;
    begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    if (v2<0) or (v2>59) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    v4 := D.Pool()+124;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1512); goto B1512 end else begin D.Step(1533); goto B1533 end;
  B1533:
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(1553); goto B1553 end;
  B1537:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1200);
    PC := 1545;
    D.Invoke(D.Target(7),6);
    Exit;
  B1545:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1552;
    D.Invoke(D.Target(7),8);
    Exit;
  B1552:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1553); goto B1553 end;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>59) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*5);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Pool()+125;
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1573); goto B1573 end end else begin D.Step(1569); goto B1569 end;
  B1569:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 < v3);
    D.ResultWord(v4);
    begin D.Step(1573); goto B1573 end;
  B1573:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1590); goto B1590 end else begin D.Step(1575); goto B1575 end;
  B1575:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    D.ForwardWords(v1,v2,v5);
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+4)] := v7;
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(1590); goto B1590 end;
  B1590:
    v1 := D.Pool()+126;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1608;
    D.Invoke(D.Target(4),1);
    Exit;
  B1608:
    D.Release(3);
    v1 := -(1);
    D.ResultWord(v1);
    PC := 1615;
    D.Invoke(D.Target(2),1);
    Exit;
  B1615:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := D.Words[D.Check(D.Frame^+11)];
    if v3=0 then begin D.Step(1629); goto B1629 end else begin D.Step(1620); goto B1620 end;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1200);
    PC := 1628;
    D.Invoke(D.Target(7),7);
    Exit;
  B1628:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1629); goto B1629 end;
  B1629:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1633;
    D.Invoke(D.Target(7),4);
    Exit;
  B1633:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1635, B1646, B1652, B1655, B1661, B1684, B1688, B1692, B1696, B1703, B1707, B1714, B1718, B1725, B1729, B1736, B1740, B1744, B1748, B1755, B1762, B1771, B1777, B1783, B1789, B1793, B1809, B1825, B1970, B1975, B1977, B1982, B1987, B1992, B1995, B1997, B1999, B2006, B2009, B2015, B2021;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      1635: goto B1635;
      1646: goto B1646;
      1652: goto B1652;
      1655: goto B1655;
      1661: goto B1661;
      1684: goto B1684;
      1688: goto B1688;
      1692: goto B1692;
      1696: goto B1696;
      1703: goto B1703;
      1707: goto B1707;
      1714: goto B1714;
      1718: goto B1718;
      1725: goto B1725;
      1729: goto B1729;
      1736: goto B1736;
      1740: goto B1740;
      1744: goto B1744;
      1748: goto B1748;
      1755: goto B1755;
      1762: goto B1762;
      1771: goto B1771;
      1777: goto B1777;
      1783: goto B1783;
      1789: goto B1789;
      1793: goto B1793;
      1809: goto B1809;
      1825: goto B1825;
      1970: goto B1970;
      1975: goto B1975;
      1977: goto B1977;
      1982: goto B1982;
      1987: goto B1987;
      1992: goto B1992;
      1995: goto B1995;
      1997: goto B1997;
      1999: goto B1999;
      2006: goto B2006;
      2009: goto B2009;
      2015: goto B2015;
      2021: goto B2021;
    else D.Trap('invalid continuation') end;
  B1635:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 1646;
    D.Invoke(D.Target(7),2);
    Exit;
  B1646:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1652); goto B1652 end;
  B1652:
    D.Finished^ := True;
    Exit;
  B1655:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(9)] := 7;
    begin D.Step(1661); goto B1661 end;
  B1661:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(7)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(8)];
    v4 := LongInt(Int64(v3) + (8));
    v5 := D.Words[D.Global(7)];
    if (v5<0) or (v5>7) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+(v5))] := 0;
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(7)] := v7;
    v8 := D.Words[D.Global(9)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1661); goto B1661 end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+16);
    D.ResultWord(v2);
    PC := 1688;
    D.Enter(7,D.Frame^);
    Exit;
  B1688:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+32);
    D.ResultWord(v2);
    PC := 1692;
    D.Enter(7,D.Frame^);
    Exit;
  B1692:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+96);
    D.ResultWord(v2);
    PC := 1696;
    D.Enter(7,D.Frame^);
    Exit;
  B1696:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+80);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+96);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1703;
    D.Enter(4,D.Frame^);
    Exit;
  B1703:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+48);
    D.ResultWord(v2);
    PC := 1707;
    D.Enter(7,D.Frame^);
    Exit;
  B1707:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+64);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+48);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1714;
    D.Enter(5,D.Frame^);
    Exit;
  B1714:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+160);
    D.ResultWord(v2);
    PC := 1718;
    D.Enter(7,D.Frame^);
    Exit;
  B1718:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+144);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+160);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1725;
    D.Enter(4,D.Frame^);
    Exit;
  B1725:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+112);
    D.ResultWord(v2);
    PC := 1729;
    D.Enter(7,D.Frame^);
    Exit;
  B1729:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+128);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+112);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1736;
    D.Enter(5,D.Frame^);
    Exit;
  B1736:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+176);
    D.ResultWord(v2);
    PC := 1740;
    D.Enter(7,D.Frame^);
    Exit;
  B1740:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+192);
    D.ResultWord(v2);
    PC := 1744;
    D.Enter(7,D.Frame^);
    Exit;
  B1744:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+208);
    D.ResultWord(v2);
    PC := 1748;
    D.Enter(7,D.Frame^);
    Exit;
  B1748:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+224);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+208);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1755;
    D.Enter(5,D.Frame^);
    Exit;
  B1755:
    v1 := D.Words[D.Global(5)];
    v2 := D.Check(Int64(v1)+240);
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+208);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1762;
    D.Enter(4,D.Frame^);
    Exit;
  B1762:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (256));
    v3 := D.Words[D.Global(5)];
    v4 := D.Check(Int64(v3)+224);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 1771;
    D.Enter(4,D.Frame^);
    Exit;
  B1771:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (272));
    D.ResultWord(v2);
    PC := 1777;
    D.Enter(7,D.Frame^);
    Exit;
  B1777:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (288));
    D.ResultWord(v2);
    PC := 1783;
    D.Enter(7,D.Frame^);
    Exit;
  B1783:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (304));
    D.ResultWord(v2);
    PC := 1789;
    D.Enter(7,D.Frame^);
    Exit;
  B1789:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1793;
    D.Invoke(D.Target(7),4);
    Exit;
  B1793:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    v2 := D.ExternalWord(D.Target(1),2);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Global(4)] := v3;
    v4 := D.ExternalWord(D.Target(1),2);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Global(3)] := v5;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(12)] := 255;
    begin D.Step(1809); goto B1809 end;
  B1809:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(11)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1809); goto B1809 end else begin D.Step(1825); goto B1825 end;
  B1825:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v1)+32)] := 0;
    v2 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v2)+251)] := 1;
    v3 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v3)+61)] := 2;
    v4 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v4)+113)] := 13;
    v5 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v5)+100)] := 14;
    v6 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v6)+112)] := 15;
    v7 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v7)+98)] := 16;
    v8 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v8)+45)] := 11;
    v9 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v9)+124)] := 12;
    v10 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v10)+85)] := 7;
    v11 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v11)+240)] := 8;
    v12 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v12)+91)] := 10;
    v13 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v13)+93)] := 9;
    v14 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v14)+65)] := 3;
    v15 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v15)+86)] := 4;
    v16 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v16)+62)] := 6;
    v17 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v17)+60)] := 5;
    v18 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v18)+64)] := 17;
    v19 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v19)+79)] := 18;
    v20 := D.Words[D.Global(10)];
    D.Words[D.Check(Int64(v20)+120)] := 19;
    v21 := D.Words[D.Global(13)];
    v22 := -(50);
    D.Words[D.Check(Int64(v21)+3)] := v22;
    v23 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v23)+4)] := 50;
    v24 := D.Words[D.Global(13)];
    v25 := -(1);
    D.Words[D.Check(Int64(v24)+5)] := v25;
    v26 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v26)+6)] := 1;
    v27 := D.Words[D.Global(13)];
    v28 := -(50);
    D.Words[D.Check(Int64(v27)+7)] := v28;
    v29 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v29)+8)] := 50;
    v30 := D.Words[D.Global(13)];
    v31 := -(1);
    D.Words[D.Check(Int64(v30)+9)] := v31;
    v32 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v32)+10)] := 1;
    v33 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v33)+11)] := 0;
    v34 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v34)+12)] := 0;
    v35 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v35)+13)] := 49;
    v36 := D.Words[D.Global(13)];
    D.Words[D.Check(Int64(v36)+15)] := 51;
    v37 := D.Words[D.Global(13)];
    v38 := -(51);
    D.Words[D.Check(Int64(v37)+14)] := v38;
    v39 := D.Words[D.Global(13)];
    v40 := -(49);
    D.Words[D.Check(Int64(v39)+16)] := v40;
    D.ResultWord(0);
    PC := 1970;
    D.Invoke(D.Target(1),1);
    Exit;
  B1970:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 1975;
    D.Invoke(D.Target(9),7);
    Exit;
  B1975:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1995); goto B1995 end end else begin D.Step(1977); goto B1977 end;
  B1977:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1995); goto B1995 end end else begin D.Step(1982); goto B1982 end;
  B1982:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 > 9);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1995); goto B1995 end end else begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 = 7);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1995); goto B1995 end end else begin D.Step(1992); goto B1992 end;
  B1992:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 = 8);
    D.ResultWord(v2);
    begin D.Step(1995); goto B1995 end;
  B1995:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1999); goto B1999 end else begin D.Step(1997); goto B1997 end;
  B1997:
    D.Words[D.Global(14)] := 0;
    begin D.Step(1999); goto B1999 end;
  B1999:
    v1 := D.Words[D.Global(16)];
    v2 := D.Pool()+135;
    D.ForwardWords(v1,v2,2);
    begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 2009;
    D.Enter(12,D.Frame^);
    Exit;
  B2009:
    v1 := D.Argument();
    D.Words[D.Global(15)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2006); goto B2006 end else begin D.Step(2015); goto B2015 end;
  B2015:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2021;
    D.Enter(14,D.Frame^);
    Exit;
  B2021:
    begin D.Step(2006); goto B2006 end;
  end;
begin
  case PC of
    60..194: Routine1;
    195..240: Routine2;
    241..366: Routine3;
    367..460: Routine4;
    461..506: Routine5;
    507..592: Routine6;
    613..672: Routine7;
    673..898: Routine8;
    899..988: Routine9;
    989..1043: Routine10;
    1044..1217: Routine11;
    1218..1335: Routine13;
    1337..1422: Routine12;
    1424..1633: Routine14;
    1635..2021: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
