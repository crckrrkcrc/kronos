unit ExAot97_mem25tst;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv5/mem25tst.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init97(var Image: TCodeModule);
procedure Run97(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init97(var Image: TCodeModule);
  const DataBytes: array[0..967] of Byte = (
    109,101,109,50,53,116,115,116,0,0,0,0,27,61,32,32,0,0,0,0,27,91,75,0,27,91,55,109,0,0,0,0,
    27,91,50,55,109,0,0,0,27,91,51,51,109,0,0,0,27,91,51,50,109,0,0,0,48,49,50,51,52,53,54,55,
    56,57,65,66,67,68,69,70,0,0,0,0,84,69,83,84,32,48,32,32,32,32,32,80,65,83,83,32,48,48,32,32,
    32,32,32,65,68,68,82,69,83,83,32,48,48,48,48,48,48,48,48,32,32,32,32,32,32,32,32,32,32,32,0,0,
    32,32,32,60,60,60,32,32,32,100,101,98,117,103,32,79,70,70,32,32,32,119,97,105,116,32,79,70,70,32,32,32,
    98,101,108,108,32,79,70,70,32,32,32,109,66,117,115,32,79,70,70,32,32,32,100,109,97,32,79,70,70,32,32,32,
    108,111,99,32,79,70,70,32,32,32,62,62,62,0,0,0,10,0,0,0,124,32,48,32,124,32,0,0,7,0,0,0,
    72,73,84,32,65,78,89,32,75,69,89,0,27,91,77,0,27,91,76,0,84,69,83,84,32,48,32,32,0,0,0,0,
    119,114,105,116,101,32,112,105,101,99,101,59,32,116,104,101,110,32,99,104,101,99,107,32,105,116,32,98,121,32,114,101,
    97,100,105,110,103,0,0,0,119,114,105,116,101,32,97,108,108,59,32,116,104,101,110,32,99,104,101,99,107,32,98,121,
    32,114,101,97,100,105,110,103,0,0,0,0,119,114,105,116,101,32,97,108,108,32,98,121,32,97,100,100,114,101,115,115,
    32,120,111,114,32,112,97,116,116,101,114,110,32,102,111,114,119,97,114,100,0,0,0,0,119,114,105,116,101,32,97,108,
    108,32,98,121,32,97,100,100,114,101,115,115,32,120,111,114,32,112,97,116,116,101,114,110,32,98,97,99,107,119,97,114,
    100,0,0,0,119,114,105,116,101,32,32,99,114,97,119,108,32,112,105,101,99,101,59,32,116,104,101,110,32,99,104,101,
    99,107,32,97,108,108,0,0,105,110,118,101,114,116,32,99,114,97,119,108,32,112,105,101,99,101,59,32,116,104,101,110,
    32,99,104,101,99,107,32,97,108,108,0,0,105,110,118,101,114,116,32,119,111,114,100,32,97,116,32,97,100,100,114,101,
    115,115,101,115,32,100,105,102,102,101,114,105,110,103,32,105,110,32,111,110,101,32,98,105,116,32,119,105,116,104,32,98,
    101,105,110,103,32,99,104,101,99,107,101,100,0,0,0,0,64,9,0,0,73,9,0,0,82,9,0,0,91,9,0,0,
    100,9,0,0,109,9,0,0,118,9,0,0,48,48,48,48,48,48,48,48,32,32,124,32,0,0,0,0,32,124,32,0,
    32,124,32,0,32,124,0,0,32,97,102,116,101,114,32,105,110,118,101,114,116,32,64,32,0,0,0,0,0,0,0,0,
    46,46,0,0,0,0,0,0,45,45,45,45,0,0,0,0,27,63,50,59,48,84,0,0,27,91,72,0,27,91,74,0,
    96,87,97,105,116,32,111,110,32,101,114,114,111,114,32,32,96,66,101,108,108,32,32,96,77,117,108,116,105,66,117,115,
    32,32,96,68,77,65,32,32,96,76,111,99,97,108,32,109,101,109,111,114,121,32,32,96,48,46,46,96,54,32,111,110,
    47,111,102,102,32,116,101,115,116,32,32,96,94,96,67,32,115,116,111,112,0,0,0,0,147,11,0,0,192,0,0,0,
    38,1,0,0,146,1,0,0,238,1,0,0,16,2,0,0,46,2,0,0,75,2,0,0,142,2,0,0,184,2,0,0,
    225,2,0,0,24,3,0,0,90,3,0,0,159,3,0,0,170,3,0,0,22,4,0,0,146,4,0,0,47,5,0,0,
    230,4,0,0,129,5,0,0,197,5,0,0,228,5,0,0,234,5,0,0,250,5,0,0,10,6,0,0,39,6,0,0,
    115,6,0,0,143,6,0,0,38,7,0,0,5,7,0,0,83,11,0,0,40,9,0,0,83,7,0,0,245,7,0,0,
    35,8,0,0,85,8,0,0,107,8,0,0,194,8,0,0,139,9,0,0,161,9,0,0,205,9,0,0,233,9,0,0,
    41,10,0,0,5,10,0,0,25,10,0,0,156,10,0,0,11,11,0,0,30,11,0,0,29,0,0,0,32,0,0,0,
    22,0,0,0,32,0,0,0);

  begin with Image do begin
    Name := 'mem25tst'; Path := Name+'.pas';
    Pool := 190; Procs := 48; Code := Procs;
    Multi := 2; Extra := 64;
    Globals := 36; SetLength(Imports,0);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
  end end;

procedure Run97(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B192;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32: LongInt;
  begin
    case PC of
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B192:
    D.Reserve(1);
    D.Words[D.Global(3)] := -65536;
    D.Words[D.Global(8)] := 65535;
    D.Words[D.Global(14)] := 770048;
    D.Words[D.Check(D.Frame^+4)] := 778253;
    v1 := D.Words[D.Check(Int64(778253)+0)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Global(12)] := v6;
    D.Words[D.Global(13)] := v6;
    v7 := D.Words[D.Global(12)];
    v8 := LongInt(Cardinal(v7) shl (2 and 31));
    v9 := LongInt(Int64(v8) + (12));
    D.Words[D.Global(16)] := v9;
    v10 := D.Words[D.Global(12)];
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    D.Words[D.Global(15)] := v11;
    v12 := D.Words[D.Global(13)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    v14 := LongInt(RorDWord(Cardinal(v13),16 and 31));
    v15 := v14 and (65535);
    D.Words[D.Global(2)] := v15;
    v16 := D.Words[D.Global(13)];
    v17 := D.Words[D.Check(Int64(v16)+5)];
    v18 := LongInt(RorDWord(Cardinal(v17),16 and 31));
    v19 := v18 and (65535);
    D.Words[D.Global(4)] := v19;
    v20 := D.Words[D.Global(13)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := v21 and (65535);
    D.Words[D.Global(5)] := v22;
    v23 := D.Words[D.Global(13)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := v24 and (65535);
    D.Words[D.Global(11)] := v25;
    v26 := D.Words[D.Global(13)];
    v27 := D.Words[D.Check(Int64(v26)+2)];
    v28 := LongInt(RorDWord(Cardinal(v27),16 and 31));
    v29 := v28 and (65535);
    D.Words[D.Global(9)] := v29;
    v30 := D.Words[D.Global(13)];
    v31 := D.Words[D.Check(Int64(v30)+2)];
    v32 := v31 and (65535);
    D.Words[D.Global(10)] := v32;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B294, B305, B309, B323, B330, B334, B338, B343, B347, B351, B357, B375, B383, B387;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      294: goto B294;
      305: goto B305;
      309: goto B309;
      323: goto B323;
      330: goto B330;
      334: goto B334;
      338: goto B338;
      343: goto B343;
      347: goto B347;
      351: goto B351;
      357: goto B357;
      375: goto B375;
      383: goto B383;
      387: goto B387;
    else D.Trap('invalid continuation') end;
  B294:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v5);
    begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(305); goto B305 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Argument();
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(8)];
    v5 := v3 and (v4);
    D.Words[D.Global(6)] := v5;
    v6 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v6,12)] := Byte(1);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+12)] := v9;
    begin D.Step(323); goto B323 end;
  B323:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2=0);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(375); goto B375 end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(338); goto B338 end else begin D.Step(334); goto B334 end;
  B334:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(375); goto B375 end;
  B338:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(347); goto B347 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(351); goto B351 end;
  B347:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(375); goto B375 end else begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(2)] := v9;
    begin D.Step(323); goto B323 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v5);
    begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(383); goto B383 end else begin D.Step(387); goto B387 end;
  B387:
    v1 := D.Argument();
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Global(3)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(2)];
    v8 := LongInt(RolDWord(Cardinal(v7),16 and 31));
    v9 := v6 or (v8);
    v10 := v9 or (1);
    D.Words[D.Check(Int64(v2)+3)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B402, B412, B416, B434, B435, B440, B457, B461, B464, B469, B476, B480;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      402: goto B402;
      412: goto B412;
      416: goto B416;
      434: goto B434;
      435: goto B435;
      440: goto B440;
      457: goto B457;
      461: goto B461;
      464: goto B464;
      469: goto B469;
      476: goto B476;
      480: goto B480;
    else D.Trap('invalid continuation') end;
  B402:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v5);
    begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(412); goto B412 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Argument();
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RorDWord(Cardinal(v3),16 and 31));
    v5 := D.Words[D.Global(8)];
    v6 := v4 and (v5);
    D.Words[D.Global(7)] := v6;
    v7 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v7,0)] := Byte(1);
    v8 := D.Words[D.Global(7)];
    v9 := D.Words[D.Global(11)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(435); goto B435 end else begin D.Step(434); goto B434 end;
  B434:
    D.ReturnFrame();
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(469); goto B469 end else begin D.Step(440); goto B440 end;
  B440:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Global(11)];
    v9 := D.Words[D.Global(9)];
    v10 := Ord(v8 = v9);
    if v10=0 then begin D.Step(461); goto B461 end else begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Global(10)];
    D.Words[D.Global(11)] := v1;
    begin D.Step(464); goto B464 end;
  B461:
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(435); goto B435 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v5);
    begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(476); goto B476 end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Argument();
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(8)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(11)];
    v8 := v6 or (v7);
    D.Words[D.Check(Int64(v2)+1)] := v8;
    v9 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v9,0)] := Byte(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B494, B503, B507;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      494: goto B494;
      503: goto B503;
      507: goto B507;
    else D.Trap('invalid continuation') end;
  B494:
    D.Reserve(1);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v5);
    begin D.Step(503); goto B503 end;
  B503:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(503); goto B503 end else begin D.Step(507); goto B507 end;
  B507:
    v1 := D.Argument();
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RorDWord(Cardinal(v3),16 and 31));
    v5 := D.Words[D.Global(8)];
    v6 := v4 and (v5);
    D.Words[D.Global(7)] := v6;
    v7 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v7,0)] := Byte(1);
    v8 := D.Words[D.Global(7)];
    v9 := D.Words[D.Global(11)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) + (v11));
    v13 := D.Words[D.Check(D.Frame^+4)];
    if v13=0 then D.Trap('division by zero');
    v14 := KronosDivide(v12,v13,kdMod);
    D.ResultWord(v14);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B528, B542, B549, B553;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      528: goto B528;
      542: goto B542;
      549: goto B549;
      553: goto B553;
    else D.Trap('invalid continuation') end;
  B528:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    v4 := v3 and not (3);
    D.Mask^ := v4;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 549;
    D.Enter(2,D.Frame^);
    Exit;
  B549:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(542); goto B542 end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Mask^;
    v2 := v1 or (2);
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B558, B568, B574, B580, B586;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      558: goto B558;
      568: goto B568;
      574: goto B574;
      580: goto B580;
      586: goto B586;
    else D.Trap('invalid continuation') end;
  B558:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 737280;
    begin D.Step(568); goto B568 end;
  B568:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(568); goto B568 end else begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(580); goto B580 end else begin D.Step(586); goto B586 end;
  B586:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B587, B594, B595, B598, B653;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      587: goto B587;
      594: goto B594;
      595: goto B595;
      598: goto B598;
      653: goto B653;
    else D.Trap('invalid continuation') end;
  B587:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    if v3=0 then begin D.Step(595); goto B595 end else begin D.Step(594); goto B594 end;
  B594:
    D.ReturnFrame();
    Exit;
  B595:
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 598;
    D.Enter(6,D.Frame^);
    Exit;
  B598:
    v1 := D.Words[D.Global(17)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(v4);
    v5 := D.Words[D.Global(17)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    D.Bytes[D.ByteIndex(v5,2)] := Byte(v7);
    v8 := D.Words[D.Global(17)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Bytes[D.ByteIndex(v8,3)] := Byte(v10);
    v11 := D.Words[D.Global(17)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Bytes[D.ByteIndex(v11,4)] := Byte(v13);
    v14 := D.Words[D.Global(17)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    D.Bytes[D.ByteIndex(v14,5)] := Byte(v16);
    v17 := D.Words[D.Global(17)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := D.Words[D.Check(Int64(v18)+6)];
    D.Bytes[D.ByteIndex(v17,6)] := Byte(v19);
    v20 := D.Words[D.Global(18)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    D.Words[D.Check(Int64(v20)+0)] := v22;
    v23 := D.Words[D.Global(17)];
    D.Bytes[D.ByteIndex(v23,0)] := Byte(255);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 653;
    D.Enter(6,D.Frame^);
    Exit;
  B653:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B654;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      654: goto B654;
    else D.Trap('invalid continuation') end;
  B654:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 778245;
    v1 := D.Words[D.Check(Int64(778245)+0)];
    v2 := v1 and (65535);
    v3 := LongInt(Int64(v2) + (983040));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(v4) + (524288));
    D.Words[D.Global(17)] := v5;
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Global(18)] := v6;
    v7 := D.Words[D.Global(17)];
    v8 := D.Bytes[D.ByteIndex(v7,2)];
    D.Words[D.Global(19)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B696, B736;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      696: goto B696;
      736: goto B736;
    else D.Trap('invalid continuation') end;
  B696:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(9);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(Int64(v2)+1)] := 5;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+3)] := 0;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+4)] := 0;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+5)] := 1;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+6)] := 4096;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) - (524288));
    v12 := LongInt(Cardinal(v11) shl (2 and 31));
    D.Words[D.Check(Int64(v9)+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v13);
    PC := 736;
    D.Enter(7,D.Frame^);
    Exit;
  B736:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B737, B747, B748, B750, B764, B766, B767, B781, B791;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      737: goto B737;
      747: goto B747;
      748: goto B748;
      750: goto B750;
      764: goto B764;
      766: goto B766;
      767: goto B767;
      781: goto B781;
      791: goto B791;
    else D.Trap('invalid continuation') end;
  B737:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(748); goto B748 end else begin D.Step(747); goto B747 end;
  B747:
    D.ReturnFrame();
    Exit;
  B748:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(Int64(v3)+32);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(766); goto B766 end else begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(766); goto B766 end;
  B766:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := LongInt(Int64(v1) + (1));
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v4);
    if v6=0 then begin D.Step(767); goto B767 end else begin D.Step(781); goto B781 end;
  B781:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(750); goto B750 end else begin D.Step(791); goto B791 end;
  B791:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B792, B800, B801, B803, B817, B819, B820, B832, B839, B840, B847, B857;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      792: goto B792;
      800: goto B800;
      801: goto B801;
      803: goto B803;
      817: goto B817;
      819: goto B819;
      820: goto B820;
      832: goto B832;
      839: goto B839;
      840: goto B840;
      847: goto B847;
      857: goto B857;
    else D.Trap('invalid continuation') end;
  B792:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(801); goto B801 end else begin D.Step(800); goto B800 end;
  B800:
    D.ReturnFrame();
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(Int64(v3)+32);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(819); goto B819 end else begin D.Step(817); goto B817 end;
  B817:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v2 <> v4);
    D.ResultWord(v1);
    if v5=0 then begin D.Step(840); goto B840 end else begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 839;
    D.IndirectCall();
    Exit;
  B839:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(820); goto B820 end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(803); goto B803 end else begin D.Step(857); goto B857 end;
  B857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B858, B866, B867, B869, B883, B885, B886, B901, B908, B909, B916, B926;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      858: goto B858;
      866: goto B866;
      867: goto B867;
      869: goto B869;
      883: goto B883;
      885: goto B885;
      886: goto B886;
      901: goto B901;
      908: goto B908;
      909: goto B909;
      916: goto B916;
      926: goto B926;
    else D.Trap('invalid continuation') end;
  B858:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(867); goto B867 end else begin D.Step(866); goto B866 end;
  B866:
    D.ReturnFrame();
    Exit;
  B867:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(869); goto B869 end;
  B869:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(Int64(v3)+32);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(885); goto B885 end else begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(885); goto B885 end;
  B885:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 <> v5);
    D.ResultWord(v1);
    if v6=0 then begin D.Step(909); goto B909 end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 908;
    D.IndirectCall();
    Exit;
  B908:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(886); goto B886 end else begin D.Step(916); goto B916 end;
  B916:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(869); goto B869 end else begin D.Step(926); goto B926 end;
  B926:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B927, B932, B937;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      927: goto B927;
      932: goto B932;
      937: goto B937;
    else D.Trap('invalid continuation') end;
  B927:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 932;
    D.Enter(10,D.Frame^);
    Exit;
  B932:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 937;
    D.Enter(11,D.Frame^);
    Exit;
  B937:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B938, B946, B947, B955, B956, B968, B969, B975, B976, B988, B989, B991, B996, B1008, B1010, B1011, B1021, B1030, B1031, B1038, B1045;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      938: goto B938;
      946: goto B946;
      947: goto B947;
      955: goto B955;
      956: goto B956;
      968: goto B968;
      969: goto B969;
      975: goto B975;
      976: goto B976;
      988: goto B988;
      989: goto B989;
      991: goto B991;
      996: goto B996;
      1008: goto B1008;
      1010: goto B1010;
      1011: goto B1011;
      1021: goto B1021;
      1030: goto B1030;
      1031: goto B1031;
      1038: goto B1038;
      1045: goto B1045;
    else D.Trap('invalid continuation') end;
  B938:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(947); goto B947 end else begin D.Step(946); goto B946 end;
  B946:
    D.ReturnFrame();
    Exit;
  B947:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(969); goto B969 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 xor (v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := LongInt(Int64(v1) + (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v4);
    if v6=0 then begin D.Step(956); goto B956 end else begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Argument();
    begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(989); goto B989 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(976); goto B976 end;
  B976:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v1 xor (v2);
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := LongInt(Int64(v1) - (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v4 < v5);
    D.ResultWord(v4);
    if v6=0 then begin D.Step(976); goto B976 end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Argument();
    begin D.Step(989); goto B989 end;
  B989:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1045); goto B1045 end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+33);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(20)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1010); goto B1010 end else begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v1 xor (v3);
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 <> v5);
    D.ResultWord(v1);
    if v6=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := v5 xor (v6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 1030;
    D.IndirectCall();
    Exit;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(1031); goto B1031 end;
  B1031:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(1011); goto B1011 end else begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(991); goto B991 end;
  B1045:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1046, B1055, B1064, B1069, B1070, B1072, B1077, B1089, B1091, B1093, B1101, B1120, B1138, B1146, B1147, B1148, B1153, B1163, B1169;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1046: goto B1046;
      1055: goto B1055;
      1064: goto B1064;
      1069: goto B1069;
      1070: goto B1070;
      1072: goto B1072;
      1077: goto B1077;
      1089: goto B1089;
      1091: goto B1091;
      1093: goto B1093;
      1101: goto B1101;
      1120: goto B1120;
      1138: goto B1138;
      1146: goto B1146;
      1147: goto B1147;
      1148: goto B1148;
      1153: goto B1153;
      1163: goto B1163;
      1169: goto B1169;
    else D.Trap('invalid continuation') end;
  B1046:
    D.SaveValues();
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+12)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1055;
    D.Enter(10,D.Frame^);
    Exit;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1055); goto B1055 end else begin D.Step(1064); goto B1064 end;
  B1064:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1070); goto B1070 end else begin D.Step(1069); goto B1069 end;
  B1069:
    D.ReturnFrame();
    Exit;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1169); goto B1169 end else begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1091); goto B1091 end;
  B1091:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1093); goto B1093 end;
  B1093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    begin D.Step(1101); goto B1101 end;
  B1101:
    v1 := D.Argument();
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := v2 xor (v3);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 >= v5);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := Ord(v7 <= v8);
    v10 := v6 and (v9);
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := Ord(v11 <> v12);
    v14 := v10 and (v13);
    D.ResultWord(v2);
    if v14=0 then begin D.Step(1148); goto B1148 end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := -(1);
    v6 := v4 xor (v5);
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+13)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 <> v9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    if v10=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1138); goto B1138 end;
  B1138:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1146;
    D.IndirectCall();
    Exit;
  B1146:
    v1 := D.Argument();
    D.RestoreValues(v1);
    begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    begin D.Step(1148); goto B1148 end;
  B1148:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1153); goto B1153 end;
  B1153:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1093); goto B1093 end else begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1072); goto B1072 end;
  B1169:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1170, B1178, B1179, B1181, B1195, B1197, B1198, B1212, B1216, B1228, B1235, B1236, B1243, B1253;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1170: goto B1170;
      1178: goto B1178;
      1179: goto B1179;
      1181: goto B1181;
      1195: goto B1195;
      1197: goto B1197;
      1198: goto B1198;
      1212: goto B1212;
      1216: goto B1216;
      1228: goto B1228;
      1235: goto B1235;
      1236: goto B1236;
      1243: goto B1243;
      1253: goto B1253;
    else D.Trap('invalid continuation') end;
  B1170:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1179); goto B1179 end else begin D.Step(1178); goto B1178 end;
  B1178:
    D.ReturnFrame();
    Exit;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1181); goto B1181 end;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(20)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Check(Int64(v3)+32);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1195); goto B1195 end;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1197); goto B1197 end;
  B1197:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    begin D.Step(1198); goto B1198 end;
  B1198:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := LongInt(Int64(v1) + (1));
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 > v5);
    D.ResultWord(v4);
    if v6=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v3);
    begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v2 <> v4);
    D.ResultWord(v1);
    if v5=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1235;
    D.IndirectCall();
    Exit;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1181); goto B1181 end else begin D.Step(1253); goto B1253 end;
  B1253:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1254, B1264, B1265, B1267, B1281, B1283, B1284, B1296, B1308, B1309, B1316, B1326;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1254: goto B1254;
      1264: goto B1264;
      1265: goto B1265;
      1267: goto B1267;
      1281: goto B1281;
      1283: goto B1283;
      1284: goto B1284;
      1296: goto B1296;
      1308: goto B1308;
      1309: goto B1309;
      1316: goto B1316;
      1326: goto B1326;
    else D.Trap('invalid continuation') end;
  B1254:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1265); goto B1265 end else begin D.Step(1264); goto B1264 end;
  B1264:
    D.ReturnFrame();
    Exit;
  B1265:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1267); goto B1267 end;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(Int64(v3)+32);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1283); goto B1283 end else begin D.Step(1281); goto B1281 end;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v2 <> v4);
    D.ResultWord(v1);
    if v5=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 1308;
    D.IndirectCall();
    Exit;
  B1308:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(1309); goto B1309 end;
  B1309:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v2);
    if v4=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1316); goto B1316 end;
  B1316:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+33);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1267); goto B1267 end else begin D.Step(1326); goto B1326 end;
  B1326:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1327, B1339, B1344, B1358, B1360, B1371, B1378, B1385, B1393, B1397, B1402, B1408;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1327: goto B1327;
      1339: goto B1339;
      1344: goto B1344;
      1358: goto B1358;
      1360: goto B1360;
      1371: goto B1371;
      1378: goto B1378;
      1385: goto B1385;
      1393: goto B1393;
      1397: goto B1397;
      1402: goto B1402;
      1408: goto B1408;
    else D.Trap('invalid continuation') end;
  B1327:
    D.SaveValues();
    D.Reserve(4);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    D.Words[D.Global(21)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1339;
    D.Enter(10,D.Frame^);
    Exit;
  B1339:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1408); goto B1408 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (3266));
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Global(20)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1360); goto B1360 end else begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := -(1);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v5 xor (v6);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 1371;
    D.Enter(10,D.Frame^);
    Exit;
  B1371:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1378;
    D.Enter(18,D.Frame^);
    Exit;
  B1378:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1385;
    D.Enter(18,D.Frame^);
    Exit;
  B1385:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := -(1);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v3 xor (v4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1393;
    D.Enter(18,D.Frame^);
    Exit;
  B1393:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1397;
    D.Enter(10,D.Frame^);
    Exit;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1402;
    D.Enter(18,D.Frame^);
    Exit;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1339); goto B1339 end;
  B1408:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1409;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33: LongInt;
  begin
    case PC of
      1409: goto B1409;
    else D.Trap('invalid continuation') end;
  B1409:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(RolDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := v5 and (16777215);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    D.Words[D.Check(Int64(v15)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Mask^;
    D.Words[D.Check(Int64(v18)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Check(Int64(v20)+16);
    D.Words[D.Check(Int64(v20)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Check(Int64(v22)+20);
    D.Words[D.Check(D.Frame^+6)] := v23;
    D.Words[D.Check(Int64(v23)+0)] := 0;
    v24 := D.Words[D.Check(D.Frame^+8)];
    v25 := D.Words[D.Check(D.Frame^+6)];
    v26 := LongInt(Int64(v25) + (1));
    D.Words[D.Check(Int64(v24)+4)] := v26;
    v27 := D.Words[D.Check(D.Frame^+8)];
    v28 := D.Words[D.Check(D.Frame^+5)];
    v29 := LongInt(Int64(v27) + (v28));
    v30 := LongInt(Int64(v29) - (1));
    D.Words[D.Check(Int64(v27)+5)] := v30;
    v31 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v31)+6)] := 0;
    v32 := D.Words[D.Check(D.Frame^+4)];
    v33 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v32)+0)] := v33;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1477, B1507;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1477: goto B1477;
      1507: goto B1507;
    else D.Trap('invalid continuation') end;
  B1477:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(22)];
    v4 := D.Pool()+3;
    D.ForwardWords(v3,v4,2);
    v5 := D.Words[D.Global(22)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(Int64(v6)+32);
    D.Bytes[D.ByteIndex(v5,2)] := Byte(v7);
    v8 := D.Words[D.Global(22)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Check(Int64(v9)+32);
    D.Bytes[D.ByteIndex(v8,3)] := Byte(v10);
    v11 := D.Words[D.Global(22)];
    D.ResultWord(v11);
    D.ResultWord(127);
    PC := 1507;
    D.Enter(5,D.Frame^);
    Exit;
  B1507:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1508, B1513;
  var v1: LongInt;
  begin
    case PC of
      1508: goto B1508;
      1513: goto B1513;
    else D.Trap('invalid continuation') end;
  B1508:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1513;
    D.Enter(5,D.Frame^);
    Exit;
  B1513:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1514, B1518, B1523, B1524, B1529;
  var v1, v2: LongInt;
  begin
    case PC of
      1514: goto B1514;
      1518: goto B1518;
      1523: goto B1523;
      1524: goto B1524;
      1529: goto B1529;
    else D.Trap('invalid continuation') end;
  B1514:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(1524); goto B1524 end else begin D.Step(1518); goto B1518 end;
  B1518:
    v1 := D.Pool()+6;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1523;
    D.Enter(5,D.Frame^);
    Exit;
  B1523:
    D.ReturnFrame();
    Exit;
  B1524:
    v1 := D.Pool()+8;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1529;
    D.Enter(5,D.Frame^);
    Exit;
  B1529:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1530, B1534, B1539, B1540, B1545;
  var v1, v2: LongInt;
  begin
    case PC of
      1530: goto B1530;
      1534: goto B1534;
      1539: goto B1539;
      1540: goto B1540;
      1545: goto B1545;
    else D.Trap('invalid continuation') end;
  B1530:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(1540); goto B1540 end else begin D.Step(1534); goto B1534 end;
  B1534:
    v1 := D.Pool()+10;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1539;
    D.Enter(5,D.Frame^);
    Exit;
  B1539:
    D.ReturnFrame();
    Exit;
  B1540:
    v1 := D.Pool()+12;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1545;
    D.Enter(5,D.Frame^);
    Exit;
  B1545:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1546, B1549, B1574;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1546: goto B1546;
      1549: goto B1549;
      1574: goto B1574;
    else D.Trap('invalid continuation') end;
  B1546:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1549); goto B1549 end;
  B1549:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Pool()+14;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := v8 and (15);
    v10 := D.Bytes[D.ByteIndex(v7,v9)];
    D.Bytes[D.ByteIndex(v3,v6)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Int64(v11) + (1));
    D.Words[D.Check(D.Frame^+9)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := Ord(v12 = v13);
    if v14=0 then begin D.Step(1549); goto B1549 end else begin D.Step(1574); goto B1574 end;
  B1574:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1575, B1585, B1592, B1600, B1627, B1650;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1575: goto B1575;
      1585: goto B1585;
      1592: goto B1592;
      1600: goto B1600;
      1627: goto B1627;
      1650: goto B1650;
    else D.Trap('invalid continuation') end;
  B1575:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 524288);
    if v2=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1585); goto B1585 end;
  B1585:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(8);
    PC := 1592;
    D.Enter(24,D.Frame^);
    Exit;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (8));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(32);
    D.ReturnFrame();
    Exit;
  B1600:
    v1 := D.Words[D.Global(20)];
    v2 := v1 and not (255);
    v3 := LongInt(Int64(v2) - (524288));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := v7 and not (65535);
    v9 := LongInt(RolDWord(Cardinal(v8),12 and 31));
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 1627;
    D.Enter(24,D.Frame^);
    Exit;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (4));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(58);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and (65535);
    v8 := LongInt(RolDWord(Cardinal(v7),16 and 31));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (5));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 1650;
    D.Enter(24,D.Frame^);
    Exit;
  B1650:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1651, B1665, B1675, B1678;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1651: goto B1651;
      1665: goto B1665;
      1675: goto B1675;
      1678: goto B1678;
    else D.Trap('invalid continuation') end;
  B1651:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(127);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(8);
    PC := 1665;
    D.Enter(24,D.Frame^);
    Exit;
  B1665:
    v1 := D.Words[D.Global(22)];
    D.Bytes[D.ByteIndex(v1,8)] := Byte(0);
    v2 := D.Words[D.Global(22)];
    D.ResultWord(v2);
    D.ResultWord(127);
    PC := 1675;
    D.Enter(5,D.Frame^);
    Exit;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1678;
    D.Enter(5,D.Frame^);
    Exit;
  B1678:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1679, B1734, B1742, B1765, B1771, B1784, B1789, B1794, B1796;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1679: goto B1679;
      1734: goto B1734;
      1742: goto B1742;
      1765: goto B1765;
      1771: goto B1771;
      1784: goto B1784;
      1789: goto B1789;
      1794: goto B1794;
      1796: goto B1796;
    else D.Trap('invalid continuation') end;
  B1679:
    v1 := D.Words[D.Global(29)];
    v2 := D.Pool()+19;
    D.ForwardWords(v1,v2,13);
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Global(23)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,5)] := Byte(v5);
    v6 := D.Words[D.Global(29)];
    v7 := D.Words[D.Global(25)];
    v8 := KronosDivide(v7,10,kdDiv);
    v9 := KronosDivide(v8,10,kdMod);
    v10 := LongInt(Int64(48) + (v9));
    D.Bytes[D.ByteIndex(v6,16)] := Byte(v10);
    v11 := D.Words[D.Global(29)];
    v12 := D.Words[D.Global(25)];
    v13 := KronosDivide(v12,10,kdMod);
    v14 := LongInt(Int64(48) + (v13));
    D.Bytes[D.ByteIndex(v11,17)] := Byte(v14);
    v15 := D.Words[D.Global(29)];
    v16 := D.Words[D.Global(20)];
    v17 := v16 and not (255);
    D.ResultWord(v15);
    D.ResultWord(127);
    D.ResultWord(v17);
    D.ResultWord(31);
    PC := 1734;
    D.Enter(25,D.Frame^);
    Exit;
  B1734:
    v1 := D.Words[D.Global(26)];
    v2 := 32768 and (v1);
    if v2=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1742); goto B1742 end;
  B1742:
    v1 := D.Words[D.Global(29)];
    D.Bytes[D.ByteIndex(v1,41)] := Byte(68);
    v2 := D.Words[D.Global(29)];
    D.Bytes[D.ByteIndex(v2,42)] := Byte(77);
    v3 := D.Words[D.Global(29)];
    D.Bytes[D.ByteIndex(v3,43)] := Byte(65);
    begin D.Step(1784); goto B1784 end;
  B1765:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1784); goto B1784 end else begin D.Step(1771); goto B1771 end;
  B1771:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Global(21)];
    v3 := v2 and not (255);
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v3);
    D.ResultWord(40);
    PC := 1784;
    D.Enter(25,D.Frame^);
    Exit;
  B1784:
    D.ResultWord(0);
    D.ResultWord(17);
    PC := 1789;
    D.Enter(20,D.Frame^);
    Exit;
  B1789:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1794;
    D.Enter(5,D.Frame^);
    Exit;
  B1794:
    PC := 1796;
    D.Enter(21,D.Frame^);
    Exit;
  B1796:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B1797, B1807, B1829;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1797: goto B1797;
      1807: goto B1807;
      1829: goto B1829;
    else D.Trap('invalid continuation') end;
  B1797:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(26)];
    v5 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v4) shr (v3 and 31)));
    if v5=0 then begin D.Step(1829); goto B1829 end else begin D.Step(1807); goto B1807 end;
  B1807:
    v1 := D.Words[D.Global(29)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(79);
    v3 := D.Words[D.Global(29)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(78);
    v6 := D.Words[D.Global(29)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (2));
    D.Bytes[D.ByteIndex(v6,v8)] := Byte(32);
    begin D.Step(1829); goto B1829 end;
  B1829:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B1830, B1843, B1848, B1853, B1858, B1863, B1867, B1872, B1874;
  var v1, v2: LongInt;
  begin
    case PC of
      1830: goto B1830;
      1843: goto B1843;
      1848: goto B1848;
      1853: goto B1853;
      1858: goto B1858;
      1863: goto B1863;
      1867: goto B1867;
      1872: goto B1872;
      1874: goto B1874;
    else D.Trap('invalid continuation') end;
  B1830:
    v1 := D.Words[D.Global(29)];
    v2 := D.Pool()+32;
    D.ForwardWords(v1,v2,20);
    D.ResultWord(10);
    D.ResultWord(26);
    PC := 1843;
    D.Enter(29,D.Frame^);
    Exit;
  B1843:
    D.ResultWord(14);
    D.ResultWord(37);
    PC := 1848;
    D.Enter(29,D.Frame^);
    Exit;
  B1848:
    D.ResultWord(11);
    D.ResultWord(48);
    PC := 1853;
    D.Enter(29,D.Frame^);
    Exit;
  B1853:
    D.ResultWord(12);
    D.ResultWord(58);
    PC := 1858;
    D.Enter(29,D.Frame^);
    Exit;
  B1858:
    D.ResultWord(13);
    D.ResultWord(68);
    PC := 1863;
    D.Enter(29,D.Frame^);
    Exit;
  B1863:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1867;
    D.Enter(20,D.Frame^);
    Exit;
  B1867:
    v1 := D.Words[D.Global(29)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 1872;
    D.Enter(5,D.Frame^);
    Exit;
  B1872:
    PC := 1874;
    D.Enter(21,D.Frame^);
    Exit;
  B1874:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B1875, B1890, B1900, B1905, B1910, B1915, B1916, B1918, B1920, B1926, B1932, B1951, B1962, B1972, B1978, B1988, B1994, B2004, B2010, B2020, B2026, B2034, B2036;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1875: goto B1875;
      1890: goto B1890;
      1900: goto B1900;
      1905: goto B1905;
      1910: goto B1910;
      1915: goto B1915;
      1916: goto B1916;
      1918: goto B1918;
      1920: goto B1920;
      1926: goto B1926;
      1932: goto B1932;
      1951: goto B1951;
      1962: goto B1962;
      1972: goto B1972;
      1978: goto B1978;
      1988: goto B1988;
      1994: goto B1994;
      2004: goto B2004;
      2010: goto B2010;
      2020: goto B2020;
      2026: goto B2026;
      2034: goto B2034;
      2036: goto B2036;
    else D.Trap('invalid continuation') end;
  B1875:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Global(29)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(127);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1890;
    D.Enter(3,D.Frame^);
    Exit;
  B1890:
    v1 := D.Words[D.Global(29)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1920); goto B1920 end else begin D.Step(1900); goto B1900 end;
  B1900:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1905;
    D.Enter(20,D.Frame^);
    Exit;
  B1905:
    v1 := D.Pool()+52;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1910;
    D.Enter(5,D.Frame^);
    Exit;
  B1910:
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 1915;
    D.Enter(20,D.Frame^);
    Exit;
  B1915:
    D.Finished^ := True;
    Exit;
  B1916:
    PC := 1918;
    D.Enter(30,D.Frame^);
    Exit;
  B1918:
    begin D.Step(1951); goto B1951 end;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(48 <= v1);
    if v2=0 then begin D.Step(1951); goto B1951 end else begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 54);
    if v2=0 then begin D.Step(1951); goto B1951 end else begin D.Step(1932); goto B1932 end;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    v6 := v3 xor (v5);
    D.Words[D.Global(26)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(23)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v8 = v9);
    D.ResultWord(v7);
    D.ResultWord(v10);
    PC := 1951;
    D.Enter(31,D.Frame^);
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2 = 66);
    if v3=0 then begin D.Step(1972); goto B1972 end else begin D.Step(1962); goto B1962 end;
  B1962:
    v1 := D.Words[D.Global(26)];
    v2 := v1 xor (16384);
    D.Words[D.Global(26)] := v2;
    begin D.Step(2034); goto B2034 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 77);
    if v2=0 then begin D.Step(1988); goto B1988 end else begin D.Step(1978); goto B1978 end;
  B1978:
    v1 := D.Words[D.Global(26)];
    v2 := v1 xor (2048);
    D.Words[D.Global(26)] := v2;
    begin D.Step(2034); goto B2034 end;
  B1988:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 68);
    if v2=0 then begin D.Step(2004); goto B2004 end else begin D.Step(1994); goto B1994 end;
  B1994:
    v1 := D.Words[D.Global(26)];
    v2 := v1 xor (4096);
    D.Words[D.Global(26)] := v2;
    begin D.Step(2034); goto B2034 end;
  B2004:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 76);
    if v2=0 then begin D.Step(2020); goto B2020 end else begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Global(26)];
    v2 := v1 xor (8192);
    D.Words[D.Global(26)] := v2;
    begin D.Step(2034); goto B2034 end;
  B2020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 87);
    if v2=0 then begin D.Step(2034); goto B2034 end else begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Global(26)];
    v2 := v1 xor (1024);
    D.Words[D.Global(26)] := v2;
    begin D.Step(2034); goto B2034 end;
  B2034:
    PC := 2036;
    D.Enter(28,D.Frame^);
    Exit;
  B2036:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2037, B2043, B2044, B2046, B2048, B2050, B2057, B2059, B2073, B2076, B2081;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2037: goto B2037;
      2043: goto B2043;
      2044: goto B2044;
      2046: goto B2046;
      2048: goto B2048;
      2050: goto B2050;
      2057: goto B2057;
      2059: goto B2059;
      2073: goto B2073;
      2076: goto B2076;
      2081: goto B2081;
    else D.Trap('invalid continuation') end;
  B2037:
    v1 := D.Words[D.Global(32)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(32)] := v2;
    begin D.Step(2043); goto B2043 end;
  B2043:
    PC := 2044;
    D.Enter(4,D.Frame^);
    Exit;
  B2044:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2050); goto B2050 end else begin D.Step(2046); goto B2046 end;
  B2046:
    PC := 2048;
    D.Enter(32,D.Frame^);
    Exit;
  B2048:
    begin D.Step(2043); goto B2043 end;
  B2050:
    v1 := D.Words[D.Global(32)];
    v2 := D.Words[D.Global(33)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2076); goto B2076 end else begin D.Step(2057); goto B2057 end;
  B2057:
    PC := 2059;
    D.Enter(27,D.Frame^);
    Exit;
  B2059:
    v1 := D.Words[D.Global(32)];
    v2 := D.Check(Int64(v1)+50);
    D.Words[D.Global(33)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := 32768 and (v3);
    if v4=0 then begin D.Step(2076); goto B2076 end else begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 2076;
    D.Enter(9,D.Frame^);
    Exit;
  B2076:
    v1 := D.Global(30);
    v2 := D.Global(31);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2081;
    D.TransferProcess();
    Exit;
  B2081:
    begin D.Step(2037); goto B2037 end;
  end;
  procedure Routine34;
  label B2083, B2111;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2083: goto B2083;
      2111: goto B2111;
    else D.Trap('invalid continuation') end;
  B2083:
    D.Reserve(1);
    D.Words[D.Global(32)] := 0;
    D.Words[D.Global(33)] := 50;
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Token(0,33);
    v4 := D.Global(30);
    D.ResultWord(v3);
    D.ResultWord(745472);
    D.ResultWord(1024);
    D.ResultWord(v4);
    PC := 2111;
    D.Enter(19,D.Frame^);
    Exit;
  B2111:
    D.Words[D.Check(D.Frame^+4)] := 2;
    v1 := D.Words[D.Global(30)];
    D.Words[D.Check(Int64(2)+0)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Global(31);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(30)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := v6 and not (3);
    D.Words[D.Check(Int64(v5)+3)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2133, B2154;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2133: goto B2133;
      2154: goto B2154;
    else D.Trap('invalid continuation') end;
  B2133:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+53;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Global(23)];
    v5 := LongInt(Int64(48) + (v4));
    D.Bytes[D.ByteIndex(v3,2)] := Byte(v5);
    v6 := D.Words[D.Global(22)];
    D.ResultWord(v6);
    D.ResultWord(127);
    PC := 2154;
    D.Enter(5,D.Frame^);
    Exit;
  B2154:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2155, B2163, B2168, B2176, B2182, B2187, B2192, B2196, B2197, B2201, B2202, B2204, B2206, B2208, B2213, B2215, B2219, B2224, B2229, B2234;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2155: goto B2155;
      2163: goto B2163;
      2168: goto B2168;
      2176: goto B2176;
      2182: goto B2182;
      2187: goto B2187;
      2192: goto B2192;
      2196: goto B2196;
      2197: goto B2197;
      2201: goto B2201;
      2202: goto B2202;
      2204: goto B2204;
      2206: goto B2206;
      2208: goto B2208;
      2213: goto B2213;
      2215: goto B2215;
      2219: goto B2219;
      2224: goto B2224;
      2229: goto B2229;
      2234: goto B2234;
    else D.Trap('invalid continuation') end;
  B2155:
    v1 := D.Words[D.Global(26)];
    v2 := 16384 and (v1);
    if v2=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2163); goto B2163 end;
  B2163:
    v1 := D.Pool()+55;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2168;
    D.Enter(5,D.Frame^);
    Exit;
  B2168:
    v1 := D.Words[D.Global(26)];
    v2 := 1024 and (v1);
    if v2=0 then begin D.Step(2215); goto B2215 end else begin D.Step(2176); goto B2176 end;
  B2176:
    v1 := D.Words[D.Global(34)];
    v2 := Ord(v1 > 7);
    if v2=0 then begin D.Step(2215); goto B2215 end else begin D.Step(2182); goto B2182 end;
  B2182:
    D.ResultWord(22);
    D.ResultWord(0);
    PC := 2187;
    D.Enter(20,D.Frame^);
    Exit;
  B2187:
    v1 := D.Pool()+56;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 2192;
    D.Enter(5,D.Frame^);
    Exit;
  B2192:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    begin D.Step(2196); goto B2196 end;
  B2196:
    PC := 2197;
    D.Enter(4,D.Frame^);
    Exit;
  B2197:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2196); goto B2196 end else begin D.Step(2201); goto B2201 end;
  B2201:
    PC := 2202;
    D.Enter(4,D.Frame^);
    Exit;
  B2202:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2208); goto B2208 end else begin D.Step(2204); goto B2204 end;
  B2204:
    PC := 2206;
    D.Enter(32,D.Frame^);
    Exit;
  B2206:
    begin D.Step(2201); goto B2201 end;
  B2208:
    D.ResultWord(22);
    D.ResultWord(0);
    PC := 2213;
    D.Enter(20,D.Frame^);
    Exit;
  B2213:
    PC := 2215;
    D.Enter(21,D.Frame^);
    Exit;
  B2215:
    D.ResultWord(12);
    D.ResultWord(0);
    PC := 2219;
    D.Enter(20,D.Frame^);
    Exit;
  B2219:
    v1 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2224;
    D.Enter(5,D.Frame^);
    Exit;
  B2224:
    D.ResultWord(21);
    D.ResultWord(0);
    PC := 2229;
    D.Enter(20,D.Frame^);
    Exit;
  B2229:
    v1 := D.Pool()+60;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2234;
    D.Enter(5,D.Frame^);
    Exit;
  B2234:
    v1 := D.Global(34);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Mask^;
    v3 := v2 or (2);
    D.Mask^ := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2242, B2253, B2278, B2284, B2289, B2292, B2296, B2298, B2308, B2320, B2335, B2340, B2341, B2343;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      2242: goto B2242;
      2253: goto B2253;
      2278: goto B2278;
      2284: goto B2284;
      2289: goto B2289;
      2292: goto B2292;
      2296: goto B2296;
      2298: goto B2298;
      2308: goto B2308;
      2320: goto B2320;
      2335: goto B2335;
      2340: goto B2340;
      2341: goto B2341;
      2343: goto B2343;
    else D.Trap('invalid continuation') end;
  B2242:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(3) + (v4));
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2253;
    D.Enter(20,D.Frame^);
    Exit;
  B2253:
    v1 := D.Words[D.Global(22)];
    v2 := D.Pool()+61;
    D.ForwardWords(v1,v2,3);
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := KronosDivide(v5,10,kdMod);
    v7 := LongInt(Int64(48) + (v6));
    D.Bytes[D.ByteIndex(v3,5)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Global(26)];
    v11 := Ord((Cardinal(v9)<32) and Odd(Cardinal(v10) shr (v9 and 31)));
    if v11=0 then begin D.Step(2284); goto B2284 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.Words[D.Global(22)];
    D.Bytes[D.ByteIndex(v1,6)] := Byte(43);
    begin D.Step(2284); goto B2284 end;
  B2284:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 2289;
    D.Enter(5,D.Frame^);
    Exit;
  B2289:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2292;
    D.Enter(5,D.Frame^);
    Exit;
  B2292:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(2341); goto B2341 end else begin D.Step(2296); goto B2296 end;
  B2296:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2298); goto B2298 end;
  B2298:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2298); goto B2298 end else begin D.Step(2308); goto B2308 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(71) - (v1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(0);
    begin D.Step(2320); goto B2320 end;
  B2320:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(2320); goto B2320 end else begin D.Step(2335); goto B2335 end;
  B2335:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 2340;
    D.Enter(5,D.Frame^);
    Exit;
  B2340:
    D.ReturnFrame();
    Exit;
  B2341:
    PC := 2343;
    D.Enter(21,D.Frame^);
    Exit;
  B2343:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2344, B2359, B2365, B2368, B2375, B2377, B2384, B2386, B2393, B2395, B2402, B2404, B2411, B2413, B2420, B2422, B2429, B2431, B2435, B2438;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2344: goto B2344;
      2359: goto B2359;
      2365: goto B2365;
      2368: goto B2368;
      2375: goto B2375;
      2377: goto B2377;
      2384: goto B2384;
      2386: goto B2386;
      2393: goto B2393;
      2395: goto B2395;
      2402: goto B2402;
      2404: goto B2404;
      2411: goto B2411;
      2413: goto B2413;
      2420: goto B2420;
      2422: goto B2422;
      2429: goto B2429;
      2431: goto B2431;
      2435: goto B2435;
      2438: goto B2438;
    else D.Trap('invalid continuation') end;
  B2344:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+140;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 2359;
    D.Enter(22,D.Frame^);
    Exit;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2431); goto B2431 end else begin D.Step(2365); goto B2365 end;
  B2365:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2368:
    v1 := D.Pool()+64;
    D.ResultWord(v1);
    D.ResultWord(37);
    PC := 2375;
    D.Enter(37,D.Frame^);
    Exit;
  B2375:
    begin D.Step(2435); goto B2435 end;
  B2377:
    v1 := D.Pool()+74;
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 2384;
    D.Enter(37,D.Frame^);
    Exit;
  B2384:
    begin D.Step(2435); goto B2435 end;
  B2386:
    v1 := D.Pool()+83;
    D.ResultWord(v1);
    D.ResultWord(40);
    PC := 2393;
    D.Enter(37,D.Frame^);
    Exit;
  B2393:
    begin D.Step(2435); goto B2435 end;
  B2395:
    v1 := D.Pool()+94;
    D.ResultWord(v1);
    D.ResultWord(41);
    PC := 2402;
    D.Enter(37,D.Frame^);
    Exit;
  B2402:
    begin D.Step(2435); goto B2435 end;
  B2404:
    v1 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 2411;
    D.Enter(37,D.Frame^);
    Exit;
  B2411:
    begin D.Step(2435); goto B2435 end;
  B2413:
    v1 := D.Pool()+114;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 2420;
    D.Enter(37,D.Frame^);
    Exit;
  B2420:
    begin D.Step(2435); goto B2435 end;
  B2422:
    v1 := D.Pool()+123;
    D.ResultWord(v1);
    D.ResultWord(64);
    PC := 2429;
    D.Enter(37,D.Frame^);
    Exit;
  B2429:
    begin D.Step(2435); goto B2435 end;
  B2431:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2435:
    D.ResultWord(0);
    PC := 2438;
    D.Enter(22,D.Frame^);
    Exit;
  B2438:
    v1 := D.Mask^;
    v2 := v1 or (2);
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B2443, B2459, B2464;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2443: goto B2443;
      2459: goto B2459;
      2464: goto B2464;
    else D.Trap('invalid continuation') end;
  B2443:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(22)];
    v3 := D.Pool()+147;
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Global(22)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(127);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2459;
    D.Enter(25,D.Frame^);
    Exit;
  B2459:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(127);
    PC := 2464;
    D.Enter(5,D.Frame^);
    Exit;
  B2464:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B2465, B2476, B2478, B2481, B2488, B2495, B2504;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2465: goto B2465;
      2476: goto B2476;
      2478: goto B2478;
      2481: goto B2481;
      2488: goto B2488;
      2495: goto B2495;
      2504: goto B2504;
    else D.Trap('invalid continuation') end;
  B2465:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    PC := 2476;
    D.Enter(36,D.Frame^);
    Exit;
  B2476:
    PC := 2478;
    D.Enter(35,D.Frame^);
    Exit;
  B2478:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2481;
    D.Enter(38,D.Frame^);
    Exit;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+151;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2488;
    D.Enter(26,D.Frame^);
    Exit;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 2495;
    D.Enter(26,D.Frame^);
    Exit;
  B2495:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := v1 xor (v2);
    v4 := D.Pool()+153;
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    PC := 2504;
    D.Enter(26,D.Frame^);
    Exit;
  B2504:
    v1 := D.Mask^;
    v2 := v1 or (2);
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B2509, B2519, B2525, B2532;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2509: goto B2509;
      2519: goto B2519;
      2525: goto B2525;
      2532: goto B2532;
    else D.Trap('invalid continuation') end;
  B2509:
    D.SaveValues();
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2519;
    D.Enter(39,D.Frame^);
    Exit;
  B2519:
    v1 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 2525;
    D.Enter(5,D.Frame^);
    Exit;
  B2525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+159;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2532;
    D.Enter(26,D.Frame^);
    Exit;
  B2532:
    v1 := D.Mask^;
    v2 := v1 or (2);
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B2537, B2548, B2553, B2560;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2537: goto B2537;
      2548: goto B2548;
      2553: goto B2553;
      2560: goto B2560;
    else D.Trap('invalid continuation') end;
  B2537:
    D.SaveValues();
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2548;
    D.Enter(40,D.Frame^);
    Exit;
  B2548:
    v1 := D.Pool()+160;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2553;
    D.Enter(5,D.Frame^);
    Exit;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+161;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2560;
    D.Enter(26,D.Frame^);
    Exit;
  B2560:
    v1 := D.Mask^;
    v2 := v1 or (2);
    D.Mask^ := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B2565, B2576, B2583;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2565: goto B2565;
      2576: goto B2576;
      2583: goto B2583;
    else D.Trap('invalid continuation') end;
  B2565:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(26)];
    v4 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v3) shr (v2 and 31)));
    D.Words[D.Check(D.Frame^+5)] := v4;
    if v4=0 then begin D.Step(2583); goto B2583 end else begin D.Step(2576); goto B2576 end;
  B2576:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(23)] := v1;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 2583;
    D.Enter(31,D.Frame^);
    Exit;
  B2583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B2585, B2590;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2585: goto B2585;
      2590: goto B2590;
    else D.Trap('invalid continuation') end;
  B2585:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2590;
    D.Enter(31,D.Frame^);
    Exit;
  B2590:
    v1 := D.Words[D.Global(23)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(23)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Global(20)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B2601, B2608, B2610, B2618, B2620, B2623, B2625, B2633, B2635, B2638, B2640, B2649, B2651, B2654, B2656, B2666, B2668, B2671, B2673, B2682, B2684, B2687, B2689, B2698, B2700, B2703, B2705, B2713, B2715;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2601: goto B2601;
      2608: goto B2608;
      2610: goto B2610;
      2618: goto B2618;
      2620: goto B2620;
      2623: goto B2623;
      2625: goto B2625;
      2633: goto B2633;
      2635: goto B2635;
      2638: goto B2638;
      2640: goto B2640;
      2649: goto B2649;
      2651: goto B2651;
      2654: goto B2654;
      2656: goto B2656;
      2666: goto B2666;
      2668: goto B2668;
      2671: goto B2671;
      2673: goto B2673;
      2682: goto B2682;
      2684: goto B2684;
      2687: goto B2687;
      2689: goto B2689;
      2698: goto B2698;
      2700: goto B2700;
      2703: goto B2703;
      2705: goto B2705;
      2713: goto B2713;
      2715: goto B2715;
    else D.Trap('invalid continuation') end;
  B2601:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(0);
    PC := 2608;
    D.Enter(43,D.Frame^);
    Exit;
  B2608:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2620); goto B2620 end else begin D.Step(2610); goto B2610 end;
  B2610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Token(0,39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2618;
    D.Enter(12,D.Frame^);
    Exit;
  B2618:
    PC := 2620;
    D.Enter(44,D.Frame^);
    Exit;
  B2620:
    D.ResultWord(1);
    PC := 2623;
    D.Enter(43,D.Frame^);
    Exit;
  B2623:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2635); goto B2635 end else begin D.Step(2625); goto B2625 end;
  B2625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Token(0,39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2633;
    D.Enter(13,D.Frame^);
    Exit;
  B2633:
    PC := 2635;
    D.Enter(44,D.Frame^);
    Exit;
  B2635:
    D.ResultWord(2);
    PC := 2638;
    D.Enter(43,D.Frame^);
    Exit;
  B2638:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2651); goto B2651 end else begin D.Step(2640); goto B2640 end;
  B2640:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Token(0,39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 2649;
    D.Enter(14,D.Frame^);
    Exit;
  B2649:
    PC := 2651;
    D.Enter(44,D.Frame^);
    Exit;
  B2651:
    D.ResultWord(3);
    PC := 2654;
    D.Enter(43,D.Frame^);
    Exit;
  B2654:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2656); goto B2656 end;
  B2656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(24)];
    v4 := -(1);
    v5 := D.Token(0,39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2666;
    D.Enter(14,D.Frame^);
    Exit;
  B2666:
    PC := 2668;
    D.Enter(44,D.Frame^);
    Exit;
  B2668:
    D.ResultWord(4);
    PC := 2671;
    D.Enter(43,D.Frame^);
    Exit;
  B2671:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2684); goto B2684 end else begin D.Step(2673); goto B2673 end;
  B2673:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Token(0,39);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2682;
    D.Enter(16,D.Frame^);
    Exit;
  B2682:
    PC := 2684;
    D.Enter(44,D.Frame^);
    Exit;
  B2684:
    D.ResultWord(5);
    PC := 2687;
    D.Enter(43,D.Frame^);
    Exit;
  B2687:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2700); goto B2700 end else begin D.Step(2689); goto B2689 end;
  B2689:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Token(0,41);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2698;
    D.Enter(17,D.Frame^);
    Exit;
  B2698:
    PC := 2700;
    D.Enter(44,D.Frame^);
    Exit;
  B2700:
    D.ResultWord(6);
    PC := 2703;
    D.Enter(43,D.Frame^);
    Exit;
  B2703:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2715); goto B2715 end else begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(24)];
    v4 := D.Token(0,40);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2713;
    D.Enter(15,D.Frame^);
    Exit;
  B2713:
    PC := 2715;
    D.Enter(44,D.Frame^);
    Exit;
  B2715:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B2716, B2727, B2734, B2742, B2750, B2754, B2762, B2768, B2776, B2790, B2794, B2807, B2813, B2819, B2826;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2716: goto B2716;
      2727: goto B2727;
      2734: goto B2734;
      2742: goto B2742;
      2750: goto B2750;
      2754: goto B2754;
      2762: goto B2762;
      2768: goto B2768;
      2776: goto B2776;
      2790: goto B2790;
      2794: goto B2794;
      2807: goto B2807;
      2813: goto B2813;
      2819: goto B2819;
      2826: goto B2826;
    else D.Trap('invalid continuation') end;
  B2716:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Mask^;
    v4 := v3 or (2);
    D.Mask^ := v4;
    D.Words[D.Global(24)] := 1;
    begin D.Step(2727); goto B2727 end;
  B2727:
    v1 := D.Words[D.Global(26)];
    v2 := v1 and (127);
    if v2=0 then begin D.Step(2819); goto B2819 end else begin D.Step(2734); goto B2734 end;
  B2734:
    v1 := D.Words[D.Global(26)];
    v2 := v1 and (14336);
    if v2=0 then begin D.Step(2819); goto B2819 end else begin D.Step(2742); goto B2742 end;
  B2742:
    v1 := D.Words[D.Global(26)];
    v2 := 8192 and (v1);
    if v2=0 then begin D.Step(2754); goto B2754 end else begin D.Step(2750); goto B2750 end;
  B2750:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2754;
    D.Enter(42,D.Frame^);
    Exit;
  B2754:
    v1 := D.Words[D.Global(26)];
    v2 := 2048 and (v1);
    if v2=0 then begin D.Step(2768); goto B2768 end else begin D.Step(2762); goto B2762 end;
  B2762:
    v1 := D.Words[D.Global(27)];
    v2 := D.Words[D.Global(28)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2768;
    D.Enter(42,D.Frame^);
    Exit;
  B2768:
    v1 := D.Words[D.Global(26)];
    v2 := 4096 and (v1);
    if v2=0 then begin D.Step(2794); goto B2794 end else begin D.Step(2776); goto B2776 end;
  B2776:
    v1 := D.Global(26);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 15);
    v3 := D.Words[D.Global(27)];
    v4 := LongInt(Int64(v3) + (4096));
    v5 := D.Words[D.Global(28)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2790;
    D.Enter(42,D.Frame^);
    Exit;
  B2790:
    v1 := D.Global(26);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 15);
    begin D.Step(2794); goto B2794 end;
  B2794:
    v1 := -(1);
    v2 := D.Words[D.Global(24)];
    v3 := v1 xor (v2);
    D.Words[D.Global(24)] := v3;
    v4 := D.Words[D.Global(25)];
    v5 := v4 and (1);
    if v5=0 then begin D.Step(2813); goto B2813 end else begin D.Step(2807); goto B2807 end;
  B2807:
    v1 := D.Words[D.Global(24)];
    v2 := LongInt(RolDWord(Cardinal(v1),1 and 31));
    D.Words[D.Global(24)] := v2;
    begin D.Step(2813); goto B2813 end;
  B2813:
    v1 := D.Words[D.Global(25)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(25)] := v2;
    begin D.Step(2819); goto B2819 end;
  B2819:
    v1 := D.Words[D.Global(25)];
    v2 := Ord(v1 = 64);
    if v2=0 then begin D.Step(2727); goto B2727 end else begin D.Step(2826); goto B2826 end;
  B2826:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B2827, B2832, B2837, B2845;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2827: goto B2827;
      2832: goto B2832;
      2837: goto B2837;
      2845: goto B2845;
    else D.Trap('invalid continuation') end;
  B2827:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 20;
    begin D.Step(2832); goto B2832 end;
  B2832:
    v1 := D.Pool()+162;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2837;
    D.Enter(5,D.Frame^);
    Exit;
  B2837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2832); goto B2832 end else begin D.Step(2845); goto B2845 end;
  B2845:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B2846, B2859, B2864, B2872, B2875, B2877, B2886, B2889, B2895, B2898;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2846: goto B2846;
      2859: goto B2859;
      2864: goto B2864;
      2872: goto B2872;
      2875: goto B2875;
      2877: goto B2877;
      2886: goto B2886;
      2889: goto B2889;
      2895: goto B2895;
      2898: goto B2898;
    else D.Trap('invalid continuation') end;
  B2846:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(Int64(v3)+0)] := 32;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(2859); goto B2859 end;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2895); goto B2895 end else begin D.Step(2864); goto B2864 end;
  B2864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 96);
    if v4=0 then begin D.Step(2877); goto B2877 end else begin D.Step(2872); goto B2872 end;
  B2872:
    D.ResultWord(1);
    PC := 2875;
    D.Enter(23,D.Frame^);
    Exit;
  B2875:
    begin D.Step(2889); goto B2889 end;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 2886;
    D.Enter(5,D.Frame^);
    Exit;
  B2886:
    D.ResultWord(0);
    PC := 2889;
    D.Enter(23,D.Frame^);
    Exit;
  B2889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(2859); goto B2859 end;
  B2895:
    D.ResultWord(0);
    PC := 2898;
    D.Enter(23,D.Frame^);
    Exit;
  B2898:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2899, B2906, B2911, B2916, B2918, B2920, B2924, B2928, B2937, B2941, B2943, B2948, B2950, B2955, B2962;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2899: goto B2899;
      2906: goto B2906;
      2911: goto B2911;
      2916: goto B2916;
      2918: goto B2918;
      2920: goto B2920;
      2924: goto B2924;
      2928: goto B2928;
      2937: goto B2937;
      2941: goto B2941;
      2943: goto B2943;
      2948: goto B2948;
      2950: goto B2950;
      2955: goto B2955;
      2962: goto B2962;
    else D.Trap('invalid continuation') end;
  B2899:
    D.Reserve(2);
    v1 := D.Pool()+164;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 2906;
    D.Enter(5,D.Frame^);
    Exit;
  B2906:
    v1 := D.Pool()+166;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2911;
    D.Enter(5,D.Frame^);
    Exit;
  B2911:
    v1 := D.Pool()+167;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 2916;
    D.Enter(5,D.Frame^);
    Exit;
  B2916:
    PC := 2918;
    D.Enter(27,D.Frame^);
    Exit;
  B2918:
    PC := 2920;
    D.Enter(28,D.Frame^);
    Exit;
  B2920:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 6;
    begin D.Step(2924); goto B2924 end;
  B2924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2928;
    D.Enter(31,D.Frame^);
    Exit;
  B2928:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2924); goto B2924 end else begin D.Step(2937); goto B2937 end;
  B2937:
    D.ResultWord(11);
    D.ResultWord(0);
    PC := 2941;
    D.Enter(20,D.Frame^);
    Exit;
  B2941:
    PC := 2943;
    D.Enter(46,D.Frame^);
    Exit;
  B2943:
    D.ResultWord(23);
    D.ResultWord(0);
    PC := 2948;
    D.Enter(20,D.Frame^);
    Exit;
  B2948:
    PC := 2950;
    D.Enter(46,D.Frame^);
    Exit;
  B2950:
    D.ResultWord(24);
    D.ResultWord(2);
    PC := 2955;
    D.Enter(20,D.Frame^);
    Exit;
  B2955:
    v1 := D.Pool()+168;
    D.ResultWord(v1);
    D.ResultWord(84);
    PC := 2962;
    D.Enter(47,D.Frame^);
    Exit;
  B2962:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2963, B2999, B3000, B3002, B3005, B3007, B3015;
  var v1, v2: LongInt;
  begin
    case PC of
      2963: goto B2963;
      2999: goto B2999;
      3000: goto B3000;
      3002: goto B3002;
      3005: goto B3005;
      3007: goto B3007;
      3015: goto B3015;
    else D.Trap('invalid continuation') end;
  B2963:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Global(27)] := 655360;
    D.Words[D.Global(28)] := 737216;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(23)] := 0;
    D.Words[D.Global(26)] := 30783;
    D.Words[D.Global(34)] := 0;
    PC := 2999;
    D.Enter(8,D.Frame^);
    Exit;
  B2999:
    PC := 3000;
    D.Enter(1,D.Frame^);
    Exit;
  B3000:
    PC := 3002;
    D.Enter(30,D.Frame^);
    Exit;
  B3002:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 3005;
    D.Enter(9,D.Frame^);
    Exit;
  B3005:
    PC := 3007;
    D.Enter(34,D.Frame^);
    Exit;
  B3007:
    D.ResultWord(4);
    D.ResultWord(131071);
    PC := 3015;
    D.Enter(45,D.Frame^);
    Exit;
  B3015:
    begin D.Step(3007); goto B3007 end;
  end;
