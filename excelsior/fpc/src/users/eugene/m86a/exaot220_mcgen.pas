unit ExAot220_mcGen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/mcGen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init220(var Image: TCodeModule);
procedure Run220(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init220(var Image: TCodeModule);
  const DataBytes: array[0..103] of Byte = (
    109,99,71,101,110,0,0,0,120,3,0,0,96,0,0,0,149,0,0,0,221,2,0,0,56,3,0,0,79,3,0,0,
    249,2,0,0,102,3,0,0,132,1,0,0,243,1,0,0,169,1,0,0,225,1,0,0,21,1,0,0,94,1,0,0,
    200,1,0,0,33,2,0,0,82,2,0,0,124,2,0,0,167,0,0,0,214,0,0,0,232,0,0,0,251,0,0,0,
    106,1,0,0,46,2,0,0);

  begin with Image do begin
    Name := 'mcGen'; Path := Name+'.pas';
    Pool := 2; Procs := 24; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 9; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 223;
    Imports[1].Target := 231;
    Imports[2].Target := 226;
    Imports[3].Target := 234;
    Imports[4].Target := 227;
    Imports[5].Target := 221;
  end end;

procedure Run220(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B96, B105;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      96: goto B96;
      105: goto B105;
    else D.Trap('invalid continuation') end;
  B96:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(9);
    PC := 105;
    D.Invoke(D.Target(4),8);
    Exit;
  B105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>92) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v9)+4)] := 2147483520;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.Words[D.Check(Int64(v11)+5)] := 2147483520;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v13)+6)] := 2147483520;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.ExternalWord(D.Target(6),10);
    v17 := D.ExternalWord(D.Target(6),9);
    v18 := LongInt(Cardinal(v17) shl (12 and 31));
    v19 := LongInt(Int64(v16) + (v18));
    D.Words[D.Check(Int64(v15)+1)] := v19;
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(Int64(v20)+0)];
    D.Words[D.Check(Int64(v21)+7)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B149, B159;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      149: goto B149;
      159: goto B159;
    else D.Trap('invalid continuation') end;
  B149:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 159;
    D.Enter(1,D.Frame^);
    Exit;
  B159:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B167, B184, B185, B190, B195, B207;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      167: goto B167;
      184: goto B184;
      185: goto B185;
      190: goto B190;
      195: goto B195;
      207: goto B207;
    else D.Trap('invalid continuation') end;
  B167:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(185); goto B185 end else begin D.Step(184); goto B184 end;
  B184:
    D.ReturnFrame();
    Exit;
  B185:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(207); goto B207 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(190); goto B190 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B214, B222;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      214: goto B214;
      222: goto B222;
    else D.Trap('invalid continuation') end;
  B214:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 222;
    D.Enter(1,D.Frame^);
    Exit;
  B222:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+4)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B232, B239;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      232: goto B232;
      239: goto B239;
    else D.Trap('invalid continuation') end;
  B232:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 239;
    D.Enter(1,D.Frame^);
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    D.Words[D.Check(Int64(v6)+4)] := v9;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B251, B264, B269, B276;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      251: goto B251;
      264: goto B264;
      269: goto B269;
      276: goto B276;
    else D.Trap('invalid continuation') end;
  B251:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v4 <> 27);
    if v5=0 then begin D.Step(276); goto B276 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 269;
    D.Enter(1,D.Frame^);
    Exit;
  B269:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    begin D.Step(276); goto B276 end;
  B276:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B277, B284, B287, B289, B292, B315, B320, B324, B331, B349;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      277: goto B277;
      284: goto B284;
      287: goto B287;
      289: goto B289;
      292: goto B292;
      315: goto B315;
      320: goto B320;
      324: goto B324;
      331: goto B331;
      349: goto B349;
    else D.Trap('invalid continuation') end;
  B277:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.Step(289); goto B289 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 287;
    D.Enter(2,D.Frame^);
    Exit;
  B287:
    begin D.Step(292); goto B292 end;
  B289:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 292;
    D.Enter(2,D.Frame^);
    Exit;
  B292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    D.Words[D.Check(Int64(v11)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := Ord(v15 <> 2147483520);
    if v16=0 then begin D.Step(349); goto B349 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(349); goto B349 end else begin D.Step(320); goto B320 end;
  B320:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(87);
    PC := 324;
    D.Enter(2,D.Frame^);
    Exit;
  B324:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    D.ResultWord(48);
    PC := 331;
    D.Enter(1,D.Frame^);
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.ExternalWord(D.Target(1),10);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+6)] := v13;
    begin D.Step(349); goto B349 end;
  B349:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B350, B357;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      350: goto B350;
      357: goto B357;
    else D.Trap('invalid continuation') end;
  B350:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(8);
    PC := 357;
    D.Enter(2,D.Frame^);
    Exit;
  B357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B362, B369, B375, B380, B382, B387;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      362: goto B362;
      369: goto B369;
      375: goto B375;
      380: goto B380;
      382: goto B382;
      387: goto B387;
    else D.Trap('invalid continuation') end;
  B362:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 4);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(387); goto B387 end end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 10);
    if v3=0 then begin D.ResultWord(0); begin D.Step(380); goto B380 end end else begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v3 = 4);
    D.ResultWord(v4);
    begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(387); goto B387 end end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord((Cardinal(15)<32) and Odd(Cardinal(v1) shr (15 and 31)));
    D.ResultWord(v2);
    begin D.Step(387); goto B387 end;
  B387:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B388, B396, B398, B402, B404, B408;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      388: goto B388;
      396: goto B396;
      398: goto B398;
      402: goto B402;
      404: goto B404;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B388:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v4);
    PC := 396;
    D.Enter(22,D.Frame^);
    Exit;
  B396:
    v1 := D.Argument();
    if v1=0 then begin D.Step(404); goto B404 end else begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 402;
    D.Enter(2,D.Frame^);
    Exit;
  B402:
    begin D.Step(408); goto B408 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 408;
    D.Enter(2,D.Frame^);
    Exit;
  B408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+6)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(Int64(v12)+4)];
    D.Words[D.Check(Int64(v10)+6)] := v13;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B425, B433, B435, B439, B441, B445;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      425: goto B425;
      433: goto B433;
      435: goto B435;
      439: goto B439;
      441: goto B441;
      445: goto B445;
    else D.Trap('invalid continuation') end;
  B425:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v4);
    PC := 433;
    D.Enter(22,D.Frame^);
    Exit;
  B433:
    v1 := D.Argument();
    if v1=0 then begin D.Step(441); goto B441 end else begin D.Step(435); goto B435 end;
  B435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 439;
    D.Enter(2,D.Frame^);
    Exit;
  B439:
    begin D.Step(445); goto B445 end;
  B441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 445;
    D.Enter(2,D.Frame^);
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+6)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B456, B464, B474, B480;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      456: goto B456;
      464: goto B464;
      474: goto B474;
      480: goto B480;
    else D.Trap('invalid continuation') end;
  B456:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(25);
    PC := 464;
    D.Enter(2,D.Frame^);
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(480); goto B480 end else begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    begin D.Step(480); goto B480 end;
  B480:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B481, B488;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      481: goto B481;
      488: goto B488;
    else D.Trap('invalid continuation') end;
  B481:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 488;
    D.Enter(2,D.Frame^);
    Exit;
  B488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+4)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B499, B509, B511, B515, B517, B521, B538;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      499: goto B499;
      509: goto B509;
      511: goto B511;
      515: goto B515;
      517: goto B517;
      521: goto B521;
      538: goto B538;
    else D.Trap('invalid continuation') end;
  B499:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v4);
    PC := 509;
    D.Enter(22,D.Frame^);
    Exit;
  B509:
    v1 := D.Argument();
    if v1=0 then begin D.Step(517); goto B517 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 515;
    D.Enter(2,D.Frame^);
    Exit;
  B515:
    begin D.Step(521); goto B521 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 521;
    D.Enter(2,D.Frame^);
    Exit;
  B521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    v11 := LongInt(Int64(v10) + (4));
    D.ResultWord(v11);
    D.ResultWord(18);
    PC := 538;
    D.Enter(1,D.Frame^);
    Exit;
  B538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B545, B553;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      545: goto B545;
      553: goto B553;
    else D.Trap('invalid continuation') end;
  B545:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(26);
    PC := 553;
    D.Enter(2,D.Frame^);
    Exit;
  B553:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B558, B566, B579;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      558: goto B558;
      566: goto B566;
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B558:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(36);
    PC := 566;
    D.Enter(1,D.Frame^);
    Exit;
  B566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(1),7);
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) + (6));
    D.ResultWord(v7);
    D.ResultWord(3);
    PC := 579;
    D.Enter(1,D.Frame^);
    Exit;
  B579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.ExternalWord(D.Target(1),7);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v8)+6)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B594, B602, B609, B627, B635;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      594: goto B594;
      602: goto B602;
      609: goto B609;
      627: goto B627;
      635: goto B635;
    else D.Trap('invalid continuation') end;
  B594:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(88);
    PC := 602;
    D.Enter(2,D.Frame^);
    Exit;
  B602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    D.ResultWord(45);
    PC := 609;
    D.Enter(1,D.Frame^);
    Exit;
  B609:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.ExternalWord(D.Target(1),7);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v3)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := LongInt(Int64(v8) + (5));
    v10 := D.ExternalWord(D.Target(1),15);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 627;
    D.Enter(23,D.Frame^);
    Exit;
  B627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 635;
    D.Enter(23,D.Frame^);
    Exit;
  B635:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B636, B652, B657, B672, B678, B695, B698, B724;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      636: goto B636;
      652: goto B652;
      657: goto B657;
      672: goto B672;
      678: goto B678;
      695: goto B695;
      698: goto B698;
      724: goto B724;
    else D.Trap('invalid continuation') end;
  B636:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    v4 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 652;
    D.Enter(19,D.Frame^);
    Exit;
  B652:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(53);
    PC := 657;
    D.Enter(1,D.Frame^);
    Exit;
  B657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (6));
    v6 := D.ExternalWord(D.Target(1),7);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 672;
    D.Enter(19,D.Frame^);
    Exit;
  B672:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    D.ResultWord(36);
    PC := 678;
    D.Enter(1,D.Frame^);
    Exit;
  B678:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.ExternalWord(D.Target(1),7);
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := LongInt(Int64(v6) + (6));
    v8 := D.ExternalWord(D.Target(1),7);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 695;
    D.Enter(20,D.Frame^);
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 698;
    D.Enter(2,D.Frame^);
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v5)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.ExternalWord(D.Target(1),7);
    v10 := D.Words[D.Check(Int64(v9)+4)];
    D.Words[D.Check(Int64(v8)+4)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.Words[D.Check(Int64(v12)+4)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(Int64(v15)+0)];
    D.Words[D.Check(D.Frame^+7)] := v16;
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v17);
    D.ResultWord(15);
    PC := 724;
    D.Enter(2,D.Frame^);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+4)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B733, B741;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      733: goto B733;
      741: goto B741;
    else D.Trap('invalid continuation') end;
  B733:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(7);
    PC := 741;
    D.Enter(2,D.Frame^);
    Exit;
  B741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+0)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B761, B779, B784, B791, B797, B802, B807, B810;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      761: goto B761;
      779: goto B779;
      784: goto B784;
      791: goto B791;
      797: goto B797;
      802: goto B802;
      807: goto B807;
      810: goto B810;
    else D.Trap('invalid continuation') end;
  B761:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := v7 and (6);
    if v8=0 then begin D.Step(791); goto B791 end else begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 784;
    D.Enter(1,D.Frame^);
    Exit;
  B784:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(807); goto B807 end;
  B791:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    if v3=0 then begin D.Step(807); goto B807 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 802;
    D.Enter(1,D.Frame^);
    Exit;
  B802:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(807); goto B807 end;
  B807:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 810;
    D.Enter(2,D.Frame^);
    Exit;
  B810:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v4)+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v8)+0)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B824, B831;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      824: goto B824;
      831: goto B831;
    else D.Trap('invalid continuation') end;
  B824:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 831;
    D.Enter(2,D.Frame^);
    Exit;
  B831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B847, B854;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      847: goto B847;
      854: goto B854;
    else D.Trap('invalid continuation') end;
  B847:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 854;
    D.Enter(2,D.Frame^);
    Exit;
  B854:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v5)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v10)+0)] := v12;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B870, B878;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      870: goto B870;
      878: goto B878;
    else D.Trap('invalid continuation') end;
  B870:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(69);
    PC := 878;
    D.Enter(2,D.Frame^);
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B888;
  begin
    case PC of
      888: goto B888;
    else D.Trap('invalid continuation') end;
  B888:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    96..105: Routine1;
    149..159: Routine2;
    167..207: Routine18;
    214..222: Routine19;
    232..239: Routine20;
    251..276: Routine21;
    277..349: Routine12;
    350..357: Routine13;
    362..387: Routine22;
    388..408: Routine8;
    425..445: Routine10;
    456..480: Routine14;
    481..488: Routine11;
    499..538: Routine9;
    545..553: Routine15;
    558..579: Routine23;
    594..635: Routine16;
    636..724: Routine17;
    733..741: Routine3;
    761..810: Routine6;
    824..831: Routine4;
    847..854: Routine5;
    870..878: Routine7;
    888..888: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
