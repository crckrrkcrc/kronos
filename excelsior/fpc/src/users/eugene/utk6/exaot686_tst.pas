unit ExAot686_tst;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from utk6/tst.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init686(var Image: TCodeModule);
procedure Run686(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init686(var Image: TCodeModule);
  const DataBytes: array[0..119] of Byte = (
    116,115,116,0,100,97,116,37,36,51,100,0,99,109,100,63,63,63,0,0,42,0,0,0,46,0,0,0,101,114,114,111,
    114,44,32,97,100,114,61,37,100,44,32,98,105,116,61,37,115,46,92,110,0,0,0,0,211,1,0,0,48,0,0,0,
    119,0,0,0,175,0,0,0,220,0,0,0,251,0,0,0,49,1,0,0,78,1,0,0,133,1,0,0,150,1,0,0,
    199,1,0,0,205,1,0,0,5,0,0,0,4,0,0,0,2,0,0,0,10,0,0,0);

  begin with Image do begin
    Name := 'tst'; Path := Name+'.pas';
    Pool := 14; Procs := 12; Code := Procs;
    Multi := 2; Extra := 14;
    Globals := 14; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 846;
    Imports[1].Target := 847;
    Imports[2].Target := 55;
  end end;

procedure Run686(var PC: Integer; const D: TDirectContext);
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
    v3 := D.Check(Int64(v2)+192);
    D.WritePort(29698,v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B175, B200, B219;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      175: goto B175;
      200: goto B200;
      219: goto B219;
    else D.Trap('invalid continuation') end;
  B175:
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
    begin D.Step(200); goto B200 end;
  B200:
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
    if v7=0 then begin D.Step(200); goto B200 end else begin D.Step(219); goto B219 end;
  B219:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B220, B228, B244;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      220: goto B220;
      228: goto B228;
      244: goto B244;
    else D.Trap('invalid continuation') end;
  B220:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 36;
    begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>36) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(228); goto B228 end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,33)] := Byte(63);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B251, B269, B270;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      251: goto B251;
      269: goto B269;
      270: goto B270;
    else D.Trap('invalid continuation') end;
  B251:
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
    if v9=0 then begin D.Step(270); goto B270 end else begin D.Step(269); goto B269 end;
  B269:
    D.ReturnFrame();
    Exit;
  B270:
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
  label B305;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      305: goto B305;
    else D.Trap('invalid continuation') end;
  B305:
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
  label B334, B353, B354;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      334: goto B334;
      353: goto B353;
      354: goto B354;
    else D.Trap('invalid continuation') end;
  B334:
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
    if v10=0 then begin D.Step(354); goto B354 end else begin D.Step(353); goto B353 end;
  B353:
    D.ReturnFrame();
    Exit;
  B354:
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
  label B389;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      389: goto B389;
    else D.Trap('invalid continuation') end;
  B389:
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
  label B406, B418, B421, B423, B433, B435, B445, B454;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      406: goto B406;
      418: goto B418;
      421: goto B421;
      423: goto B423;
      433: goto B433;
      435: goto B435;
      445: goto B445;
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B406:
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
    begin D.Step(418); goto B418 end;
  B418:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 421;
    D.Enter(8,D.Frame^);
    Exit;
  B421:
    v1 := D.Argument();
    if v1=0 then begin D.Step(435); goto B435 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Pool()+5;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 433;
    D.Invoke(D.Target(2),1);
    Exit;
  B433:
    begin D.Step(445); goto B445 end;
  B435:
    v1 := D.Pool()+6;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 445;
    D.Invoke(D.Target(2),1);
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(418); goto B418 end else begin D.Step(454); goto B454 end;
  B454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B455;
  begin
    case PC of
      455: goto B455;
    else D.Trap('invalid continuation') end;
  B455:
    D.WritePort(29697,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B461;
  begin
    case PC of
      461: goto B461;
    else D.Trap('invalid continuation') end;
  B461:
    D.WritePort(29697,7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B467, B475, B480, B482, B490, B493, B502, B507, B510, B515, B518, B529, B533, B548, B550, B559, B568;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      467: goto B467;
      475: goto B475;
      480: goto B480;
      482: goto B482;
      490: goto B490;
      493: goto B493;
      502: goto B502;
      507: goto B507;
      510: goto B510;
      515: goto B515;
      518: goto B518;
      529: goto B529;
      533: goto B533;
      548: goto B548;
      550: goto B550;
      559: goto B559;
      568: goto B568;
    else D.Trap('invalid continuation') end;
  B467:
    D.Words[D.Global(6)] := 0;
    D.WritePort(29697,14);
    PC := 475;
    D.Enter(10,D.Frame^);
    Exit;
  B475:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(8)] := 100;
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 482;
    D.Enter(4,D.Frame^);
    Exit;
  B482:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := KronosDivide(v4,192,kdMod);
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 490;
    D.Enter(5,D.Frame^);
    Exit;
  B490:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 493;
    D.Enter(2,D.Frame^);
    Exit;
  B493:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(480); goto B480 end else begin D.Step(502); goto B502 end;
  B502:
    D.Words[D.Global(3)] := 0;
    D.Words[D.Global(8)] := 100;
    begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 510;
    D.Enter(3,D.Frame^);
    Exit;
  B510:
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(9)] := 191;
    begin D.Step(515); goto B515 end;
  B515:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 518;
    D.Enter(8,D.Frame^);
    Exit;
  B518:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := KronosDivide(v3,192,kdMod);
    v5 := D.Words[D.Global(4)];
    v6 := Ord(v4 = v5);
    v7 := D.Argument();
    v8 := Ord(v7 <> v6);
    if v8=0 then begin D.Step(550); goto B550 end else begin D.Step(529); goto B529 end;
  B529:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 533;
    D.Enter(1,D.Frame^);
    Exit;
  B533:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(3)];
    D.Store(v3);
    v4 := D.Words[D.Global(5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 548;
    D.Invoke(D.Target(2),1);
    Exit;
  B548:
    D.Release(2);
    begin D.Step(550); goto B550 end;
  B550:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(515); goto B515 end else begin D.Step(559); goto B559 end;
  B559:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(507); goto B507 end else begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(475); goto B475 end;
  end;
begin
  case PC of
    48..116: Routine1;
    119..164: Routine2;
    175..219: Routine3;
    220..244: Routine4;
    251..270: Routine5;
    305..305: Routine6;
    334..354: Routine7;
    389..389: Routine8;
    406..454: Routine9;
    455..455: Routine10;
    461..461: Routine11;
    467..568: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