begin
  case PC of
    192..192: Routine1;
    294..387: Routine2;
    402..480: Routine3;
    494..507: Routine4;
    528..553: Routine5;
    558..586: Routine6;
    587..653: Routine7;
    654..654: Routine8;
    696..736: Routine9;
    737..791: Routine10;
    792..857: Routine11;
    858..926: Routine12;
    927..937: Routine13;
    938..1045: Routine14;
    1046..1169: Routine15;
    1170..1253: Routine16;
    1254..1326: Routine18;
    1327..1408: Routine17;
    1409..1409: Routine19;
    1477..1507: Routine20;
    1508..1513: Routine21;
    1514..1529: Routine22;
    1530..1545: Routine23;
    1546..1574: Routine24;
    1575..1650: Routine25;
    1651..1678: Routine26;
    1679..1796: Routine27;
    1797..1829: Routine29;
    1830..1874: Routine28;
    1875..2036: Routine32;
    2037..2081: Routine33;
    2083..2111: Routine34;
    2133..2154: Routine35;
    2155..2234: Routine36;
    2242..2343: Routine37;
    2344..2438: Routine31;
    2443..2464: Routine38;
    2465..2504: Routine39;
    2509..2532: Routine40;
    2537..2560: Routine41;
    2565..2583: Routine43;
    2585..2590: Routine44;
    2601..2715: Routine42;
    2716..2826: Routine45;
    2827..2845: Routine46;
    2846..2898: Routine47;
    2899..2962: Routine30;
    2963..3015: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
