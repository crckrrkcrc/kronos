unit ExAot282_setkb;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from util/setkb.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init282(var Image: TCodeModule);
procedure Run282(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init282(var Image: TCodeModule);
  const DataBytes: array[0..435] of Byte = (
    115,101,116,107,98,0,0,0,37,37,115,92,110,0,0,0,103,101,116,95,99,111,100,101,114,40,41,58,37,37,115,92,
    110,0,0,0,115,101,116,95,99,111,100,101,114,40,41,58,37,37,115,92,110,0,0,0,32,32,32,32,115,101,116,32,
    107,101,121,98,111,97,114,100,32,116,114,97,110,115,108,97,116,105,111,110,32,117,116,105,108,105,116,121,32,112,114,111,
    103,114,97,109,32,40,99,41,32,75,82,79,78,79,83,92,110,32,32,32,32,32,32,115,101,116,107,98,32,45,102,32,
    102,105,108,101,92,110,32,32,32,32,32,32,32,32,108,111,97,100,32,116,114,97,110,115,108,97,116,105,111,110,32,116,
    97,98,108,101,32,102,114,111,109,32,102,105,108,101,92,110,32,32,32,32,32,32,115,101,116,107,98,32,45,105,32,102,
    105,108,101,92,110,32,32,32,32,32,32,32,32,114,101,102,117,115,101,32,97,108,108,32,116,114,97,110,115,108,97,116,
    105,111,110,115,92,110,0,0,32,32,32,32,32,32,115,101,116,107,98,32,112,97,114,101,32,123,32,112,97,114,101,32,
    125,92,110,92,110,32,32,32,32,112,97,114,101,32,61,32,111,110,101,32,111,110,101,92,110,32,32,32,32,111,110,101,
    32,61,32,34,99,104,97,114,34,32,124,32,100,105,103,56,32,123,32,100,105,103,56,32,125,92,110,32,32,32,32,100,
    105,103,56,32,61,32,34,48,34,46,46,34,55,34,92,110,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,72,97,100,121,46,32,48,53,45,77,97,114,45,57,48,92,110,0,0,0,0,
    114,0,0,0,93,2,0,0,40,0,0,0,64,0,0,0,76,0,0,0,115,0,0,0,152,0,0,0,176,0,0,0,
    135,1,0,0,162,1,0,0,18,2,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'setkb'; Path := Name+'.pas';
    Pool := 97; Procs := 10; Code := Procs;
    Multi := 1; Extra := 64;
    Globals := 12; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 46;
    Imports[1].Target := 32;
    Imports[2].Target := 37;
    Imports[3].Target := 7;
    Imports[4].Target := 45;
    Imports[5].Target := 6;
    Imports[6].Target := 57;
    Imports[7].Target := 36;
  end end;

procedure Run282(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B40, B45, B46, B59, B63;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      40: goto B40;
      45: goto B45;
      46: goto B46;
      59: goto B59;
      63: goto B63;
    else D.Trap('invalid continuation') end;
  B40:
    v1 := D.ExternalWord(D.Target(1),8);
    if v1=0 then begin D.Step(46); goto B46 end else begin D.Step(45); goto B45 end;
  B45:
    D.ReturnFrame();
    Exit;
  B46:
    v1 := D.ExternalWord(D.Target(1),9);
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 59;
    D.Invoke(D.Target(5),7);
    Exit;
  B59:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B63:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B64;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      64: goto B64;
    else D.Trap('invalid continuation') end;
  B64:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B76, B88, B96, B110, B114;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      76: goto B76;
      88: goto B88;
      96: goto B96;
      110: goto B110;
      114: goto B114;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(2);
    v1 := D.Reserve(1);
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 88;
    D.Invoke(D.Target(3),17);
    Exit;
  B88:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(114); goto B114 end else begin D.Step(96); goto B96 end;
  B96:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Pool()+4;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 110;
    D.Invoke(D.Target(5),7);
    Exit;
  B110:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B115, B125, B133, B147, B151;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      115: goto B115;
      125: goto B125;
      133: goto B133;
      147: goto B147;
      151: goto B151;
    else D.Trap('invalid continuation') end;
  B115:
    v1 := D.Reserve(1);
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 125;
    D.Invoke(D.Target(3),17);
    Exit;
  B125:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(151); goto B151 end else begin D.Step(133); goto B133 end;
  B133:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := D.Pool()+9;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 147;
    D.Invoke(D.Target(5),7);
    Exit;
  B147:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B151:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B152, B159, B175;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      152: goto B152;
      159: goto B159;
      175: goto B175;
    else D.Trap('invalid continuation') end;
  B152:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(159); goto B159 end else begin D.Step(175); goto B175 end;
  B175:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B176, B179, B185, B196, B205, B207, B215, B226, B235, B237, B245, B282, B284, B292, B303, B314, B317, B324, B330, B341, B352, B378, B385, B387, B389;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      176: goto B176;
      179: goto B179;
      185: goto B185;
      196: goto B196;
      205: goto B205;
      207: goto B207;
      215: goto B215;
      226: goto B226;
      235: goto B235;
      237: goto B237;
      245: goto B245;
      282: goto B282;
      284: goto B284;
      292: goto B292;
      303: goto B303;
      314: goto B314;
      317: goto B317;
      324: goto B324;
      330: goto B330;
      341: goto B341;
      352: goto B352;
      378: goto B378;
      385: goto B385;
      387: goto B387;
      389: goto B389;
    else D.Trap('invalid continuation') end;
  B176:
    D.SaveValues();
    D.Reserve(2);
    begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(215); goto B215 end else begin D.Step(185); goto B185 end;
  B185:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 32);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(205); goto B205 end end else begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 30);
    D.ResultWord(v6);
    begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Argument();
    if v1=0 then begin D.Step(215); goto B215 end else begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(179); goto B179 end;
  B215:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 39);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(235); goto B235 end end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 = 34);
    D.ResultWord(v6);
    begin D.Step(235); goto B235 end;
  B235:
    v1 := D.Argument();
    if v1=0 then begin D.Step(292); goto B292 end else begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(292); goto B292 end else begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Bytes[D.ByteIndex(v10,v12)];
    D.Words[D.Check(Int64(v9)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    v17 := LongInt(Int64(v16) + (1));
    D.Words[D.Check(Int64(v15)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    if (v20<0) or (v20>v21) then D.Trap('range');
    v22 := D.Bytes[D.ByteIndex(v18,v20)];
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := Ord(v22 <> v23);
    if v24=0 then begin D.Step(284); goto B284 end else begin D.Step(282); goto B282 end;
  B282:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B284:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(389); goto B389 end;
  B292:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 >= 48);
    if v6=0 then begin D.Step(387); goto B387 end else begin D.Step(303); goto B303 end;
  B303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <= 55);
    if v6=0 then begin D.Step(387); goto B387 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(317); goto B317 end;
  B317:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 255);
    if v3=0 then begin D.Step(378); goto B378 end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(378); goto B378 end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 >= 48);
    if v6=0 then begin D.Step(378); goto B378 end else begin D.Step(341); goto B341 end;
  B341:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := Ord(v5 <= 55);
    if v6=0 then begin D.Step(378); goto B378 end else begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v1,v3)];
    v6 := LongInt(Int64(v5) - (48));
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Cardinal(v8) shl (3 and 31));
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v9) + (v10));
    D.Words[D.Check(Int64(v7)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := LongInt(Int64(v13) + (1));
    D.Words[D.Check(Int64(v12)+0)] := v14;
    begin D.Step(317); goto B317 end;
  B378:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 255);
    if v3=0 then begin D.Step(389); goto B389 end else begin D.Step(385); goto B385 end;
  B385:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B387:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B389:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B391, B402, B413, B417;
  var v1, v2: LongInt;
  begin
    case PC of
      391: goto B391;
      402: goto B402;
      413: goto B413;
      417: goto B417;
    else D.Trap('invalid continuation') end;
  B391:
    v1 := D.Pool()+14;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(174);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 402;
    D.Invoke(D.Target(5),5);
    Exit;
  B402:
    v1 := D.Pool()+58;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(148);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 413;
    D.Invoke(D.Target(5),5);
    Exit;
  B413:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B417:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B418, B436, B437, B461, B462, B466, B480, B493, B494, B496, B503, B506, B513, B516, B519, B521, B528, B529;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      418: goto B418;
      436: goto B436;
      437: goto B437;
      461: goto B461;
      462: goto B462;
      466: goto B466;
      480: goto B480;
      493: goto B493;
      494: goto B494;
      496: goto B496;
      503: goto B503;
      506: goto B506;
      513: goto B513;
      516: goto B516;
      519: goto B519;
      521: goto B521;
      528: goto B528;
      529: goto B529;
    else D.Trap('invalid continuation') end;
  B418:
    D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(437); goto B437 end else begin D.Step(436); goto B436 end;
  B436:
    PC := 437;
    D.Enter(7,D.Frame^);
    Exit;
  B437:
    v1 := D.Check(D.Frame^+4);
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Pool()+96;
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    PC := 461;
    D.Invoke(D.Target(1),1);
    Exit;
  B461:
    PC := 462;
    D.Enter(1,D.Frame^);
    Exit;
  B462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 466;
    D.Invoke(D.Target(1),18);
    Exit;
  B466:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 480;
    D.Invoke(D.Target(6),3);
    Exit;
  B480:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (4));
    v5 := SarLongInt(v4,2 and 31);
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 493;
    D.Invoke(D.Target(1),34);
    Exit;
  B493:
    PC := 494;
    D.Enter(1,D.Frame^);
    Exit;
  B494:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 503;
    D.Enter(6,D.Frame^);
    Exit;
  B503:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(521); goto B521 end else begin D.Step(506); goto B506 end;
  B506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+8);
    v4 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 513;
    D.Enter(6,D.Frame^);
    Exit;
  B513:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(521); goto B521 end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 519;
    D.Enter(2,D.Frame^);
    Exit;
  B519:
    begin D.Step(496); goto B496 end;
  B521:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(529); goto B529 end else begin D.Step(528); goto B528 end;
  B528:
    PC := 529;
    D.Enter(7,D.Frame^);
    Exit;
  B529:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B530, B534, B541, B563, B565, B566, B592, B594, B595, B598, B604;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      530: goto B530;
      534: goto B534;
      541: goto B541;
      563: goto B563;
      565: goto B565;
      566: goto B566;
      592: goto B592;
      594: goto B594;
      595: goto B595;
      598: goto B598;
      604: goto B604;
    else D.Trap('invalid continuation') end;
  B530:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(4),3);
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(604); goto B604 end else begin D.Step(541); goto B541 end;
  B541:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(4),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v2));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Check(D.Frame^+5);
    v9 := D.Check(D.Frame^+6);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 563;
    D.Enter(6,D.Frame^);
    Exit;
  B563:
    v1 := D.Argument();
    if v1=0 then begin D.Step(566); goto B566 end else begin D.Step(565); goto B565 end;
  B565:
    PC := 566;
    D.Enter(7,D.Frame^);
    Exit;
  B566:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.ExternalWord(D.Target(4),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(4),3);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v4));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(Int64(v7)+1)];
    v10 := D.Check(D.Frame^+5);
    v11 := D.Check(D.Frame^+7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 592;
    D.Enter(6,D.Frame^);
    Exit;
  B592:
    v1 := D.Argument();
    if v1=0 then begin D.Step(595); goto B595 end else begin D.Step(594); goto B594 end;
  B594:
    PC := 595;
    D.Enter(7,D.Frame^);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 598;
    D.Enter(2,D.Frame^);
    Exit;
  B598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(534); goto B534 end;
  B604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B605, B606, B613, B615, B616, B618, B625, B627, B628, B630, B637, B639, B640, B642, B649, B650, B651, B652;
  var v1, v2: LongInt;
  begin
    case PC of
      605: goto B605;
      606: goto B606;
      613: goto B613;
      615: goto B615;
      616: goto B616;
      618: goto B618;
      625: goto B625;
      627: goto B627;
      628: goto B628;
      630: goto B630;
      637: goto B637;
      639: goto B639;
      640: goto B640;
      642: goto B642;
      649: goto B649;
      650: goto B650;
      651: goto B651;
      652: goto B652;
    else D.Trap('invalid continuation') end;
  B605:
    PC := 606;
    D.Enter(3,D.Frame^);
    Exit;
  B606:
    D.ResultWord(45);
    D.ResultWord(105);
    PC := 613;
    D.Invoke(D.Target(4),3);
    Exit;
  B613:
    v1 := D.Argument();
    if v1=0 then begin D.Step(618); goto B618 end else begin D.Step(615); goto B615 end;
  B615:
    PC := 616;
    D.Enter(5,D.Frame^);
    Exit;
  B616:
    begin D.Step(651); goto B651 end;
  B618:
    D.ResultWord(45);
    D.ResultWord(102);
    PC := 625;
    D.Invoke(D.Target(4),3);
    Exit;
  B625:
    v1 := D.Argument();
    if v1=0 then begin D.Step(630); goto B630 end else begin D.Step(627); goto B627 end;
  B627:
    PC := 628;
    D.Enter(8,D.Frame^);
    Exit;
  B628:
    begin D.Step(651); goto B651 end;
  B630:
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 637;
    D.Invoke(D.Target(4),3);
    Exit;
  B637:
    v1 := D.Argument();
    if v1=0 then begin D.Step(642); goto B642 end else begin D.Step(639); goto B639 end;
  B639:
    PC := 640;
    D.Enter(7,D.Frame^);
    Exit;
  B640:
    begin D.Step(651); goto B651 end;
  B642:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord(v1 < 1);
    if v2=0 then begin D.Step(650); goto B650 end else begin D.Step(649); goto B649 end;
  B649:
    PC := 650;
    D.Enter(7,D.Frame^);
    Exit;
  B650:
    PC := 651;
    D.Enter(9,D.Frame^);
    Exit;
  B651:
    PC := 652;
    D.Enter(4,D.Frame^);
    Exit;
  B652:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..63: Routine1;
    64..64: Routine2;
    76..114: Routine3;
    115..151: Routine4;
    152..175: Routine5;
    176..389: Routine6;
    391..417: Routine7;
    418..529: Routine8;
    530..604: Routine9;
    605..652: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
