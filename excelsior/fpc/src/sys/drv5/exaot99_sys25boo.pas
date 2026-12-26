unit ExAot99_sys25boo;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv5/sys25boo.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init99(var Image: TCodeModule);
procedure Run99(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init99(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    115,121,115,50,53,98,111,111,0,0,0,0,105,108,108,101,103,97,108,32,83,89,83,84,69,77,46,66,79,79,84,32,
    102,105,108,101,10,13,0,0,116,111,111,32,115,109,97,108,108,32,109,101,109,111,114,121,10,13,0,0,155,72,27,63,
    50,59,48,84,0,0,0,0,155,74,0,0,13,10,102,100,0,0,0,0,32,32,0,0,13,10,119,100,0,0,0,0,
    32,32,0,0,75,66,13,10,0,0,0,0,132,9,0,0,100,0,0,0,205,0,0,0,28,1,0,0,225,0,0,0,
    74,1,0,0,161,1,0,0,174,1,0,0,223,1,0,0,240,1,0,0,248,1,0,0,8,2,0,0,69,2,0,0,
    215,2,0,0,220,3,0,0,167,4,0,0,201,5,0,0,117,5,0,0,232,6,0,0,17,7,0,0,86,7,0,0,
    1,8,0,0,60,8,0,0,52,8,0,0,21,9,0,0,13,0,0,0,30,0,0,0);

  begin with Image do begin
    Name := 'sys25boo'; Path := Name+'.pas';
    Pool := 27; Procs := 25; Code := Procs;
    Multi := 1; Extra := 30;
    Globals := 24; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run99(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B100, B110, B114, B128, B134, B136, B138, B142, B147, B151, B155, B161, B179, B186, B190;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      100: goto B100;
      110: goto B110;
      114: goto B114;
      128: goto B128;
      134: goto B134;
      136: goto B136;
      138: goto B138;
      142: goto B142;
      147: goto B147;
      151: goto B151;
      155: goto B155;
      161: goto B161;
      179: goto B179;
      186: goto B186;
      190: goto B190;
    else D.Trap('invalid continuation') end;
  B100:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(9)];
    D.ResultWord(v5);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(110); goto B110 end else begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Argument();
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Global(3)];
    v5 := v3 and (v4);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Global(11)];
    D.Bytes[D.ByteIndex(v6,12)] := Byte(1);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+13)] := v9;
    begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(136); goto B136 end end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(136); goto B136 end;
  B136:
    v1 := D.Argument();
    if v1=0 then begin D.Step(142); goto B142 end else begin D.Step(138); goto B138 end;
  B138:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(179); goto B179 end;
  B142:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(151); goto B151 end else begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(155); goto B155 end;
  B151:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 = v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(179); goto B179 end else begin D.Step(161); goto B161 end;
  B161:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Global(5)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v6,v7)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Global(5)] := v9;
    begin D.Step(128); goto B128 end;
  B179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(9)];
    D.ResultWord(v5);
    begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Argument();
    D.ResultWord(v1);
    D.ResultWord(v1);
    D.TestResetByte();
    v2 := D.Argument();
    if v2=0 then begin D.Step(186); goto B186 end else begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Argument();
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := D.Words[D.Global(2)];
    v6 := v4 and not (v5);
    v7 := D.Words[D.Global(5)];
    v8 := LongInt(RolDWord(Cardinal(v7),16 and 31));
    v9 := v6 or (v8);
    v10 := v9 or (1);
    D.Words[D.Check(Int64(v2)+3)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B205, B213, B220, B224;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      205: goto B205;
      213: goto B213;
      220: goto B220;
      224: goto B224;
    else D.Trap('invalid continuation') end;
  B205:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(213); goto B213 end;
  B213:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 220;
    D.Enter(1,D.Frame^);
    Exit;
  B220:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(213); goto B213 end else begin D.Step(224); goto B224 end;
  B224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B225, B244, B249, B265, B270;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      225: goto B225;
      244: goto B244;
      249: goto B249;
      265: goto B265;
      270: goto B270;
    else D.Trap('invalid continuation') end;
  B225:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := KronosDivide(v3,10,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := KronosDivide(v5,10,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(265); goto B265 end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(270); goto B270 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(32);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (7));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(244); goto B244 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 270;
    D.Enter(4,v3);
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(48) + (v5));
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (7));
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B284, B298, B300, B305, B319, B322, B329;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      284: goto B284;
      298: goto B298;
      300: goto B300;
      305: goto B305;
      319: goto B319;
      322: goto B322;
      329: goto B329;
    else D.Trap('invalid continuation') end;
  B284:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(300); goto B300 end else begin D.Step(298); goto B298 end;
  B298:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(319); goto B319 end else begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(45);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Abs(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 322;
    D.Enter(4,D.Frame^);
    Exit;
  B322:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 329;
    D.Enter(2,D.Frame^);
    Exit;
  B329:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B330;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      330: goto B330;
    else D.Trap('invalid continuation') end;
  B330:
    D.Reserve(2);
    D.Words[D.Global(2)] := -65536;
    D.Words[D.Global(3)] := 65535;
    D.Words[D.Check(D.Frame^+5)] := 9;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    v3 := LongInt(Int64(1015824) + (v2));
    v4 := SarLongInt(v3,2 and 31);
    v5 := LongInt(Int64(524288) + (v4));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := v6 and (65535);
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := SarLongInt(v9,2 and 31);
    v11 := LongInt(Int64(v8) + (v10));
    D.Words[D.Global(11)] := v11;
    D.Words[D.Global(10)] := v11;
    v12 := D.Words[D.Global(11)];
    v13 := LongInt(Cardinal(v12) shl (2 and 31));
    v14 := LongInt(Int64(v13) + (12));
    D.Words[D.Global(9)] := v14;
    v15 := D.Words[D.Global(10)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(RorDWord(Cardinal(v16),16 and 31));
    v18 := v17 and (65535);
    D.Words[D.Global(5)] := v18;
    v19 := D.Words[D.Global(10)];
    v20 := D.Words[D.Check(Int64(v19)+5)];
    v21 := LongInt(RorDWord(Cardinal(v20),16 and 31));
    v22 := v21 and (65535);
    D.Words[D.Global(6)] := v22;
    v23 := D.Words[D.Global(10)];
    v24 := D.Words[D.Check(Int64(v23)+5)];
    v25 := v24 and (65535);
    D.Words[D.Global(7)] := v25;
    v26 := D.Words[D.Global(6)];
    v27 := D.Words[D.Global(7)];
    v28 := LongInt(Int64(v26) - (v27));
    v29 := LongInt(Int64(v28) + (1));
    D.Words[D.Global(8)] := v29;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B417, B429;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      417: goto B417;
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B417:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (255);
    v4 := D.Words[D.Global(17)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := v3 or (v5);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(417); goto B417 end else begin D.Step(429); goto B429 end;
  B429:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B430, B440, B449, B459, B469, B478;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      430: goto B430;
      440: goto B440;
      449: goto B449;
      459: goto B459;
      469: goto B469;
      478: goto B478;
    else D.Trap('invalid continuation') end;
  B430:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+0)] := 767;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+0)] := 5;
    PC := 440;
    D.Enter(6,D.Frame^);
    Exit;
  B440:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(430); goto B430 end else begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+0)] := 1279;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+0)] := 5;
    PC := 459;
    D.Enter(6,D.Frame^);
    Exit;
  B459:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+0)] := 767;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v2)+0)] := 5;
    PC := 469;
    D.Enter(6,D.Frame^);
    Exit;
  B469:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(459); goto B459 end else begin D.Step(478); goto B478 end;
  B478:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B479;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      479: goto B479;
    else D.Trap('invalid continuation') end;
  B479:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(RorDWord(Cardinal(v6),8 and 31));
    v8 := v7 and (65280);
    v9 := v4 or (v8);
    D.ResultWord(v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B496;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      496: goto B496;
    else D.Trap('invalid continuation') end;
  B496:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B504, B516, B517, B518, B519;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      504: goto B504;
      516: goto B516;
      517: goto B517;
      518: goto B518;
      519: goto B519;
    else D.Trap('invalid continuation') end;
  B504:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (255);
    v5 := Ord(v4 < 4);
    if v5=0 then begin D.Step(518); goto B518 end else begin D.Step(516); goto B516 end;
  B516:
    PC := 517;
    D.Enter(9,D.Frame^);
    Exit;
  B517:
    D.ReturnFrame();
    Exit;
  B518:
    PC := 519;
    D.Enter(8,D.Frame^);
    Exit;
  B519:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B520, B525, B539, B546, B555, B556, B561, B566, B571, B576, B579, B580;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      520: goto B520;
      525: goto B525;
      539: goto B539;
      546: goto B546;
      555: goto B555;
      556: goto B556;
      561: goto B561;
      566: goto B566;
      571: goto B571;
      576: goto B576;
      579: goto B579;
      580: goto B580;
    else D.Trap('invalid continuation') end;
  B520:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 525;
    D.Enter(6,D.Frame^);
    Exit;
  B525:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := LongInt(RorDWord(Cardinal(v2),16 and 31));
    v4 := v3 and (255);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(546); goto B546 end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(2);
    v4 := v2 or (v3);
    D.Words[D.Check(Int64(v1)+0)] := v4;
    begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := v2 and (255);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(556); goto B556 end else begin D.Step(555); goto B555 end;
  B555:
    D.ReturnFrame();
    Exit;
  B556:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(571); goto B571 end else begin D.Step(561); goto B561 end;
  B561:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 566;
    D.Enter(9,D.Frame^);
    Exit;
  B566:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(579); goto B579 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 576;
    D.Enter(8,D.Frame^);
    Exit;
  B576:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(579); goto B579 end;
  B579:
    PC := 580;
    D.Enter(7,D.Frame^);
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B581, B626, B630, B631, B645, B651, B661, B666, B671, B677, B683, B687;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      581: goto B581;
      626: goto B626;
      630: goto B630;
      631: goto B631;
      645: goto B645;
      651: goto B651;
      661: goto B661;
      666: goto B666;
      671: goto B671;
      677: goto B677;
      683: goto B683;
      687: goto B687;
    else D.Trap('invalid continuation') end;
  B581:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(Int64(v4)+Int64(v5)*6);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(19)];
    v9 := LongInt(Int64(v8) - (524288));
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Global(14)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := 2815 or (v14);
    D.Words[D.Check(Int64(v12)+0)] := v15;
    v16 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v16)+0)] := 5;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 626;
    D.Enter(11,D.Frame^);
    Exit;
  B626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(631); goto B631 end else begin D.Step(630); goto B630 end;
  B630:
    D.ReturnFrame();
    Exit;
  B631:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 >= 4);
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(687); goto B687 end else begin D.Step(645); goto B645 end;
  B645:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (128);
    if v2=0 then begin D.Step(671); goto B671 end else begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 77;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 and (64);
    if v3=0 then begin D.Step(666); goto B666 end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    begin D.Step(687); goto B687 end;
  B666:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(687); goto B687 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := v1 and (32);
    if v2=0 then begin D.Step(683); goto B683 end else begin D.Step(677); goto B677 end;
  B677:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 40;
    begin D.Step(687); goto B687 end;
  B683:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 80;
    begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    v5 := v4 and (255);
    v6 := LongInt(Int64(v5) + (7));
    D.Words[D.Check(Int64(v1)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Global(16)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := v9 and (255);
    v11 := D.Words[D.Global(16)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := LongInt(RorDWord(Cardinal(v12),8 and 31));
    v14 := v13 and (255);
    v15 := LongInt(Int64(v10) - (v14));
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(Int64(v7)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := LongInt(RolDWord(Cardinal(1),v19 and 31));
    D.Words[D.Check(Int64(v17)+4)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v21)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B727, B772, B776, B777, B790, B815, B819, B827, B832, B837, B849, B856, B861, B874, B879, B881, B888, B893, B895, B897, B910, B913, B918, B934, B948, B987;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      727: goto B727;
      772: goto B772;
      776: goto B776;
      777: goto B777;
      790: goto B790;
      815: goto B815;
      819: goto B819;
      827: goto B827;
      832: goto B832;
      837: goto B837;
      849: goto B849;
      856: goto B856;
      861: goto B861;
      874: goto B874;
      879: goto B879;
      881: goto B881;
      888: goto B888;
      893: goto B893;
      895: goto B895;
      897: goto B897;
      910: goto B910;
      913: goto B913;
      918: goto B918;
      934: goto B934;
      948: goto B948;
      987: goto B987;
    else D.Trap('invalid continuation') end;
  B727:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(Int64(v4)+Int64(v5)*6);
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Global(18)];
    v8 := D.Words[D.Global(19)];
    v9 := LongInt(Int64(v8) - (524288));
    v10 := LongInt(Cardinal(v9) shl (2 and 31));
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v11)+0)] := 0;
    v12 := D.Words[D.Global(14)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := 2815 or (v14);
    D.Words[D.Check(Int64(v12)+0)] := v15;
    v16 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v16)+0)] := 5;
    v17 := D.Words[D.Check(D.Frame^+5)];
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 772;
    D.Enter(11,D.Frame^);
    Exit;
  B772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(777); goto B777 end else begin D.Step(776); goto B776 end;
  B776:
    D.ReturnFrame();
    Exit;
  B777:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(RorDWord(Cardinal(v2),8 and 31));
    v4 := v3 and (255);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 >= 4);
    if v6=0 then begin D.Step(837); goto B837 end else begin D.Step(790); goto B790 end;
  B790:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := 16;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+3)] := 9;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(RolDWord(Cardinal(1),v5 and 31));
    D.Words[D.Check(Int64(v3)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 = 697);
    if v9=0 then begin D.Step(819); goto B819 end else begin D.Step(815); goto B815 end;
  B815:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(897); goto B897 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 612);
    if v3=0 then begin D.Step(832); goto B832 end else begin D.Step(827); goto B827 end;
  B827:
    D.Words[D.Check(D.Frame^+8)] := 32;
    begin D.Step(897); goto B897 end;
  B832:
    D.Words[D.Check(D.Frame^+8)] := 255;
    begin D.Step(897); goto B897 end;
  B837:
    D.Words[D.Check(D.Frame^+7)] := 255;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 40);
    if v3=0 then begin D.Step(856); goto B856 end else begin D.Step(849); goto B849 end;
  B849:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 or (32);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(861); goto B861 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 and not (32);
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) * (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 77);
    if v8=0 then begin D.ResultWord(0); begin D.Step(879); goto B879 end end else begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 4096);
    D.ResultWord(v2);
    begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(893); goto B893 end end else begin D.Step(881); goto B881 end;
  B881:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 77);
    if v3=0 then begin D.Step(897); goto B897 end else begin D.Step(888); goto B888 end;
  B888:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 3000);
    D.ResultWord(v2);
    begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Argument();
    if v1=0 then begin D.Step(897); goto B897 end else begin D.Step(895); goto B895 end;
  B895:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(Int64(v7) * (v9));
    v11 := Ord(v2 >= v10);
    if v11=0 then begin D.Step(913); goto B913 end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 4);
    if v2=0 then begin D.Step(934); goto B934 end else begin D.Step(918); goto B918 end;
  B918:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := v4 or (0);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(RolDWord(Cardinal(v6),16 and 31));
    v8 := v5 or (v7);
    D.Words[D.Check(Int64(v1)+0)] := v8;
    begin D.Step(948); goto B948 end;
  B934:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v3 or (256);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(RolDWord(Cardinal(v5),16 and 31));
    v7 := v4 or (v6);
    D.Words[D.Check(Int64(v1)+0)] := v7;
    begin D.Step(948); goto B948 end;
  B948:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    v5 := v2 or (v4);
    v6 := v5 or (0);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v8) - (7));
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    v11 := v6 or (v10);
    D.Words[D.Check(Int64(v1)+0)] := v11;
    v12 := D.Words[D.Global(14)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),16 and 31));
    v15 := 3071 or (v14);
    v16 := v15 or (-16777216);
    D.Words[D.Check(Int64(v12)+0)] := v16;
    v17 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v17)+0)] := 5;
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 987;
    D.Enter(11,D.Frame^);
    Exit;
  B987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B988, B1005, B1006, B1033, B1042, B1046, B1049, B1059, B1064, B1121, B1129, B1132, B1135, B1136, B1145, B1150, B1158, B1159, B1173, B1184;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      988: goto B988;
      1005: goto B1005;
      1006: goto B1006;
      1033: goto B1033;
      1042: goto B1042;
      1046: goto B1046;
      1049: goto B1049;
      1059: goto B1059;
      1064: goto B1064;
      1121: goto B1121;
      1129: goto B1129;
      1132: goto B1132;
      1135: goto B1135;
      1136: goto B1136;
      1145: goto B1145;
      1150: goto B1150;
      1158: goto B1158;
      1159: goto B1159;
      1173: goto B1173;
      1184: goto B1184;
    else D.Trap('invalid continuation') end;
  B988:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(Int64(v2)+Int64(v4)*6);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(1006); goto B1006 end else begin D.Step(1005); goto B1005 end;
  B1005:
    D.ReturnFrame();
    Exit;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := SarLongInt(v7,4 and 31);
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    if v10=0 then D.Trap('division by zero');
    v11 := KronosDivide(v8,v10,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := v12 and (15);
    D.Words[D.Check(D.Frame^+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v14,v16,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v17;
    begin D.Step(1033); goto B1033 end;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 524288);
    if v2=0 then begin D.Step(1046); goto B1046 end else begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1049); goto B1049 end;
  B1046:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 > 16);
    if v5=0 then begin D.Step(1064); goto B1064 end else begin D.Step(1059); goto B1059 end;
  B1059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(16) - (v1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(1064); goto B1064 end;
  B1064:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Cardinal(v1) shl (7 and 31));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (524288));
    v6 := LongInt(Cardinal(v5) shl (2 and 31));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(15)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := SarLongInt(v8,8 and 31);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Cardinal(v10) shl (4 and 31));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(RolDWord(Cardinal(v13),8 and 31));
    v15 := v12 or (v14);
    v16 := D.Words[D.Check(D.Frame^+11)];
    v17 := LongInt(RolDWord(Cardinal(v16),18 and 31));
    v18 := v15 or (v17);
    D.Words[D.Check(Int64(v7)+0)] := v18;
    v19 := D.Words[D.Global(14)];
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    v22 := LongInt(RolDWord(Cardinal(v21),16 and 31));
    v23 := 1535 or (v22);
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := v24 and (255);
    v26 := LongInt(RorDWord(Cardinal(v25),8 and 31));
    v27 := v23 or (v26);
    D.Words[D.Check(Int64(v19)+0)] := v27;
    v28 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v28)+0)] := 5;
    PC := 1121;
    D.Enter(6,D.Frame^);
    Exit;
  B1121:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    if v3=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1132;
    D.Enter(8,D.Frame^);
    Exit;
  B1132:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    PC := 1135;
    D.Enter(7,D.Frame^);
    Exit;
  B1135:
    D.ReturnFrame();
    Exit;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 524288);
    if v2=0 then begin D.Step(1150); goto B1150 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1159); goto B1159 end else begin D.Step(1158); goto B1158 end;
  B1158:
    D.ReturnFrame();
    Exit;
  B1159:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 = 16);
    if v6=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1173); goto B1173 end;
  B1173:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1184); goto B1184 end;
  B1184:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1033); goto B1033 end;
  end;
  procedure Routine15;
  label B1191, B1208, B1209, B1238, B1247, B1251, B1254, B1264, B1269, B1327, B1335, B1338, B1341, B1342, B1351, B1356, B1364, B1365, B1379, B1390;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1191: goto B1191;
      1208: goto B1208;
      1209: goto B1209;
      1238: goto B1238;
      1247: goto B1247;
      1251: goto B1251;
      1254: goto B1254;
      1264: goto B1264;
      1269: goto B1269;
      1327: goto B1327;
      1335: goto B1335;
      1338: goto B1338;
      1341: goto B1341;
      1342: goto B1342;
      1351: goto B1351;
      1356: goto B1356;
      1364: goto B1364;
      1365: goto B1365;
      1379: goto B1379;
      1390: goto B1390;
    else D.Trap('invalid continuation') end;
  B1191:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Check(Int64(v2)+Int64(v4)*6);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := Ord(v7 <= 0);
    if v8=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1208); goto B1208 end;
  B1208:
    D.ReturnFrame();
    Exit;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v4) + (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    if v9=0 then D.Trap('division by zero');
    v10 := KronosDivide(v7,v9,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+13)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    if v12=0 then D.Trap('division by zero');
    v13 := KronosDivide(v10,v12,kdMod);
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+13)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    if v16=0 then D.Trap('division by zero');
    v17 := KronosDivide(v14,v16,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+13)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    if v20=0 then D.Trap('division by zero');
    v21 := KronosDivide(v18,v20,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v21;
    begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 524288);
    if v2=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1247); goto B1247 end;
  B1247:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1254); goto B1254 end;
  B1251:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1254); goto B1254 end;
  B1254:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(1269); goto B1269 end else begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+12)] := v4;
    begin D.Step(1269); goto B1269 end;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (2));
    v5 := LongInt(RolDWord(Cardinal(v1),v4 and 31));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Global(18)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) - (524288));
    v9 := LongInt(Cardinal(v8) shl (2 and 31));
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Global(15)];
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := LongInt(Cardinal(v11) shl (4 and 31));
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (1));
    v15 := LongInt(RolDWord(Cardinal(v14),8 and 31));
    v16 := v12 or (v15);
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := LongInt(RolDWord(Cardinal(v17),18 and 31));
    v19 := v16 or (v18);
    D.Words[D.Check(Int64(v10)+0)] := v19;
    v20 := D.Words[D.Global(14)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+0)];
    v23 := LongInt(RolDWord(Cardinal(v22),16 and 31));
    v24 := 1535 or (v23);
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := v25 and (255);
    v27 := LongInt(RorDWord(Cardinal(v26),8 and 31));
    v28 := v24 or (v27);
    D.Words[D.Check(Int64(v20)+0)] := v28;
    v29 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v29)+0)] := 5;
    PC := 1327;
    D.Enter(6,D.Frame^);
    Exit;
  B1327:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (65280);
    if v3=0 then begin D.Step(1342); goto B1342 end else begin D.Step(1335); goto B1335 end;
  B1335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1338;
    D.Enter(9,D.Frame^);
    Exit;
  B1338:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    PC := 1341;
    D.Enter(7,D.Frame^);
    Exit;
  B1341:
    D.ReturnFrame();
    Exit;
  B1342:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 524288);
    if v2=0 then begin D.Step(1356); goto B1356 end else begin D.Step(1351); goto B1351 end;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1364); goto B1364 end;
  B1364:
    D.ReturnFrame();
    Exit;
  B1365:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+13)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1379); goto B1379 end;
  B1379:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1390); goto B1390 end;
  B1390:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1238); goto B1238 end;
  end;
  procedure Routine17;
  label B1397, B1415, B1425, B1431, B1442, B1448, B1454, B1467, B1470, B1479;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1397: goto B1397;
      1415: goto B1415;
      1425: goto B1425;
      1431: goto B1431;
      1442: goto B1442;
      1448: goto B1448;
      1454: goto B1454;
      1467: goto B1467;
      1470: goto B1470;
      1479: goto B1479;
    else D.Trap('invalid continuation') end;
  B1397:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := Ord(48 <= v4);
    if v5=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1425); goto B1425 end;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(1442); goto B1442 end else begin D.Step(1431); goto B1431 end;
  B1431:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1470); goto B1470 end;
  B1442:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(65 <= v1);
    if v2=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1448); goto B1448 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <= 70);
    if v2=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1454); goto B1454 end;
  B1454:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) - (65));
    v5 := LongInt(Int64(v4) + (10));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(1470); goto B1470 end;
  B1467:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+9)] := 1;
    begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1479); goto B1479 end;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1481, B1539, B1543, B1586, B1590, B1591, B1602, B1610, B1618, B1655, B1664, B1673, B1692, B1704, B1716, B1728, B1740, B1745, B1756, B1757, B1758, B1767;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1481: goto B1481;
      1539: goto B1539;
      1543: goto B1543;
      1586: goto B1586;
      1590: goto B1590;
      1591: goto B1591;
      1602: goto B1602;
      1610: goto B1610;
      1618: goto B1618;
      1655: goto B1655;
      1664: goto B1664;
      1673: goto B1673;
      1692: goto B1692;
      1704: goto B1704;
      1716: goto B1716;
      1728: goto B1728;
      1740: goto B1740;
      1745: goto B1745;
      1756: goto B1756;
      1757: goto B1757;
      1758: goto B1758;
      1767: goto B1767;
    else D.Trap('invalid continuation') end;
  B1481:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Check(Int64(v5)+Int64(v6)*6);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Global(18)];
    v9 := D.Words[D.Global(19)];
    v10 := LongInt(Int64(v9) - (524288));
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    D.Words[D.Check(Int64(v8)+0)] := v11;
    v12 := D.Words[D.Global(15)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := Ord(v13 < 4);
    v15 := LongInt(RolDWord(Cardinal(v14),8 and 31));
    v16 := v15 or (4194304);
    D.Words[D.Check(Int64(v12)+0)] := v16;
    v17 := D.Words[D.Global(14)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(RolDWord(Cardinal(v18),16 and 31));
    v20 := 1535 or (v19);
    D.Words[D.Check(Int64(v17)+0)] := v20;
    v21 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v21)+0)] := 5;
    v22 := D.Words[D.Check(D.Frame^+5)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v22);
    D.ResultWord(v23);
    PC := 1539;
    D.Enter(11,D.Frame^);
    Exit;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1586); goto B1586 end else begin D.Step(1543); goto B1543 end;
  B1543:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    v3 := LongInt(Int64(v2) - (524288));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v6 < 4);
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    v9 := v8 or (4194304);
    D.Words[D.Check(Int64(v5)+0)] := v9;
    v10 := D.Words[D.Global(14)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(RolDWord(Cardinal(v11),16 and 31));
    v13 := 1535 or (v12);
    D.Words[D.Check(Int64(v10)+0)] := v13;
    v14 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v14)+0)] := 5;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1586;
    D.Enter(11,D.Frame^);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1590); goto B1590 end;
  B1590:
    D.ReturnFrame();
    Exit;
  B1591:
    v1 := D.Words[D.Global(19)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Bytes[D.ByteIndex(v1,8)];
    v3 := Ord(v2 = 120);
    if v3=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,9)];
    v3 := Ord(v2 = 50);
    if v3=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1610); goto B1610 end;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,10)];
    v3 := Ord(v2 = 100);
    if v3=0 then begin D.Step(1655); goto B1655 end else begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Bytes[D.ByteIndex(v2,11)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Bytes[D.ByteIndex(v5,12)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Bytes[D.ByteIndex(v7,13)];
    v9 := LongInt(Cardinal(v8) shl (8 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(Int64(v4)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Bytes[D.ByteIndex(v12,14)];
    v14 := v13 and (15);
    D.Words[D.Check(Int64(v11)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Bytes[D.ByteIndex(v16,14)];
    v18 := SarLongInt(v17,4 and 31);
    D.Words[D.Check(Int64(v15)+3)] := v18;
    v19 := D.Words[D.Check(D.Frame^+10)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Bytes[D.ByteIndex(v20,15)];
    D.Words[D.Check(Int64(v19)+5)] := v21;
    begin D.Step(1758); goto B1758 end;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,53)];
    v3 := Ord(v2 = 120);
    if v3=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Bytes[D.ByteIndex(v1,54)];
    v3 := Ord(v2 = 100);
    if v3=0 then begin D.Step(1757); goto B1757 end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v2)+Int64(v3)*6);
    D.ForwardWords(v1,v4,6);
    D.Words[D.Check(D.Frame^+9)] := 0;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v5);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(63);
    D.ResultWord(55);
    D.ResultWord(3);
    PC := 1692;
    D.Enter(17,D.Frame^);
    Exit;
  B1692:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(58);
    D.ResultWord(2);
    PC := 1704;
    D.Enter(17,D.Frame^);
    Exit;
  B1704:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(60);
    D.ResultWord(1);
    PC := 1716;
    D.Enter(17,D.Frame^);
    Exit;
  B1716:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(61);
    D.ResultWord(1);
    PC := 1728;
    D.Enter(17,D.Frame^);
    Exit;
  B1728:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+3)] := v2;
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(62);
    D.ResultWord(2);
    PC := 1740;
    D.Enter(17,D.Frame^);
    Exit;
  B1740:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+5)] := v2;
    v4 := D.Words[D.Check(D.Frame^+9)];
    if v4=0 then begin D.Step(1758); goto B1758 end else begin D.Step(1745); goto B1745 end;
  B1745:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v3,v4,6);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(D.Frame^+6);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1756;
    D.Enter(13,D.Frame^);
    Exit;
  B1756:
    D.ReturnFrame();
    Exit;
  B1757:
    D.ReturnFrame();
    Exit;
  B1758:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(RolDWord(Cardinal(1),v3 and 31));
    D.Words[D.Check(Int64(v1)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1767;
    D.Enter(13,D.Frame^);
    Exit;
  B1767:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1768, B1808;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1768: goto B1768;
      1808: goto B1808;
    else D.Trap('invalid continuation') end;
  B1768:
    D.Reserve(1);
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(19)];
    v3 := LongInt(Int64(v2) - (524288));
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Global(12)];
    v7 := Ord(v6 < 4);
    v8 := LongInt(RolDWord(Cardinal(v7),8 and 31));
    D.Words[D.Check(Int64(v5)+0)] := v8;
    v9 := D.Words[D.Global(14)];
    v10 := D.Words[D.Global(12)];
    v11 := LongInt(RolDWord(Cardinal(v10),16 and 31));
    v12 := 3583 or (v11);
    D.Words[D.Check(Int64(v9)+0)] := v12;
    v13 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v13)+0)] := 5;
    v14 := D.Words[D.Global(12)];
    v15 := D.Check(D.Frame^+4);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 1808;
    D.Enter(11,D.Frame^);
    Exit;
  B1808:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1809, B1850, B1852, B1854, B1856, B1865, B1866, B1871, B1873, B1877;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1809: goto B1809;
      1850: goto B1850;
      1852: goto B1852;
      1854: goto B1854;
      1856: goto B1856;
      1865: goto B1865;
      1866: goto B1866;
      1871: goto B1871;
      1873: goto B1873;
      1877: goto B1877;
    else D.Trap('invalid continuation') end;
  B1809:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*6);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(12) - (v10));
    v12 := LongInt(RolDWord(Cardinal(v8),v11 and 31));
    D.Words[D.Check(Int64(v7)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+9)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(12) - (v16));
    v18 := LongInt(RolDWord(Cardinal(v14),v17 and 31));
    D.Words[D.Check(Int64(v13)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v19)+1)] := 0;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v20)+4)] := v21;
    v22 := D.Words[D.Global(12)];
    v23 := Ord(v22 < 4);
    if v23=0 then begin D.Step(1854); goto B1854 end else begin D.Step(1850); goto B1850 end;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1852;
    D.Enter(15,D.Frame^);
    Exit;
  B1852:
    begin D.Step(1856); goto B1856 end;
  B1854:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1856;
    D.Enter(14,D.Frame^);
    Exit;
  B1856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1866); goto B1866 end else begin D.Step(1865); goto B1865 end;
  B1865:
    D.ReturnFrame();
    Exit;
  B1866:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 >= 4);
    if v2=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1871); goto B1871 end;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1873;
    D.Enter(14,D.Frame^);
    Exit;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1877); goto B1877 end;
  B1877:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1878, B1934, B1940, B1941, B1953, B1969, B1974, B1981, B1985, B1993, B2025, B2032, B2036, B2037, B2044, B2048;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1878: goto B1878;
      1934: goto B1934;
      1940: goto B1940;
      1941: goto B1941;
      1953: goto B1953;
      1969: goto B1969;
      1974: goto B1974;
      1981: goto B1981;
      1985: goto B1985;
      1993: goto B1993;
      2025: goto B2025;
      2032: goto B2032;
      2036: goto B2036;
      2037: goto B2037;
      2044: goto B2044;
      2048: goto B2048;
    else D.Trap('invalid continuation') end;
  B1878:
    D.Reserve(3);
    D.Words[D.Global(19)] := 741376;
    D.Words[D.Global(17)] := 737280;
    D.Words[D.Check(D.Frame^+5)] := 778245;
    v1 := D.Words[D.Check(Int64(778245)+0)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Global(14)] := v6;
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(15)] := v7;
    v8 := D.Words[D.Global(14)];
    v9 := LongInt(Int64(v8) + (2));
    D.Words[D.Global(16)] := v9;
    D.Words[D.Global(18)] := v9;
    v10 := D.Words[D.Global(14)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := LongInt(RorDWord(Cardinal(v11),16 and 31));
    v13 := v12 and (255);
    D.Words[D.Global(12)] := v13;
    begin D.Step(1934); goto B1934 end;
  B1934:
    v1 := D.Words[D.Global(17)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1934); goto B1934 end else begin D.Step(1940); goto B1940 end;
  B1940:
    PC := 1941;
    D.Enter(7,D.Frame^);
    Exit;
  B1941:
    v1 := D.Words[D.Global(13)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := 10;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1953;
    D.Enter(12,D.Frame^);
    Exit;
  B1953:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+3)] := 10;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(RolDWord(Cardinal(1),v4 and 31));
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 77);
    if v8=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1969); goto B1969 end;
  B1969:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 8;
    begin D.Step(1981); goto B1981 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 80;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+2)] := 5;
    begin D.Step(1981); goto B1981 end;
  B1981:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 1985;
    D.Enter(13,D.Frame^);
    Exit;
  B1985:
    v1 := D.Words[D.Global(13)];
    v2 := D.Check(Int64(v1)+24);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(4);
    D.ResultWord(v3);
    PC := 1993;
    D.Enter(12,D.Frame^);
    Exit;
  B1993:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 16;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+1)] := 4;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := 306;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) * (v7));
    D.Words[D.Check(Int64(v4)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+3)] := 9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    v13 := LongInt(RolDWord(Cardinal(1),v12 and 31));
    D.Words[D.Check(Int64(v10)+4)] := v13;
    v14 := D.Check(D.Frame^+4);
    D.ResultWord(4);
    D.ResultWord(v14);
    PC := 2025;
    D.Enter(13,D.Frame^);
    Exit;
  B2025:
    D.Words[D.Global(12)] := 0;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 2032;
    D.Enter(16,D.Frame^);
    Exit;
  B2032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2036); goto B2036 end;
  B2036:
    D.ReturnFrame();
    Exit;
  B2037:
    D.Words[D.Global(12)] := 4;
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 2044;
    D.Enter(16,D.Frame^);
    Exit;
  B2044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2025); goto B2025 end else begin D.Step(2048); goto B2048 end;
  B2048:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2049, B2062, B2072, B2082, B2092;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2049: goto B2049;
      2062: goto B2062;
      2072: goto B2072;
      2082: goto B2082;
      2092: goto B2092;
    else D.Trap('invalid continuation') end;
  B2049:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(Int64(0)+0)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 131072;
    begin D.Step(2062); goto B2062 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 524288);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2072); goto B2072 end;
  B2072:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2082); goto B2082 end;
  B2082:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],131072);
    begin D.Step(2062); goto B2062 end;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2100, B2106, B2107;
  var v1: LongInt;
  begin
    case PC of
      2100: goto B2100;
      2106: goto B2106;
      2107: goto B2107;
    else D.Trap('invalid continuation') end;
  B2100:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 2106;
    D.Enter(2,D.Frame^);
    Exit;
  B2106:
    D.Finished^ := True;
    Exit;
  B2107:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2108, B2118, B2125, B2129, B2162, B2164, B2171, B2176, B2178, B2184, B2190, B2192, B2200, B2204, B2221, B2226, B2236, B2241, B2249, B2254, B2265, B2274, B2280, B2281, B2286, B2288, B2295, B2299, B2324;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2108: goto B2108;
      2118: goto B2118;
      2125: goto B2125;
      2129: goto B2129;
      2162: goto B2162;
      2164: goto B2164;
      2171: goto B2171;
      2176: goto B2176;
      2178: goto B2178;
      2184: goto B2184;
      2190: goto B2190;
      2192: goto B2192;
      2200: goto B2200;
      2204: goto B2204;
      2221: goto B2221;
      2226: goto B2226;
      2236: goto B2236;
      2241: goto B2241;
      2249: goto B2249;
      2254: goto B2254;
      2265: goto B2265;
      2274: goto B2274;
      2280: goto B2280;
      2281: goto B2281;
      2286: goto B2286;
      2288: goto B2288;
      2295: goto B2295;
      2299: goto B2299;
      2324: goto B2324;
    else D.Trap('invalid continuation') end;
  B2108:
    D.Reserve(12);
    D.Words[D.Check(D.Frame^+10)] := 14336;
    D.Words[D.Check(D.Frame^+11)] := 15360;
    begin D.Step(2118); goto B2118 end;
  B2118:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 2125;
    D.Enter(19,D.Frame^);
    Exit;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2129); goto B2129 end;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+15)] := v4;
    v5 := LongInt(Int64(v4) + (4095));
    v6 := SarLongInt(v5,12 and 31);
    D.Words[D.Check(D.Frame^+15)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) + (9));
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := LongInt(Int64(v9) + (8));
    D.Words[D.Check(D.Frame^+13)] := v10;
    v11 := D.Words[D.Check(D.Frame^+14)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := Ord(v12 <= 0);
    if v13=0 then begin D.Step(2164); goto B2164 end else begin D.Step(2162); goto B2162 end;
  B2162:
    PC := 2164;
    D.Enter(23,D.Frame^);
    Exit;
  B2164:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2184); goto B2184 end else begin D.Step(2171); goto B2171 end;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(2178); goto B2178 end else begin D.Step(2176); goto B2176 end;
  B2176:
    PC := 2178;
    D.Enter(23,D.Frame^);
    Exit;
  B2178:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(2204); goto B2204 end;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2190); goto B2190 end;
  B2190:
    PC := 2192;
    D.Enter(23,D.Frame^);
    Exit;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 2200;
    D.Enter(19,D.Frame^);
    Exit;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2204); goto B2204 end;
  B2204:
    D.Words[D.Check(D.Frame^+5)] := 16384;
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) - (256));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Global(21)] := 0;
    begin D.Step(2221); goto B2221 end;
  B2221:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2324); goto B2324 end else begin D.Step(2226); goto B2226 end;
  B2226:
    D.Words[D.Check(D.Frame^+12)] := 1;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(2236); goto B2236 end;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2241); goto B2241 end;
  B2241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2249); goto B2249 end;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 < 15);
    if v2=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2254); goto B2254 end;
  B2254:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(2236); goto B2236 end;
  B2265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Cardinal(v2) shl (10 and 31));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 >= v5);
    if v6=0 then begin D.Step(2281); goto B2281 end else begin D.Step(2274); goto B2274 end;
  B2274:
    v1 := D.Pool()+10;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 2280;
    D.Enter(2,D.Frame^);
    Exit;
  B2280:
    D.Finished^ := True;
    Exit;
  B2281:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2288); goto B2288 end else begin D.Step(2286); goto B2286 end;
  B2286:
    PC := 2288;
    D.Enter(23,D.Frame^);
    Exit;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2295;
    D.Enter(19,D.Frame^);
    Exit;
  B2295:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2221); goto B2221 end else begin D.Step(2299); goto B2299 end;
  B2299:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := LongInt(Cardinal(v2) shl (10 and 31));
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Check(D.Frame^+11);
    v5 := D.Words[D.Check(D.Frame^+12)];
    Inc(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := D.Global(21);
    v9 := D.Words[D.Check(D.Frame^+12)];
    v10 := LongInt(Cardinal(v9) shl (10 and 31));
    Inc(D.Words[D.Check(v8)],v10);
    v11 := D.Check(D.Frame^+15);
    v12 := D.Words[D.Check(D.Frame^+12)];
    Dec(D.Words[D.Check(v11)],v12);
    begin D.Step(2221); goto B2221 end;
  B2324:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2325, B2435;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39: LongInt;
  begin
    case PC of
      2325: goto B2325;
      2435: goto B2435;
    else D.Trap('invalid continuation') end;
  B2325:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+5)] := 16520;
    v1 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(16520)+0)] := v1;
    v2 := D.Words[D.Global(20)];
    v3 := LongInt(Int64(v2) - (256));
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (8));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (10));
    D.Words[D.Check(Int64(v6)+1)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+3)] := 0;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+2)] := 0;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v11)+5)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Check(Int64(v14)+20);
    D.Words[D.Check(Int64(v13)+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+6)] := 0;
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := LongInt(Int64(v19) + (9));
    D.Words[D.Check(Int64(v18)+0)] := v20;
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := D.Words[D.Check(Int64(v21)+4)];
    D.Words[D.Check(D.Frame^+5)] := v22;
    v23 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v23)],1);
    v24 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v24)+0)] := 5;
    v25 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v25)],1);
    v26 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v26)+0)] := 0;
    v27 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v27)],1);
    v28 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v28)+0)] := 1;
    v29 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v30)+0)] := 0;
    v31 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v31)],1);
    v32 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v32)+0)] := 16384;
    v33 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v33)],1);
    v34 := D.Words[D.Check(D.Frame^+5)];
    v35 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v34)+0)] := v35;
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    v38 := D.Words[D.Check(Int64(v37)+0)];
    D.Words[D.Check(D.Frame^+5)] := v38;
    D.Words[D.Check(Int64(v38)+0)] := 8488384;
    v39 := D.Check(D.Frame^+4);
    D.ResultWord(v39);
    D.ResultWord(v39);
    PC := 2435;
    D.TransferProcess();
    Exit;
  B2435:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2436, B2443, B2448, B2450, B2455, B2460, B2465, B2468, B2473, B2475, B2480, B2485, B2490, B2492, B2501, B2506, B2508, B2510;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2436: goto B2436;
      2443: goto B2443;
      2448: goto B2448;
      2450: goto B2450;
      2455: goto B2455;
      2460: goto B2460;
      2465: goto B2465;
      2468: goto B2468;
      2473: goto B2473;
      2475: goto B2475;
      2480: goto B2480;
      2485: goto B2485;
      2490: goto B2490;
      2492: goto B2492;
      2501: goto B2501;
      2506: goto B2506;
      2508: goto B2508;
      2510: goto B2510;
    else D.Trap('invalid continuation') end;
  B2436:
    D.Words[D.Global(4)] := 770048;
    PC := 2443;
    D.Enter(5,D.Frame^);
    Exit;
  B2443:
    v1 := D.Pool()+15;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 2448;
    D.Enter(2,D.Frame^);
    Exit;
  B2448:
    PC := 2450;
    D.Enter(20,D.Frame^);
    Exit;
  B2450:
    v1 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2455;
    D.Enter(2,D.Frame^);
    Exit;
  B2455:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 < 4);
    if v2=0 then begin D.Step(2475); goto B2475 end else begin D.Step(2460); goto B2460 end;
  B2460:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2465;
    D.Enter(2,D.Frame^);
    Exit;
  B2465:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2468;
    D.Enter(3,D.Frame^);
    Exit;
  B2468:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2473;
    D.Enter(2,D.Frame^);
    Exit;
  B2473:
    begin D.Step(2490); goto B2490 end;
  B2475:
    v1 := D.Pool()+22;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2480;
    D.Enter(2,D.Frame^);
    Exit;
  B2480:
    v1 := D.Words[D.Global(12)];
    v2 := LongInt(Int64(v1) - (4));
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2485;
    D.Enter(3,D.Frame^);
    Exit;
  B2485:
    v1 := D.Pool()+24;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2490;
    D.Enter(2,D.Frame^);
    Exit;
  B2490:
    PC := 2492;
    D.Enter(21,D.Frame^);
    Exit;
  B2492:
    v1 := D.Argument();
    D.Words[D.Global(20)] := v1;
    v2 := D.Check(Int64(v1)+255);
    v3 := SarLongInt(v2,8 and 31);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2501;
    D.Enter(3,D.Frame^);
    Exit;
  B2501:
    v1 := D.Pool()+25;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2506;
    D.Enter(2,D.Frame^);
    Exit;
  B2506:
    PC := 2508;
    D.Enter(22,D.Frame^);
    Exit;
  B2508:
    PC := 2510;
    D.Enter(24,D.Frame^);
    Exit;
  B2510:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    100..190: Routine1;
    205..224: Routine2;
    225..270: Routine4;
    284..329: Routine3;
    330..330: Routine5;
    417..429: Routine6;
    430..478: Routine7;
    479..479: Routine8;
    496..496: Routine9;
    504..519: Routine10;
    520..580: Routine11;
    581..687: Routine12;
    727..987: Routine13;
    988..1184: Routine14;
    1191..1390: Routine15;
    1397..1479: Routine17;
    1481..1767: Routine16;
    1768..1808: Routine18;
    1809..1877: Routine19;
    1878..2048: Routine20;
    2049..2092: Routine21;
    2100..2107: Routine23;
    2108..2324: Routine22;
    2325..2435: Routine24;
    2436..2510: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
