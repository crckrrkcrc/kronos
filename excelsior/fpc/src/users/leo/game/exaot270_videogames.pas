unit ExAot270_videoGames;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from game/videoGames.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init270(var Image: TCodeModule);
procedure Run270(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init270(var Image: TCodeModule);
  const DataBytes: array[0..183] of Byte = (
    118,105,100,101,111,71,97,109,101,115,0,0,114,0,0,0,7,0,0,0,70,79,78,84,49,48,46,102,110,116,0,0,
    192,8,0,0,62,8,0,0,175,0,0,0,40,1,0,0,91,1,0,0,199,1,0,0,232,3,0,0,73,4,0,0,
    127,4,0,0,175,4,0,0,129,5,0,0,100,7,0,0,155,7,0,0,189,7,0,0,94,8,0,0,120,0,0,0,
    254,0,0,0,69,6,0,0,206,6,0,0,9,7,0,0,68,7,0,0,21,1,0,0,91,8,0,0,131,0,0,0,
    163,0,0,0,69,1,0,0,51,2,0,0,228,2,0,0,219,7,0,0,105,8,0,0,11,0,0,0,5,0,0,0,
    9,0,0,0,64,0,0,0,8,0,0,0,64,0,0,0,7,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'videoGames'; Path := Name+'.pas';
    Pool := 8; Procs := 30; Code := Procs;
    Multi := 4; Extra := 197;
    Globals := 20; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 36;
    Imports[2].Target := 34;
    Imports[3].Target := 46;
    Imports[4].Target := 55;
    Imports[5].Target := 7;
    Imports[6].Target := 267;
  end end;

procedure Run270(var PC: Integer; const D: TDirectContext);
  procedure Routine15;
  label B120;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      120: goto B120;
    else D.Trap('invalid continuation') end;
  B120:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.Graphics(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B131, B137, B140, B143, B146;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      131: goto B131;
      137: goto B137;
      140: goto B140;
      143: goto B143;
      146: goto B146;
    else D.Trap('invalid continuation') end;
  B131:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(140); goto B140 end end else begin D.Step(137); goto B137 end;
  B137:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(146); goto B146 end else begin D.Step(143); goto B143 end;
  B143:
    D.Trap('TRAP 74');
    Exit;
  B146:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(Int64(v6)+31);
    v8 := SarLongInt(v7,5 and 31);
    D.Words[D.Check(Int64(v5)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+3)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B163;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      163: goto B163;
    else D.Trap('invalid continuation') end;
  B163:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+31);
    v5 := SarLongInt(v4,5 and 31);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B175, B185, B186, B201, B210, B215, B228, B243, B253;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      175: goto B175;
      185: goto B185;
      186: goto B186;
      201: goto B201;
      210: goto B210;
      215: goto B215;
      228: goto B228;
      243: goto B243;
      253: goto B253;
    else D.Trap('invalid continuation') end;
  B175:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(186); goto B186 end else begin D.Step(185); goto B185 end;
  B185:
    D.ReturnFrame();
    Exit;
  B186:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Global(11)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := LongInt(Int64(v2) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+6)] := v10;
    begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(215); goto B215 end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(228); goto B228 end;
  B215:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^+6)];
    if v8=0 then D.Trap('division by zero');
    v9 := KronosDivide(v7,v8,kdMod);
    D.Words[D.Check(D.Frame^+7)] := v9;
    begin D.Step(228); goto B228 end;
  B228:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (1));
    D.ForwardWords(v2,v3,v6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Global(11)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := Ord(v7 = v9);
    if v10=0 then begin D.Step(201); goto B201 end else begin D.Step(243); goto B243 end;
  B243:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 253;
    D.Invoke(D.Target(1),5);
    Exit;
  B253:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B254;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      254: goto B254;
    else D.Trap('invalid continuation') end;
  B254:
    D.SaveValues();
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Global(11)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(11)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := LongInt(Int64(v9) * (v11));
    v13 := LongInt(Int64(v8) + (v12));
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(0);
    D.ResultWord(v16);
    D.Graphics(2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B277, B295;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      277: goto B277;
      295: goto B295;
    else D.Trap('invalid continuation') end;
  B277:
    D.SaveValues();
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 295;
    D.Invoke(D.Target(1),5);
    Exit;
  B295:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B296, B324;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      296: goto B296;
      324: goto B324;
    else D.Trap('invalid continuation') end;
  B296:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Global(2)];
    v9 := v8 and (3);
    v10 := D.Words[D.Global(11)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    D.Graphics(1);
    v13 := D.Words[D.Global(6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 324;
    D.Invoke(D.Target(1),5);
    Exit;
  B324:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B325, B346;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      325: goto B325;
      346: goto B346;
    else D.Trap('invalid continuation') end;
  B325:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := v3 and (3);
    v5 := D.Words[D.Global(11)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(1);
    D.Graphics(1);
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 346;
    D.Invoke(D.Target(1),5);
    Exit;
  B346:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B347, B375, B376, B382, B383, B388, B394, B399, B401, B407, B412, B417, B427, B438, B439, B454;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      347: goto B347;
      375: goto B375;
      376: goto B376;
      382: goto B382;
      383: goto B383;
      388: goto B388;
      394: goto B394;
      399: goto B399;
      401: goto B401;
      407: goto B407;
      412: goto B412;
      417: goto B417;
      427: goto B427;
      438: goto B438;
      439: goto B439;
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B347:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Global(11)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) - (v12));
    D.Words[D.Check(D.Frame^+4)] := v13;
    v14 := D.Words[D.Global(2)];
    v15 := v14 and (3);
    D.Words[D.Global(2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := Ord(v16 < 0);
    if v17=0 then begin D.Step(376); goto B376 end else begin D.Step(375); goto B375 end;
  B375:
    D.ReturnFrame();
    Exit;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(383); goto B383 end else begin D.Step(382); goto B382 end;
  B382:
    D.ReturnFrame();
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(394); goto B394 end else begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(394); goto B394 end;
  B394:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(401); goto B401 end else begin D.Step(399); goto B399 end;
  B399:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(401); goto B401 end;
  B401:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(412); goto B412 end else begin D.Step(407); goto B407 end;
  B407:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(427); goto B427 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Global(2)];
    v2 := v1 and (3);
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(439); goto B439 end else begin D.Step(438); goto B438 end;
  B438:
    D.ReturnFrame();
    Exit;
  B439:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.Graphics(1);
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    D.ResultWord(v9);
    PC := 454;
    D.Invoke(D.Target(1),5);
    Exit;
  B454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B455, B476, B477, B483, B484, B489, B495, B500, B502, B508, B513, B518, B528, B539, B540, B562;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      455: goto B455;
      476: goto B476;
      477: goto B477;
      483: goto B483;
      484: goto B484;
      489: goto B489;
      495: goto B495;
      500: goto B500;
      502: goto B502;
      508: goto B508;
      513: goto B513;
      518: goto B518;
      528: goto B528;
      539: goto B539;
      540: goto B540;
      562: goto B562;
    else D.Trap('invalid continuation') end;
  B455:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Global(2)];
    v10 := v9 and (3);
    D.Words[D.Global(2)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := Ord(v11 < 0);
    if v12=0 then begin D.Step(477); goto B477 end else begin D.Step(476); goto B476 end;
  B476:
    D.ReturnFrame();
    Exit;
  B477:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(484); goto B484 end else begin D.Step(483); goto B483 end;
  B483:
    D.ReturnFrame();
    Exit;
  B484:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(495); goto B495 end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(495); goto B495 end;
  B495:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(502); goto B502 end else begin D.Step(500); goto B500 end;
  B500:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(502); goto B502 end;
  B502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(513); goto B513 end else begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(513); goto B513 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(528); goto B528 end else begin D.Step(518); goto B518 end;
  B518:
    v1 := D.Words[D.Global(2)];
    v2 := v1 and (3);
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    D.Graphics(1);
    D.ReturnFrame();
    Exit;
  B528:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(540); goto B540 end else begin D.Step(539); goto B539 end;
  B539:
    D.ReturnFrame();
    Exit;
  B540:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(11)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) * (v6));
    v8 := LongInt(Int64(v3) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Global(8)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.Graphics(2);
    v13 := D.Words[D.Global(6)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(1);
    PC := 562;
    D.Invoke(D.Target(1),5);
    Exit;
  B562:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B563, B571, B575, B578, B583, B587, B590, B605, B621, B625, B630, B636, B644, B657, B658, B663, B679, B683, B688, B694, B702, B715, B716, B718, B722, B739;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      563: goto B563;
      571: goto B571;
      575: goto B575;
      578: goto B578;
      583: goto B583;
      587: goto B587;
      590: goto B590;
      605: goto B605;
      621: goto B621;
      625: goto B625;
      630: goto B630;
      636: goto B636;
      644: goto B644;
      657: goto B657;
      658: goto B658;
      663: goto B663;
      679: goto B679;
      683: goto B683;
      688: goto B688;
      694: goto B694;
      702: goto B702;
      715: goto B715;
      716: goto B716;
      718: goto B718;
      722: goto B722;
      739: goto B739;
    else D.Trap('invalid continuation') end;
  B563:
    D.SaveValues();
    D.Reserve(7);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(575); goto B575 end else begin D.Step(571); goto B571 end;
  B571:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(578); goto B578 end;
  B575:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(578); goto B578 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(587); goto B587 end else begin D.Step(583); goto B583 end;
  B583:
    D.Words[D.Check(D.Frame^+9)] := 1;
    begin D.Step(590); goto B590 end;
  B587:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(590); goto B590 end;
  B590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Abs(v3);
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := Abs(v7);
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(658); goto B658 end else begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(2) * (v1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(2) * (v5));
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+15)] := v9;
    v10 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v10;
    begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 625;
    D.Enter(25,D.Frame^);
    Exit;
  B625:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(636); goto B636 end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+15)] := v3;
    begin D.Step(644); goto B644 end;
  B636:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(621); goto B621 end else begin D.Step(657); goto B657 end;
  B657:
    D.ReturnFrame();
    Exit;
  B658:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(716); goto B716 end else begin D.Step(663); goto B663 end;
  B663:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(2) * (v1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(2) * (v5));
    D.Words[D.Check(D.Frame^+14)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+12)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+15)] := v9;
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+10)] := v10;
    begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 683;
    D.Enter(25,D.Frame^);
    Exit;
  B683:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(694); goto B694 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+15)] := v3;
    begin D.Step(702); goto B702 end;
  B694:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := Ord(v5 < 0);
    if v6=0 then begin D.Step(679); goto B679 end else begin D.Step(715); goto B715 end;
  B715:
    D.ReturnFrame();
    Exit;
  B716:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(718); goto B718 end;
  B718:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 722;
    D.Enter(25,D.Frame^);
    Exit;
  B722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(718); goto B718 end else begin D.Step(739); goto B739 end;
  B739:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B740, B751, B757, B762, B771, B792, B798, B801, B803, B808, B811, B813, B814, B823, B826, B833, B840, B846, B856, B860, B879, B882, B884, B889, B892, B895, B903, B909, B916, B921, B930, B934, B951, B954, B956, B961, B964, B967, B975, B981, B987, B991, B999;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      740: goto B740;
      751: goto B751;
      757: goto B757;
      762: goto B762;
      771: goto B771;
      792: goto B792;
      798: goto B798;
      801: goto B801;
      803: goto B803;
      808: goto B808;
      811: goto B811;
      813: goto B813;
      814: goto B814;
      823: goto B823;
      826: goto B826;
      833: goto B833;
      840: goto B840;
      846: goto B846;
      856: goto B856;
      860: goto B860;
      879: goto B879;
      882: goto B882;
      884: goto B884;
      889: goto B889;
      892: goto B892;
      895: goto B895;
      903: goto B903;
      909: goto B909;
      916: goto B916;
      921: goto B921;
      930: goto B930;
      934: goto B934;
      951: goto B951;
      954: goto B954;
      956: goto B956;
      961: goto B961;
      964: goto B964;
      967: goto B967;
      975: goto B975;
      981: goto B981;
      987: goto B987;
      991: goto B991;
      999: goto B999;
    else D.Trap('invalid continuation') end;
  B740:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(757); goto B757 end else begin D.Step(751); goto B751 end;
  B751:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(762); goto B762 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(846); goto B846 end else begin D.Step(771); goto B771 end;
  B771:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := SarLongInt(v7,1 and 31);
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.Graphics(0);
    v13 := D.Argument();
    v14 := Ord(v13=0);
    if v14=0 then begin D.Step(846); goto B846 end else begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(801); goto B801 end end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(811); goto B811 end end else begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(814); goto B814 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Argument();
    if v1=0 then begin D.Step(814); goto B814 end else begin D.Step(813); goto B813 end;
  B813:
    D.ReturnFrame();
    Exit;
  B814:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 < 0);
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Ord(v3 < 0);
    D.ResultWord(v2);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(826); goto B826 end end else begin D.Step(823); goto B823 end;
  B823:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(826); goto B826 end;
  B826:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord(v2 = v1);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4 < 0);
    v6 := Ord(v3 = v5);
    if v6=0 then begin D.Step(840); goto B840 end else begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^-1)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(771); goto B771 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(771); goto B771 end;
  B846:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(921); goto B921 end else begin D.Step(856); goto B856 end;
  B856:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := SarLongInt(v7,1 and 31);
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.ResultWord(0); begin D.Step(882); goto B882 end end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(882); goto B882 end;
  B882:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(892); goto B892 end end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(895); goto B895 end else begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(916); goto B916 end else begin D.Step(895); goto B895 end;
  B895:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(909); goto B909 end else begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(860); goto B860 end;
  B909:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^-1)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(860); goto B860 end;
  B916:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^-1)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(991); goto B991 end else begin D.Step(930); goto B930 end;
  B930:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := SarLongInt(v3,1 and 31);
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := SarLongInt(v7,1 and 31);
    D.Words[D.Check(D.Frame^+14)] := v8;
    v9 := D.Words[D.Check(D.Frame^+13)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 = v10);
    if v11=0 then begin D.ResultWord(0); begin D.Step(954); goto B954 end end else begin D.Step(951); goto B951 end;
  B951:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(964); goto B964 end end else begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(967); goto B967 end else begin D.Step(961); goto B961 end;
  B961:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(964); goto B964 end;
  B964:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(987); goto B987 end else begin D.Step(967); goto B967 end;
  B967:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(981); goto B981 end else begin D.Step(975); goto B975 end;
  B975:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    begin D.Step(934); goto B934 end;
  B981:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(934); goto B934 end;
  B987:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 999;
    D.Enter(26,v5);
    Exit;
  B999:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1000, B1018, B1022, B1023, B1028, B1032, B1033, B1050, B1062, B1070, B1078, B1084, B1085, B1094;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1000: goto B1000;
      1018: goto B1018;
      1022: goto B1022;
      1023: goto B1023;
      1028: goto B1028;
      1032: goto B1032;
      1033: goto B1033;
      1050: goto B1050;
      1062: goto B1062;
      1070: goto B1070;
      1078: goto B1078;
      1084: goto B1084;
      1085: goto B1085;
      1094: goto B1094;
    else D.Trap('invalid continuation') end;
  B1000:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(11)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Global(2)];
    v6 := v5 and (3);
    D.Words[D.Global(2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1023); goto B1023 end else begin D.Step(1018); goto B1018 end;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1022;
    D.Enter(4,D.Frame^);
    Exit;
  B1022:
    D.ReturnFrame();
    Exit;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1033); goto B1033 end else begin D.Step(1028); goto B1028 end;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1032;
    D.Enter(5,D.Frame^);
    Exit;
  B1032:
    D.ReturnFrame();
    Exit;
  B1033:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(1062); goto B1062 end else begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(1062); goto B1062 end;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(1085); goto B1085 end else begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.Graphics(0);
    v5 := D.Argument();
    if v5=0 then begin D.Step(1085); goto B1085 end else begin D.Step(1078); goto B1078 end;
  B1078:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1084;
    D.Enter(26,D.Frame^);
    Exit;
  B1084:
    D.ReturnFrame();
    Exit;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1094;
    D.Enter(27,D.Frame^);
    Exit;
  B1094:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1097, B1103, B1109, B1114, B1116, B1122, B1127, B1133, B1138, B1142, B1150;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1097: goto B1097;
      1103: goto B1103;
      1109: goto B1109;
      1114: goto B1114;
      1116: goto B1116;
      1122: goto B1122;
      1127: goto B1127;
      1133: goto B1133;
      1138: goto B1138;
      1142: goto B1142;
      1150: goto B1150;
    else D.Trap('invalid continuation') end;
  B1097:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1109); goto B1109 end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1109); goto B1109 end;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1116); goto B1116 end else begin D.Step(1114); goto B1114 end;
  B1114:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1116); goto B1116 end;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1127); goto B1127 end else begin D.Step(1122); goto B1122 end;
  B1122:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1127); goto B1127 end;
  B1127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1150); goto B1150 end else begin D.Step(1138); goto B1138 end;
  B1138:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1142;
    D.Enter(5,D.Frame^);
    Exit;
  B1142:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1133); goto B1133 end;
  B1150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1151, B1156, B1160, B1165, B1173, B1181, B1182, B1190, B1198;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1151: goto B1151;
      1156: goto B1156;
      1160: goto B1160;
      1165: goto B1165;
      1173: goto B1173;
      1181: goto B1181;
      1182: goto B1182;
      1190: goto B1190;
      1198: goto B1198;
    else D.Trap('invalid continuation') end;
  B1151:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1156;
    D.Enter(5,D.Frame^);
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1160;
    D.Enter(5,D.Frame^);
    Exit;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1182); goto B1182 end else begin D.Step(1165); goto B1165 end;
  B1165:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1173;
    D.Enter(4,D.Frame^);
    Exit;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1181;
    D.Enter(4,D.Frame^);
    Exit;
  B1181:
    D.ReturnFrame();
    Exit;
  B1182:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1190;
    D.Enter(4,D.Frame^);
    Exit;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1198;
    D.Enter(4,D.Frame^);
    Exit;
  B1198:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1199, B1211, B1218, B1226, B1232, B1234, B1235, B1251, B1255, B1256, B1261, B1267, B1273, B1279, B1285, B1286, B1291, B1294, B1305, B1311, B1317, B1325, B1333, B1341, B1349, B1368, B1386, B1391, B1396, B1402, B1408;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1199: goto B1199;
      1211: goto B1211;
      1218: goto B1218;
      1226: goto B1226;
      1232: goto B1232;
      1234: goto B1234;
      1235: goto B1235;
      1251: goto B1251;
      1255: goto B1255;
      1256: goto B1256;
      1261: goto B1261;
      1267: goto B1267;
      1273: goto B1273;
      1279: goto B1279;
      1285: goto B1285;
      1286: goto B1286;
      1291: goto B1291;
      1294: goto B1294;
      1305: goto B1305;
      1311: goto B1311;
      1317: goto B1317;
      1325: goto B1325;
      1333: goto B1333;
      1341: goto B1341;
      1349: goto B1349;
      1368: goto B1368;
      1386: goto B1386;
      1391: goto B1391;
      1396: goto B1396;
      1402: goto B1402;
      1408: goto B1408;
    else D.Trap('invalid continuation') end;
  B1199:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 < 0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1232); goto B1232 end end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1232); goto B1232 end end else begin D.Step(1218); goto B1218 end;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1232); goto B1232 end end else begin D.Step(1226); goto B1226 end;
  B1226:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(1232); goto B1232 end;
  B1232:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1235); goto B1235 end else begin D.Step(1234); goto B1234 end;
  B1234:
    D.ReturnFrame();
    Exit;
  B1235:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(2)];
    v7 := v6 and (3);
    D.Words[D.Global(2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v8 < 1);
    if v9=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1255;
    D.Enter(25,D.Frame^);
    Exit;
  B1255:
    D.ReturnFrame();
    Exit;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1261); goto B1261 end;
  B1261:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1267;
    D.Enter(25,D.Frame^);
    Exit;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1273;
    D.Enter(25,D.Frame^);
    Exit;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1279;
    D.Enter(25,D.Frame^);
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1285;
    D.Enter(25,D.Frame^);
    Exit;
  B1285:
    D.ReturnFrame();
    Exit;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1294); goto B1294 end else begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1294); goto B1294 end;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1311;
    D.Enter(25,D.Frame^);
    Exit;
  B1311:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1317;
    D.Enter(25,D.Frame^);
    Exit;
  B1317:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1325;
    D.Enter(25,D.Frame^);
    Exit;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1333;
    D.Enter(25,D.Frame^);
    Exit;
  B1333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1341;
    D.Enter(25,D.Frame^);
    Exit;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1349;
    D.Enter(25,D.Frame^);
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := Ord(v8 < 1);
    if v9=0 then begin D.Step(1386); goto B1386 end else begin D.Step(1368); goto B1368 end;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (4));
    D.Words[D.Check(D.Frame^+9)] := v10;
    begin D.Step(1386); goto B1386 end;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1391); goto B1391 end;
  B1391:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1408); goto B1408 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1402;
    D.Enter(25,D.Frame^);
    Exit;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1408;
    D.Enter(25,D.Frame^);
    Exit;
  B1408:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1409, B1421, B1428, B1436, B1442, B1444, B1445, B1463, B1467, B1468, B1473, B1479, B1485, B1491, B1497, B1498, B1503, B1506, B1517, B1525, B1535, B1545, B1564, B1582, B1587, B1592, B1598, B1604;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1409: goto B1409;
      1421: goto B1421;
      1428: goto B1428;
      1436: goto B1436;
      1442: goto B1442;
      1444: goto B1444;
      1445: goto B1445;
      1463: goto B1463;
      1467: goto B1467;
      1468: goto B1468;
      1473: goto B1473;
      1479: goto B1479;
      1485: goto B1485;
      1491: goto B1491;
      1497: goto B1497;
      1498: goto B1498;
      1503: goto B1503;
      1506: goto B1506;
      1517: goto B1517;
      1525: goto B1525;
      1535: goto B1535;
      1545: goto B1545;
      1564: goto B1564;
      1582: goto B1582;
      1587: goto B1587;
      1592: goto B1592;
      1598: goto B1598;
      1604: goto B1604;
    else D.Trap('invalid continuation') end;
  B1409:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 < 0);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(1442); goto B1442 end end else begin D.Step(1421); goto B1421 end;
  B1421:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1442); goto B1442 end end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v3 >= v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1442); goto B1442 end end else begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 >= v5);
    D.ResultWord(v6);
    begin D.Step(1442); goto B1442 end;
  B1442:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1444); goto B1444 end;
  B1444:
    D.ReturnFrame();
    Exit;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Global(2)];
    v8 := v7 and (3);
    D.Words[D.Global(2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := Ord(v9 < 1);
    if v10=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1463); goto B1463 end;
  B1463:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1467;
    D.Enter(25,D.Frame^);
    Exit;
  B1467:
    D.ReturnFrame();
    Exit;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1498); goto B1498 end else begin D.Step(1473); goto B1473 end;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1479;
    D.Enter(25,D.Frame^);
    Exit;
  B1479:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1485;
    D.Enter(25,D.Frame^);
    Exit;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1491;
    D.Enter(25,D.Frame^);
    Exit;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1497;
    D.Enter(25,D.Frame^);
    Exit;
  B1497:
    D.ReturnFrame();
    Exit;
  B1498:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (1);
    if v2=0 then begin D.Step(1506); goto B1506 end else begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1506); goto B1506 end;
  B1506:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1517); goto B1517 end;
  B1517:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) - (v6));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 1525;
    D.Enter(5,D.Frame^);
    Exit;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1535;
    D.Enter(5,D.Frame^);
    Exit;
  B1535:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) - (v8));
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1545;
    D.Enter(5,D.Frame^);
    Exit;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := LongInt(Int64(v4) - (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := Ord(v8 < 1);
    if v9=0 then begin D.Step(1582); goto B1582 end else begin D.Step(1564); goto B1564 end;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Cardinal(v7) shl (3 and 31));
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (4));
    D.Words[D.Check(D.Frame^+10)] := v10;
    begin D.Step(1582); goto B1582 end;
  B1582:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1525); goto B1525 end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1604); goto B1604 end else begin D.Step(1592); goto B1592 end;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1598;
    D.Enter(25,D.Frame^);
    Exit;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1604;
    D.Enter(25,D.Frame^);
    Exit;
  B1604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1605, B1612, B1618, B1632, B1640, B1645, B1652, B1662, B1666, B1668, B1673, B1675, B1680, B1687, B1694, B1704, B1722, B1725, B1730;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1605: goto B1605;
      1612: goto B1612;
      1618: goto B1618;
      1632: goto B1632;
      1640: goto B1640;
      1645: goto B1645;
      1652: goto B1652;
      1662: goto B1662;
      1666: goto B1666;
      1668: goto B1668;
      1673: goto B1673;
      1675: goto B1675;
      1680: goto B1680;
      1687: goto B1687;
      1694: goto B1694;
      1704: goto B1704;
      1722: goto B1722;
      1725: goto B1725;
      1730: goto B1730;
    else D.Trap('invalid continuation') end;
  B1605:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 31);
    if v2=0 then begin D.Step(1632); goto B1632 end else begin D.Step(1618); goto B1618 end;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v3))] := 0;
    v4 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(1612); goto B1612 end;
  B1632:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(1640); goto B1640 end;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1730); goto B1730 end else begin D.Step(1645); goto B1645 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1730); goto B1730 end else begin D.Step(1652); goto B1652 end;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 124);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1666); goto B1666 end end else begin D.Step(1662); goto B1662 end;
  B1662:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 32);
    D.ResultWord(v2);
    begin D.Step(1666); goto B1666 end;
  B1666:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1694); goto B1694 end else begin D.Step(1668); goto B1668 end;
  B1668:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1673); goto B1673 end;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(1675); goto B1675 end;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1687); goto B1687 end;
  B1687:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1725); goto B1725 end;
  B1694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(1722); goto B1722 end else begin D.Step(1704); goto B1704 end;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+8)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := D.Check(v4);
    if Cardinal(v5)>31 then D.Trap('set element');
    D.Words[v6] := D.Words[v6] or (1 shl v5);
    v7 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1725); goto B1725 end;
  B1722:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1725); goto B1725 end;
  B1725:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1640); goto B1640 end;
  B1730:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1742, B1781, B1782, B1800;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      1742: goto B1742;
      1781: goto B1781;
      1782: goto B1782;
      1800: goto B1800;
    else D.Trap('invalid continuation') end;
  B1742:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v5) - (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v15) + (3));
    D.Words[D.Check(Int64(v15)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Global(11)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := D.Words[D.Global(11)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := LongInt(Int64(v24) - (v25));
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v22);
    D.ResultWord(v26);
    D.Graphics(0);
    v27 := D.Argument();
    v28 := Ord(v27=0);
    if v28=0 then begin D.Step(1782); goto B1782 end else begin D.Step(1781); goto B1781 end;
  B1781:
    D.ReturnFrame();
    Exit;
  B1782:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.Graphics(3);
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1800;
    D.Invoke(D.Target(1),5);
    Exit;
  B1800:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1801, B1840, B1841, B1859;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      1801: goto B1801;
      1840: goto B1840;
      1841: goto B1841;
      1859: goto B1859;
    else D.Trap('invalid continuation') end;
  B1801:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v5) - (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(D.Frame^+7)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(D.Frame^+8)] := v14;
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := LongInt(Int64(v15) + (3));
    D.Words[D.Check(Int64(v15)+2)] := v16;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Global(11)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := LongInt(Int64(v20) - (v21));
    v23 := D.Words[D.Global(11)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := LongInt(Int64(v24) - (v25));
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v22);
    D.ResultWord(v26);
    D.Graphics(0);
    v27 := D.Argument();
    v28 := Ord(v27=0);
    if v28=0 then begin D.Step(1841); goto B1841 end else begin D.Step(1840); goto B1840 end;
  B1840:
    D.ReturnFrame();
    Exit;
  B1841:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(0);
    D.Graphics(3);
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v12);
    PC := 1859;
    D.Invoke(D.Target(1),5);
    Exit;
  B1859:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1860, B1891;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1860: goto B1860;
      1891: goto B1891;
    else D.Trap('invalid continuation') end;
  B1860:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v5) - (v9));
    D.Words[D.Check(D.Frame^+5)] := v10;
    v11 := D.Words[D.Global(6)];
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := LongInt(Int64(v12) - (2));
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := LongInt(Int64(v14) - (2));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(Int64(v16)+0)];
    v18 := LongInt(Int64(v17) + (2));
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+1)];
    v21 := LongInt(Int64(v20) + (2));
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v18);
    D.ResultWord(v21);
    PC := 1891;
    D.Invoke(D.Target(1),5);
    Exit;
  B1891:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1892, B1919, B1920, B1946;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      1892: goto B1892;
      1919: goto B1919;
      1920: goto B1920;
      1946: goto B1946;
    else D.Trap('invalid continuation') end;
  B1892:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Global(5)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := LongInt(Int64(v5) - (v8));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(11)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    v14 := D.Words[D.Global(4)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Global(11)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Global(5)];
    v19 := LongInt(Int64(v17) - (v18));
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v15);
    D.ResultWord(v19);
    D.Graphics(0);
    v20 := D.Argument();
    v21 := Ord(v20=0);
    if v21=0 then begin D.Step(1920); goto B1920 end else begin D.Step(1919); goto B1919 end;
  B1919:
    D.ReturnFrame();
    Exit;
  B1920:
    v1 := D.Words[D.Global(3)];
    v2 := v1 and (4);
    D.Words[D.Global(3)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := v3 and (3);
    D.Words[D.Global(2)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Global(11)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(10)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.Graphics(3);
    v12 := D.Words[D.Global(6)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Global(4)];
    v16 := D.Words[D.Global(5)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 1946;
    D.Invoke(D.Target(1),5);
    Exit;
  B1946:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1947, B1950, B1955, B1962, B1970, B1980;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1947: goto B1947;
      1950: goto B1950;
      1955: goto B1955;
      1962: goto B1962;
      1970: goto B1970;
      1980: goto B1980;
    else D.Trap('invalid continuation') end;
  B1947:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1950); goto B1950 end;
  B1950:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1980); goto B1980 end else begin D.Step(1955); goto B1955 end;
  B1955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1980); goto B1980 end else begin D.Step(1962); goto B1962 end;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 1970;
    D.Enter(11,D.Frame^);
    Exit;
  B1970:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1950); goto B1950 end;
  B1980:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1981, B2001, B2010;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1981: goto B1981;
      2001: goto B2001;
      2010: goto B2010;
    else D.Trap('invalid continuation') end;
  B1981:
    D.SaveValues();
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2001;
    D.Invoke(D.Target(5),4);
    Exit;
  B2001:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 2010;
    D.Enter(12,D.Frame^);
    Exit;
  B2010:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2011, B2030, B2036, B2040, B2053, B2061, B2063, B2067, B2078, B2083, B2088, B2090, B2098, B2103;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2011: goto B2011;
      2030: goto B2030;
      2036: goto B2036;
      2040: goto B2040;
      2053: goto B2053;
      2061: goto B2061;
      2063: goto B2063;
      2067: goto B2067;
      2078: goto B2078;
      2083: goto B2083;
      2088: goto B2088;
      2090: goto B2090;
      2098: goto B2098;
      2103: goto B2103;
    else D.Trap('invalid continuation') end;
  B2011:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Check(D.Frame^+7);
    v4 := D.ExternalWord(D.Target(4),1);
    v5 := LongInt(Int64(v4) + (9));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(3);
    PC := 2030;
    D.Invoke(D.Target(6),62);
    Exit;
  B2030:
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2040); goto B2040 end else begin D.Step(2036); goto B2036 end;
  B2036:
    v1 := D.ExternalWord(D.Target(6),4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2040); goto B2040 end;
  B2040:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+3;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 2053;
    D.Invoke(D.Target(6),63);
    Exit;
  B2053:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(6),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2063); goto B2063 end else begin D.Step(2061); goto B2061 end;
  B2061:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2063:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2067;
    D.Invoke(D.Target(6),18);
    Exit;
  B2067:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Global(10);
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2078;
    D.Invoke(D.Target(7),1);
    Exit;
  B2078:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2090); goto B2090 end else begin D.Step(2083); goto B2083 end;
  B2083:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 2088;
    D.Invoke(D.Target(6),3);
    Exit;
  B2088:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2098;
    D.Invoke(D.Target(6),30);
    Exit;
  B2098:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 2103;
    D.Invoke(D.Target(6),3);
    Exit;
  B2103:
    v1 := D.Words[D.Global(10)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(Int64(v1)+2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2110, B2117, B2120, B2138;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2110: goto B2110;
      2117: goto B2117;
      2120: goto B2120;
      2138: goto B2138;
    else D.Trap('invalid continuation') end;
  B2110:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(3) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2120); goto B2120 end else begin D.Step(2117); goto B2117 end;
  B2117:
    D.Trap('TRAP 72');
    Exit;
  B2120:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(6)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := D.ExternalWord(D.Target(1),2);
    v4 := D.Words[D.Global(6)];
    if (v4<0) or (v4>1) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v2);
    D.ResultWord(800);
    D.ResultWord(300);
    D.ResultWord(v5);
    PC := 2138;
    D.Enter(23,D.Frame^);
    Exit;
  B2138:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2139;
  var v1, v2: LongInt;
  begin
    case PC of
      2139: goto B2139;
    else D.Trap('invalid continuation') end;
  B2139:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2142, B2152;
  var v1, v2: LongInt;
  begin
    case PC of
      2142: goto B2142;
      2152: goto B2152;
    else D.Trap('invalid continuation') end;
  B2142:
    v1 := D.Pool()+4;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2152;
    D.Invoke(D.Target(2),5);
    Exit;
  B2152:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2153, B2159, B2175, B2184, B2200, B2205, B2222, B2228, B2230, B2233;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2153: goto B2153;
      2159: goto B2159;
      2175: goto B2175;
      2184: goto B2184;
      2200: goto B2200;
      2205: goto B2205;
      2222: goto B2222;
      2228: goto B2228;
      2230: goto B2230;
      2233: goto B2233;
    else D.Trap('invalid continuation') end;
  B2153:
    D.Reserve(2);
    D.ResultWord(0);
    PC := 2159;
    D.Invoke(D.Target(1),1);
    Exit;
  B2159:
    v1 := D.Words[D.Global(11)];
    v2 := D.ExternalWord(D.Target(1),2);
    v3 := D.Words[D.Global(6)];
    if (v3<0) or (v3>1) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v1);
    D.ResultWord(800);
    D.ResultWord(300);
    D.ResultWord(v4);
    PC := 2175;
    D.Enter(23,D.Frame^);
    Exit;
  B2175:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(2184); goto B2184 end;
  B2184:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2184); goto B2184 end else begin D.Step(2200); goto B2200 end;
  B2200:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 63;
    begin D.Step(2205); goto B2205 end;
  B2205:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := -(1);
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(2205); goto B2205 end else begin D.Step(2222); goto B2222 end;
  B2222:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 2228;
    D.Enter(28,D.Frame^);
    Exit;
  B2228:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2233); goto B2233 end else begin D.Step(2230); goto B2230 end;
  B2230:
    D.Trap('TRAP 75');
    Exit;
  B2233:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(10)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Global(5)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2240, B2246;
  begin
    case PC of
      2240: goto B2240;
      2246: goto B2246;
    else D.Trap('invalid continuation') end;
  B2240:
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(6)] := 0;
    PC := 2246;
    D.Enter(29,D.Frame^);
    Exit;
  B2246:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    120..120: Routine15;
    131..146: Routine23;
    163..163: Routine24;
    175..253: Routine2;
    254..254: Routine16;
    277..295: Routine21;
    296..324: Routine3;
    325..346: Routine25;
    347..454: Routine4;
    455..562: Routine5;
    563..739: Routine26;
    740..999: Routine27;
    1000..1094: Routine6;
    1097..1150: Routine7;
    1151..1198: Routine8;
    1199..1408: Routine9;
    1409..1604: Routine10;
    1605..1730: Routine17;
    1742..1800: Routine18;
    1801..1859: Routine19;
    1860..1891: Routine20;
    1892..1946: Routine11;
    1947..1980: Routine12;
    1981..2010: Routine13;
    2011..2103: Routine28;
    2110..2138: Routine1;
    2139..2139: Routine22;
    2142..2152: Routine14;
    2153..2233: Routine29;
    2240..2246: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
