unit ExAot546_adaNum;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ada/adaNum.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init546(var Image: TCodeModule);
procedure Run546(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init546(var Image: TCodeModule);
  const DataBytes: array[0..135] of Byte = (
    97,100,97,78,117,109,0,0,45,0,0,0,43,0,0,0,37,36,56,104,0,0,0,0,32,37,100,0,37,36,56,104,
    0,0,0,0,32,58,32,0,32,111,118,114,0,0,0,0,92,110,0,0,194,4,0,0,60,0,0,0,83,0,0,0,
    203,0,0,0,23,1,0,0,100,1,0,0,133,1,0,0,8,2,0,0,95,2,0,0,133,2,0,0,87,3,0,0,
    104,3,0,0,78,4,0,0,83,4,0,0,159,4,0,0,6,0,0,0,6,0,0,0,5,0,0,0,6,0,0,0,
    4,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'adaNum'; Path := Name+'.pas';
    Pool := 13; Procs := 15; Code := Procs;
    Multi := 3; Extra := 16;
    Globals := 11; SetLength(Imports,2);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 847;
    Imports[1].Target := 55;
  end end;

procedure Run546(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B60, B67, B82;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      60: goto B60;
      67: goto B67;
      82: goto B82;
    else D.Trap('invalid continuation') end;
  B60:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(67); goto B67 end;
  B67:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(67); goto B67 end else begin D.Step(82); goto B82 end;
  B82:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B83, B94, B115, B123, B129, B138, B144, B167, B175, B181, B190, B193, B196, B200, B202;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      83: goto B83;
      94: goto B94;
      115: goto B115;
      123: goto B123;
      129: goto B129;
      138: goto B138;
      144: goto B144;
      167: goto B167;
      175: goto B175;
      181: goto B181;
      190: goto B190;
      193: goto B193;
      196: goto B196;
      200: goto B200;
      202: goto B202;
    else D.Trap('invalid continuation') end;
  B83:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 31;
    begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := 0;
    if (v1>=0) and (v1<128) then v3 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v2)+(v1) div 32)]) shr (v1 and 31)));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord((Cardinal(v4)<32) and Odd(Cardinal(v5) shr (v4 and 31)));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := Ord(v9 >= 2);
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := v11 and (1);
    if v12=0 then begin D.Step(123); goto B123 end else begin D.Step(115); goto B115 end;
  B115:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(129); goto B129 end;
  B123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    begin D.Step(129); goto B129 end;
  B129:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(94); goto B94 end else begin D.Step(138); goto B138 end;
  B138:
    D.Words[D.Check(D.Frame^+6)] := 32;
    D.Words[D.Check(D.Frame^+10)] := 127;
    begin D.Step(144); goto B144 end;
  B144:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := 0;
    if (v1>=0) and (v1<128) then v3 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v2)+(v1) div 32)]) shr (v1 and 31)));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 < 0);
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v6) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v10 >= 2);
    D.Words[D.Check(D.Frame^+8)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := v12 and (1);
    if v13=0 then begin D.Step(175); goto B175 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(181); goto B181 end;
  B175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    begin D.Step(181); goto B181 end;
  B181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(144); goto B144 end else begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Global(2)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(196); goto B196 end end else begin D.Step(193); goto B193 end;
  B193:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(196); goto B196 end;
  B196:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    if v1=0 then begin D.Step(202); goto B202 end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 202;
    D.Enter(1,D.Frame^);
    Exit;
  B202:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B203, B218, B243, B251, B257, B266, B269, B272, B276, B278;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      203: goto B203;
      218: goto B218;
      243: goto B243;
      251: goto B251;
      257: goto B257;
      266: goto B266;
      269: goto B269;
      272: goto B272;
      276: goto B276;
      278: goto B278;
    else D.Trap('invalid continuation') end;
  B203:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 127;
    begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := 0;
    if (v1>=0) and (v1<128) then v3 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v2)+(v1) div 32)]) shr (v1 and 31)));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := 0;
    if (v4>=0) and (v4<128) then v6 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v5)+(v4) div 32)]) shr (v4 and 31)));
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := Ord(v11 >= 2);
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := v13 and (1);
    if v14=0 then begin D.Step(251); goto B251 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(257); goto B257 end;
  B251:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(218); goto B218 end else begin D.Step(266); goto B266 end;
  B266:
    v1 := D.Words[D.Global(2)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(272); goto B272 end end else begin D.Step(269); goto B269 end;
  B269:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(272); goto B272 end;
  B272:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    if v1=0 then begin D.Step(278); goto B278 end else begin D.Step(276); goto B276 end;
  B276:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 278;
    D.Enter(1,D.Frame^);
    Exit;
  B278:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B279, B294, B320, B328, B334, B343, B346, B349, B353, B355;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      279: goto B279;
      294: goto B294;
      320: goto B320;
      328: goto B328;
      334: goto B334;
      343: goto B343;
      346: goto B346;
      349: goto B349;
      353: goto B353;
      355: goto B355;
    else D.Trap('invalid continuation') end;
  B279:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 127;
    begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := 0;
    if (v1>=0) and (v1<128) then v3 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v2)+(v1) div 32)]) shr (v1 and 31)));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := 0;
    if (v4>=0) and (v4<128) then v6 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v5)+(v4) div 32)]) shr (v4 and 31)));
    v7 := Ord(v6=0);
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := Ord(v12 >= 2);
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := v14 and (1);
    if v15=0 then begin D.Step(328); goto B328 end else begin D.Step(320); goto B320 end;
  B320:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(334); goto B334 end;
  B328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    begin D.Step(334); goto B334 end;
  B334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(294); goto B294 end else begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Global(2)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(349); goto B349 end end else begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(349); goto B349 end;
  B349:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    if v1=0 then begin D.Step(355); goto B355 end else begin D.Step(353); goto B353 end;
  B353:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 355;
    D.Enter(1,D.Frame^);
    Exit;
  B355:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B356, B363, B385, B388;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      356: goto B356;
      363: goto B363;
      385: goto B385;
      388: goto B388;
    else D.Trap('invalid continuation') end;
  B356:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 3;
    begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := -(1);
    v7 := v5 xor (v6);
    D.Words[D.Check(Int64(v1)+(v2))] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(363); goto B363 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 388;
    D.Enter(2,D.Frame^);
    Exit;
  B388:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B389, B403, B409, B416, B421, B425, B440, B444, B454, B459, B466, B469, B496, B505, B512, B514, B517, B519;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      389: goto B389;
      403: goto B403;
      409: goto B409;
      416: goto B416;
      421: goto B421;
      425: goto B425;
      440: goto B440;
      444: goto B444;
      454: goto B454;
      459: goto B459;
      466: goto B466;
      469: goto B469;
      496: goto B496;
      505: goto B505;
      512: goto B512;
      514: goto B514;
      517: goto B517;
      519: goto B519;
    else D.Trap('invalid continuation') end;
  B389:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+10)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 < 0);
    if v5=0 then begin D.Step(409); goto B409 end else begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(31)<32) and Odd(Cardinal(v2) shr (31 and 31)));
    if v3=0 then begin D.Step(421); goto B421 end else begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1=0);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 421;
    D.Enter(5,D.Frame^);
    Exit;
  B421:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 3;
    begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(425); goto B425 end else begin D.Step(440); goto B440 end;
  B440:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 11;
    begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>11) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) * (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(496); goto B496 end else begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 > 11);
    if v4=0 then begin D.Step(469); goto B469 end else begin D.Step(466); goto B466 end;
  B466:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B469:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v3) + (v4));
    if (v5<0) or (v5>11) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v2,v5)];
    v7 := LongInt(Int64(v1) + (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := LongInt(Int64(v9) + (v10));
    if (v11<0) or (v11>11) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+9)];
    D.Bytes[D.ByteIndex(v8,v11)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^+9)];
    v14 := SarLongInt(v13,8 and 31);
    D.Words[D.Check(D.Frame^+9)] := v14;
    v15 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v15)],1);
    begin D.Step(454); goto B454 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(444); goto B444 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+10)];
    if v3=0 then begin D.Step(514); goto B514 end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 514;
    D.Enter(5,D.Frame^);
    Exit;
  B514:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(519); goto B519 end else begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 519;
    D.Enter(1,D.Frame^);
    Exit;
  B519:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B520, B531, B538, B544, B545, B547, B585, B590, B591, B600;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      520: goto B520;
      531: goto B531;
      538: goto B538;
      544: goto B544;
      545: goto B545;
      547: goto B547;
      585: goto B585;
      590: goto B590;
      591: goto B591;
      600: goto B600;
    else D.Trap('invalid continuation') end;
  B520:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 127;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(531); goto B531 end;
  B531:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 0;
    if (v1>=0) and (v1<128) then v3 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v2)+(v1) div 32)]) shr (v1 and 31)));
    if v3=0 then begin D.Step(591); goto B591 end else begin D.Step(538); goto B538 end;
  B538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 127);
    if v2=0 then begin D.Step(545); goto B545 end else begin D.Step(544); goto B544 end;
  B544:
    D.ReturnFrame();
    Exit;
  B545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 547;
    D.Enter(1,D.Frame^);
    Exit;
  B547:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(128) - (v2));
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.ResultWord(v1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.BitTransfer(False);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v8,v9,4);
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(128) - (v12));
    v14 := LongInt(Int64(v13) - (1));
    Dec(D.Words[D.Check(v11)],v14);
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    v17 := Abs(v16);
    v18 := Ord(v17 >= 16777216);
    if v18=0 then begin D.Step(590); goto B590 end else begin D.Step(585); goto B585 end;
  B585:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 0;
    begin D.Step(590); goto B590 end;
  B590:
    D.ReturnFrame();
    Exit;
  B591:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(531); goto B531 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B607, B617, B624, B626, B631, B634, B644;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      607: goto B607;
      617: goto B617;
      624: goto B624;
      626: goto B626;
      631: goto B631;
      634: goto B634;
      644: goto B644;
    else D.Trap('invalid continuation') end;
  B607:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 617;
    D.Enter(1,D.Frame^);
    Exit;
  B617:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((Cardinal(31)<32) and Odd(Cardinal(v2) shr (31 and 31)));
    if v3=0 then begin D.Step(631); goto B631 end else begin D.Step(624); goto B624 end;
  B624:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 626;
    D.Enter(5,D.Frame^);
    Exit;
  B626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 1;
    begin D.Step(634); goto B634 end;
  B631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+5)] := 0;
    begin D.Step(634); goto B634 end;
  B634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := 128;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v2,v3,4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 644;
    D.Enter(7,D.Frame^);
    Exit;
  B644:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B645, B659, B671, B681, B683, B696, B704, B731, B736, B744, B750, B759, B765, B773, B801, B806, B814, B820, B829, B841, B843, B848, B850;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      645: goto B645;
      659: goto B659;
      671: goto B671;
      681: goto B681;
      683: goto B683;
      696: goto B696;
      704: goto B704;
      731: goto B731;
      736: goto B736;
      744: goto B744;
      750: goto B750;
      759: goto B759;
      765: goto B765;
      773: goto B773;
      801: goto B801;
      806: goto B806;
      814: goto B814;
      820: goto B820;
      829: goto B829;
      841: goto B841;
      843: goto B843;
      848: goto B848;
      850: goto B850;
    else D.Trap('invalid continuation') end;
  B645:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := Ord(v5 < v7);
    if v8=0 then begin D.Step(671); goto B671 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(D.Frame^+9)] := v6;
    D.Words[D.Check(D.Frame^+10)] := 2;
    begin D.Step(681); goto B681 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(D.Frame^+10)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 683;
    D.Enter(1,D.Frame^);
    Exit;
  B683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(765); goto B765 end else begin D.Step(696); goto B696 end;
  B696:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := -(4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 127;
    begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 0;
    if (v3>=0) and (v3<128) then v5 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v4)+(v3) div 32)]) shr (v3 and 31)));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := 0;
    if (v8>=0) and (v8<128) then v10 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v9)+(v8) div 32)]) shr (v8 and 31)));
    v11 := LongInt(Int64(v5) + (v10));
    v12 := D.Words[D.Check(D.Frame^+11)];
    v13 := LongInt(Int64(v11) + (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := Ord(v13 >= 2);
    D.Words[D.Check(D.Frame^+11)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := Ord(v15 >= 0);
    if v16=0 then begin D.Step(750); goto B750 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(744); goto B744 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(750); goto B750 end;
  B744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    begin D.Step(750); goto B750 end;
  B750:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(704); goto B704 end else begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(848); goto B848 end;
  B765:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := -(4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+12)] := 127;
    begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 0;
    if (v3>=0) and (v3<128) then v5 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v4)+(v3) div 32)]) shr (v3 and 31)));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := 0;
    if (v8>=0) and (v8<128) then v10 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v9)+(v8) div 32)]) shr (v8 and 31)));
    v11 := Ord(v10=0);
    v12 := LongInt(Int64(v5) + (v11));
    v13 := D.Words[D.Check(D.Frame^+11)];
    v14 := LongInt(Int64(v12) + (v13));
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := Ord(v14 >= 2);
    D.Words[D.Check(D.Frame^+11)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := Ord(v16 >= 0);
    if v17=0 then begin D.Step(820); goto B820 end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(814); goto B814 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(820); goto B820 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(773); goto B773 end else begin D.Step(829); goto B829 end;
  B829:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.Words[D.Check(Int64(v1)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v4)+(127) div 32)]) shr (127 and 31)));
    if v5=0 then begin D.Step(848); goto B848 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 843;
    D.Enter(5,D.Frame^);
    Exit;
  B843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+5)] := v3;
    begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 850;
    D.Enter(7,D.Frame^);
    Exit;
  B850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B855, B871;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      855: goto B855;
      871: goto B871;
    else D.Trap('invalid continuation') end;
  B855:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 5+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := Ord(v7=0);
    D.Words[D.Check(Int64(v6)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 871;
    D.Enter(9,D.Frame^);
    Exit;
  B871:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B872, B887, B896, B899, B901, B920, B926, B934, B939, B941, B947, B953, B955, B977, B984, B1009, B1014, B1024, B1032, B1039, B1049, B1057, B1066, B1069, B1081, B1085, B1095, B1101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      872: goto B872;
      887: goto B887;
      896: goto B896;
      899: goto B899;
      901: goto B901;
      920: goto B920;
      926: goto B926;
      934: goto B934;
      939: goto B939;
      941: goto B941;
      947: goto B947;
      953: goto B953;
      955: goto B955;
      977: goto B977;
      984: goto B984;
      1009: goto B1009;
      1014: goto B1014;
      1024: goto B1024;
      1032: goto B1032;
      1039: goto B1039;
      1049: goto B1049;
      1057: goto B1057;
      1066: goto B1066;
      1069: goto B1069;
      1081: goto B1081;
      1085: goto B1085;
      1095: goto B1095;
      1101: goto B1101;
    else D.Trap('invalid continuation') end;
  B872:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 887;
    D.Enter(7,D.Frame^);
    Exit;
  B887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v1)+(127) div 32)]) shr (127 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(899); goto B899 end else begin D.Step(896); goto B896 end;
  B896:
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  B899:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 901;
    D.Enter(1,D.Frame^);
    Exit;
  B901:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v3 <> v5);
    D.Words[D.Check(Int64(v1)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(Int64(v7)+4)] := v13;
    D.Words[D.Check(D.Frame^+8)] := 128;
    begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+9)] := 128;
    begin D.Step(926); goto B926 end;
  B926:
    v1 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(939); goto B939 end end else begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := 0;
    if (v1>=0) and (v1<128) then v3 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v2)+(v1) div 32)]) shr (v1 and 31)));
    D.ResultWord(v3);
    begin D.Step(939); goto B939 end;
  B939:
    v1 := D.Argument();
    if v1=0 then begin D.Step(926); goto B926 end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 127);
    if v2=0 then begin D.Step(977); goto B977 end else begin D.Step(947); goto B947 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1095); goto B1095 end else begin D.Step(953); goto B953 end;
  B953:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 955;
    D.Enter(1,D.Frame^);
    Exit;
  B955:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(127) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.BitTransfer(False);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v7,v8,4);
    v9 := D.Check(D.Frame^+8);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(127) - (v10));
    Dec(D.Words[D.Check(v9)],v11);
    begin D.Step(977); goto B977 end;
  B977:
    D.Words[D.Check(D.Frame^+7)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+13)] := 127;
    begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := 0;
    if (v1>=0) and (v1<128) then v3 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v2)+(v1) div 32)]) shr (v1 and 31)));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := 0;
    if (v4>=0) and (v4<128) then v6 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v5)+(v4) div 32)]) shr (v4 and 31)));
    v7 := Ord(v6=0);
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+10)] := v10;
    v11 := Ord(v10 >= 2);
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := Ord(v12 < 127);
    if v13=0 then begin D.Step(1057); goto B1057 end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1014); goto B1014 end;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1032); goto B1032 end;
  B1024:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(1032); goto B1032 end;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := 0;
    if (v1>=0) and (v1<128) then v3 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v2)+(v1) div 32)]) shr (v1 and 31)));
    if v3=0 then begin D.Step(1049); goto B1049 end else begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(1057); goto B1057 end;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>127) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(984); goto B984 end else begin D.Step(1066); goto B1066 end;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1081); goto B1081 end else begin D.Step(1069); goto B1069 end;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>127) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.ForwardWords(v4,v5,4);
    begin D.Step(1085); goto B1085 end;
  B1081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ForwardWords(v1,v2,4);
    begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] and not (1 shl 0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(920); goto B920 end else begin D.Step(1095); goto B1095 end;
  B1095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 1101;
    D.Enter(7,D.Frame^);
    Exit;
  B1101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1102;
  var v1, v2: LongInt;
  begin
    case PC of
      1102: goto B1102;
    else D.Trap('invalid continuation') end;
  B1102:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1107, B1114, B1124, B1126, B1136, B1140, B1156, B1167, B1180;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1107: goto B1107;
      1114: goto B1114;
      1124: goto B1124;
      1126: goto B1126;
      1136: goto B1136;
      1140: goto B1140;
      1156: goto B1156;
      1167: goto B1167;
      1180: goto B1180;
    else D.Trap('invalid continuation') end;
  B1107:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    if v3=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1124;
    D.Invoke(D.Target(2),1);
    Exit;
  B1124:
    begin D.Step(1136); goto B1136 end;
  B1126:
    v1 := D.Pool()+3;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1136;
    D.Invoke(D.Target(2),1);
    Exit;
  B1136:
    D.Words[D.Check(D.Frame^+5)] := 3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1156;
    D.Invoke(D.Target(2),1);
    Exit;
  B1156:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Pool()+6;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1180;
    D.Invoke(D.Target(2),1);
    Exit;
  B1180:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1183, B1190, B1206, B1217;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1183: goto B1183;
      1190: goto B1190;
      1206: goto B1206;
      1217: goto B1217;
    else D.Trap('invalid continuation') end;
  B1183:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 3;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>3) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1206;
    D.Invoke(D.Target(2),1);
    Exit;
  B1206:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1190); goto B1190 end else begin D.Step(1217); goto B1217 end;
  B1217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1218, B1225, B1229, B1232, B1235, B1239, B1241, B1244, B1254, B1257, B1259, B1262, B1272, B1282, B1291;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1218: goto B1218;
      1225: goto B1225;
      1229: goto B1229;
      1232: goto B1232;
      1235: goto B1235;
      1239: goto B1239;
      1241: goto B1241;
      1244: goto B1244;
      1254: goto B1254;
      1257: goto B1257;
      1259: goto B1259;
      1262: goto B1262;
      1272: goto B1272;
      1282: goto B1282;
      1291: goto B1291;
    else D.Trap('invalid continuation') end;
  B1218:
    D.Words[D.Global(2)] := 0;
    v1 := -(9);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Global(7)] := 9;
    begin D.Step(1225); goto B1225 end;
  B1225:
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1229;
    D.Enter(1,D.Frame^);
    Exit;
  B1229:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1232;
    D.Enter(2,D.Frame^);
    Exit;
  B1232:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1235;
    D.Enter(8,D.Frame^);
    Exit;
  B1235:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1239;
    D.Enter(6,D.Frame^);
    Exit;
  B1239:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1241;
    D.Enter(14,D.Frame^);
    Exit;
  B1241:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1244;
    D.Enter(8,D.Frame^);
    Exit;
  B1244:
    v1 := D.Pool()+9;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1254;
    D.Invoke(D.Target(2),1);
    Exit;
  B1254:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1257;
    D.Enter(11,D.Frame^);
    Exit;
  B1257:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 1259;
    D.Enter(13,D.Frame^);
    Exit;
  B1259:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Pool()+10;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1272;
    D.Invoke(D.Target(2),1);
    Exit;
  B1272:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1282;
    D.Invoke(D.Target(2),1);
    Exit;
  B1282:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1291); goto B1291 end;
  B1291:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    60..82: Routine1;
    83..202: Routine2;
    203..278: Routine3;
    279..355: Routine4;
    356..388: Routine5;
    389..519: Routine6;
    520..600: Routine7;
    607..644: Routine8;
    645..850: Routine9;
    855..871: Routine10;
    872..1101: Routine11;
    1102..1102: Routine12;
    1107..1180: Routine13;
    1183..1217: Routine14;
    1218..1291: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
