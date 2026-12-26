unit ExAot375_Windows;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped/Windows.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init375(var Image: TCodeModule);
procedure Run375(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init375(var Image: TCodeModule);
  const DataBytes: array[0..207] of Byte = (
    87,105,110,100,111,119,115,0,149,9,0,0,156,9,0,0,149,9,0,0,239,8,0,0,173,9,0,0,52,8,0,0,
    59,8,0,0,52,8,0,0,92,8,0,0,209,9,0,0,104,0,0,0,211,0,0,0,10,1,0,0,31,3,0,0,
    203,2,0,0,38,3,0,0,70,5,0,0,143,5,0,0,81,7,0,0,32,8,0,0,205,6,0,0,4,7,0,0,
    193,9,0,0,201,9,0,0,100,0,0,0,102,0,0,0,26,8,0,0,99,1,0,0,254,1,0,0,84,3,0,0,
    232,3,0,0,87,4,0,0,155,5,0,0,194,5,0,0,24,0,0,0,25,0,0,0,23,0,0,0,25,0,0,0,
    22,0,0,0,4,0,0,0,20,0,0,0,24,0,0,0,19,0,0,0,12,0,0,0,18,0,0,0,12,0,0,0,
    12,0,0,0,5,0,0,0,11,0,0,0,5,0,0,0);

  begin with Image do begin
    Name := 'Windows'; Path := Name+'.pas';
    Pool := 11; Procs := 25; Code := Procs;
    Multi := 8; Extra := 112;
    Globals := 35; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 395;
    Imports[1].Target := 391;
    Imports[2].Target := 392;
    Imports[3].Target := 390;
    Imports[4].Target := 393;
    Imports[5].Target := 55;
    Imports[6].Target := 0;
  end end;

procedure Run375(var PC: Integer; const D: TDirectContext);
  procedure Routine15;
  label B100;
  begin
    case PC of
      100: goto B100;
    else D.Trap('invalid continuation') end;
  B100:
    D.SaveValues();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B102;
  var v1: LongInt;
  begin
    case PC of
      102: goto B102;
    else D.Trap('invalid continuation') end;
  B102:
    v1 := D.Argument();
    D.Store(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B104, B123, B130, B209;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      104: goto B104;
      123: goto B123;
      130: goto B130;
      209: goto B209;
    else D.Trap('invalid continuation') end;
  B104:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) * (v4));
    v6 := D.Words[D.Global(3)];
    v7 := LongInt(Int64(v5) * (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+7);
    D.ResultWord(v8);
    D.ResultWord(27);
    PC := 123;
    D.Invoke(D.Target(3),1);
    Exit;
  B123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 130;
    D.Invoke(D.Target(3),1);
    Exit;
  B130:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Cardinal(v4) shl (5 and 31));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+13)] := 0;
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v11)+14)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+15)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    D.Words[D.Check(Int64(v14)+0)] := 0;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(Int64(v15)+3)];
    v17 := LongInt(Int64(v16) + (1));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+3)];
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := LongInt(Int64(v20) - (1));
    D.ForwardWords(v17,v19,v21);
    v22 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v22)+16)] := 0;
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v23)+17)] := 0;
    v24 := D.Words[D.Check(D.Frame^+7)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    D.Words[D.Check(Int64(v24)+18)] := v25;
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Token(0,15);
    D.Words[D.Check(Int64(v26)+19)] := v27;
    v28 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v28)+20)] := 2147483520;
    v29 := D.Words[D.Check(D.Frame^+7)];
    v30 := D.Token(0,16);
    D.Words[D.Check(Int64(v29)+21)] := v30;
    v31 := D.Words[D.Check(D.Frame^+7)];
    v32 := -(1);
    D.Words[D.Check(Int64(v31)+4)] := v32;
    v33 := D.Words[D.Check(D.Frame^+7)];
    v34 := D.Check(Int64(v33)+22);
    D.ResultWord(v34);
    PC := 209;
    D.Invoke(D.Target(1),18);
    Exit;
  B209:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B211, B219, B222, B228, B231, B238, B241, B243, B258, B265;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      211: goto B211;
      219: goto B219;
      222: goto B222;
      228: goto B228;
      231: goto B231;
      238: goto B238;
      241: goto B241;
      243: goto B243;
      258: goto B258;
      265: goto B265;
    else D.Trap('invalid continuation') end;
  B211:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(222); goto B222 end else begin D.Step(219); goto B219 end;
  B219:
    D.Trap('TRAP 72');
    Exit;
  B222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(231); goto B231 end else begin D.Step(228); goto B228 end;
  B228:
    D.Trap('TRAP 72');
    Exit;
  B231:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+20)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(241); goto B241 end else begin D.Step(238); goto B238 end;
  B238:
    D.Trap('TRAP 72');
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 243;
    D.Enter(7,D.Frame^);
    Exit;
  B243:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Global(3)];
    v7 := LongInt(Int64(v5) * (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (3));
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 258;
    D.Invoke(D.Target(3),2);
    Exit;
  B258:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 265;
    D.Invoke(D.Target(3),2);
    Exit;
  B265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B266, B276, B296, B300, B302, B306, B316, B320;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      266: goto B266;
      276: goto B276;
      296: goto B296;
      300: goto B300;
      302: goto B302;
      306: goto B306;
      316: goto B316;
      320: goto B320;
    else D.Trap('invalid continuation') end;
  B266:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    PC := 276;
    D.Enter(7,D.Frame^);
    Exit;
  B276:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Global(3)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) * (v10));
    v12 := D.Words[D.Global(3)];
    v13 := LongInt(Int64(v11) * (v12));
    D.Words[D.Check(D.Frame^+8)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v14);
    PC := 296;
    D.Invoke(D.Target(4),1);
    Exit;
  B296:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(306); goto B306 end else begin D.Step(300); goto B300 end;
  B300:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 302;
    D.Enter(6,D.Frame^);
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 306;
    D.Invoke(D.Target(4),4);
    Exit;
  B306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 316;
    D.Invoke(D.Target(3),3);
    Exit;
  B316:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 320;
    D.Invoke(D.Target(4),2);
    Exit;
  B320:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+13)] := 0;
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+14)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+15)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+3)];
    D.Words[D.Check(Int64(v12)+0)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.Words[D.Check(D.Frame^+6)];
    v17 := D.Words[D.Check(Int64(v16)+3)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := LongInt(Int64(v18) - (1));
    D.ForwardWords(v15,v17,v19);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B355, B363, B370, B375, B382, B389, B393, B400, B404, B409, B412, B414, B415, B453, B458, B509;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      355: goto B355;
      363: goto B363;
      370: goto B370;
      375: goto B375;
      382: goto B382;
      389: goto B389;
      393: goto B393;
      400: goto B400;
      404: goto B404;
      409: goto B409;
      412: goto B412;
      414: goto B414;
      415: goto B415;
      453: goto B453;
      458: goto B458;
      509: goto B509;
    else D.Trap('invalid continuation') end;
  B355:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(370); goto B370 end else begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(382); goto B382 end else begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(393); goto B393 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(404); goto B404 end else begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(412); goto B412 end end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(412); goto B412 end;
  B412:
    v1 := D.Argument();
    if v1=0 then begin D.Step(415); goto B415 end else begin D.Step(414); goto B414 end;
  B414:
    D.ReturnFrame();
    Exit;
  B415:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+6)];
    v14 := D.Words[D.Check(Int64(v13)+8)];
    v15 := LongInt(Int64(v11) - (v14));
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+6)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := LongInt(Int64(v15) * (v18));
    v20 := LongInt(Int64(v10) + (v19));
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := D.Words[D.Check(Int64(v22)+6)];
    v24 := D.Words[D.Check(Int64(v23)+7)];
    v25 := LongInt(Int64(v21) - (v24));
    v26 := LongInt(Int64(v20) + (v25));
    D.Words[D.Check(D.Frame^+10)] := v26;
    v27 := D.Words[D.Check(D.Frame^)];
    v28 := D.Words[D.Check(Int64(v27)+6)];
    v29 := D.Words[D.Check(Int64(v28)+2)];
    v30 := D.Words[D.Check(D.Frame^)];
    v31 := D.Words[D.Check(Int64(v30)+6)];
    v32 := D.Words[D.Check(Int64(v31)+1)];
    v33 := LongInt(Int64(v29) * (v32));
    D.Words[D.Check(D.Frame^+8)] := v33;
    v34 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v34;
    begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(509); goto B509 end else begin D.Step(458); goto B458 end;
  B458:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Global(5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v6,v9,v10);
    v11 := D.Words[D.Check(D.Frame^+11)];
    v12 := D.Words[D.Global(5)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := LongInt(Int64(v16) + (v16));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v14,v18,v19);
    v20 := D.Words[D.Check(D.Frame^+11)];
    v21 := D.Words[D.Global(5)];
    v22 := LongInt(Int64(v21) * (3));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^+10)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := LongInt(Int64(v25) * (3));
    v27 := LongInt(Int64(v24) + (v26));
    v28 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v23,v27,v28);
    v29 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Check(D.Frame^+11);
    v31 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v30)],v31);
    v32 := D.Check(D.Frame^+10);
    v33 := D.Words[D.Check(D.Frame^)];
    v34 := D.Words[D.Check(Int64(v33)+6)];
    v35 := D.Words[D.Check(Int64(v34)+2)];
    Inc(D.Words[D.Check(v32)],v35);
    begin D.Step(453); goto B453 end;
  B509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B510, B517, B524, B525, B534, B543, B544, B553, B562, B563, B571, B580, B581, B589, B598, B599, B605, B617, B627, B640, B642, B648, B660, B671, B692, B705, B714;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      510: goto B510;
      517: goto B517;
      524: goto B524;
      525: goto B525;
      534: goto B534;
      543: goto B543;
      544: goto B544;
      553: goto B553;
      562: goto B562;
      563: goto B563;
      571: goto B571;
      580: goto B580;
      581: goto B581;
      589: goto B589;
      598: goto B598;
      599: goto B599;
      605: goto B605;
      617: goto B617;
      627: goto B627;
      640: goto B640;
      642: goto B642;
      648: goto B648;
      660: goto B660;
      671: goto B671;
      692: goto B692;
      705: goto B705;
      714: goto B714;
    else D.Trap('invalid continuation') end;
  B510:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(525); goto B525 end else begin D.Step(517); goto B517 end;
  B517:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 524;
    D.Enter(18,v5);
    Exit;
  B524:
    D.ReturnFrame();
    Exit;
  B525:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(544); goto B544 end else begin D.Step(534); goto B534 end;
  B534:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 543;
    D.Enter(19,v7);
    Exit;
  B543:
    D.ReturnFrame();
    Exit;
  B544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(563); goto B563 end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 562;
    D.Enter(19,v7);
    Exit;
  B562:
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(581); goto B581 end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 580;
    D.Enter(19,v7);
    Exit;
  B580:
    D.ReturnFrame();
    Exit;
  B581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(599); goto B599 end else begin D.Step(589); goto B589 end;
  B589:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 598;
    D.Enter(19,v7);
    Exit;
  B598:
    D.ReturnFrame();
    Exit;
  B599:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(627); goto B627 end else begin D.Step(605); goto B605 end;
  B605:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 617;
    D.Enter(19,v10);
    Exit;
  B617:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(627); goto B627 end;
  B627:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+9)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(642); goto B642 end else begin D.Step(640); goto B640 end;
  B640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(642); goto B642 end;
  B642:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(660); goto B660 end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 660;
    D.Enter(19,v10);
    Exit;
  B660:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(692); goto B692 end else begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    v14 := LongInt(Int64(v11) - (v13));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+2)];
    v17 := LongInt(Int64(v14) - (v16));
    v18 := D.Words[D.Check(D.Frame^+9)];
    v19 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v17);
    D.ResultWord(v18);
    PC := 692;
    D.Enter(19,v19);
    Exit;
  B692:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(714); goto B714 end else begin D.Step(705); goto B705 end;
  B705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 714;
    D.Enter(19,v7);
    Exit;
  B714:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B715, B724, B729, B733, B734, B735, B740, B746, B751, B753, B759, B764, B772, B777, B789, B792, B794, B798;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      715: goto B715;
      724: goto B724;
      729: goto B729;
      733: goto B733;
      734: goto B734;
      735: goto B735;
      740: goto B740;
      746: goto B746;
      751: goto B751;
      753: goto B753;
      759: goto B759;
      764: goto B764;
      772: goto B772;
      777: goto B777;
      789: goto B789;
      792: goto B792;
      794: goto B794;
      798: goto B798;
    else D.Trap('invalid continuation') end;
  B715:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    D.ResultWord(v4);
    PC := 724;
    D.Invoke(D.Target(1),19);
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(734); goto B734 end else begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 733;
    D.Invoke(D.Target(1),20);
    Exit;
  B733:
    D.ReturnFrame();
    Exit;
  B734:
    PC := 735;
    D.Enter(11,D.Frame^);
    Exit;
  B735:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(746); goto B746 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(753); goto B753 end else begin D.Step(751); goto B751 end;
  B751:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(764); goto B764 end else begin D.Step(759); goto B759 end;
  B759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(777); goto B777 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 789;
    D.Enter(19,D.Frame^);
    Exit;
  B789:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(794); goto B794 end else begin D.Step(792); goto B792 end;
  B792:
    PC := 794;
    D.Enter(17,D.Frame^);
    Exit;
  B794:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 798;
    D.Invoke(D.Target(1),20);
    Exit;
  B798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B799, B805;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      799: goto B799;
      805: goto B805;
    else D.Trap('invalid continuation') end;
  B799:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 805;
    D.Enter(5,D.Frame^);
    Exit;
  B805:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B806, B811, B815, B819, B820, B825, B840, B849, B851;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      806: goto B806;
      811: goto B811;
      815: goto B815;
      819: goto B819;
      820: goto B820;
      825: goto B825;
      840: goto B840;
      849: goto B849;
      851: goto B851;
    else D.Trap('invalid continuation') end;
  B806:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    PC := 811;
    D.Invoke(D.Target(1),19);
    Exit;
  B811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(820); goto B820 end else begin D.Step(815); goto B815 end;
  B815:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 819;
    D.Invoke(D.Target(1),20);
    Exit;
  B819:
    D.ReturnFrame();
    Exit;
  B820:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(840); goto B840 end else begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+15)];
    D.Words[D.Check(Int64(v3)+15)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+15)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+15)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+14)] := v11;
    begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+13)] := 1;
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v3);
    PC := 849;
    D.Invoke(D.Target(1),20);
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 851;
    D.Enter(4,D.Frame^);
    Exit;
  B851:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B852, B860, B867, B872, B879, B886, B890, B897, B901, B906, B909, B911, B912, B944, B949, B999;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      852: goto B852;
      860: goto B860;
      867: goto B867;
      872: goto B872;
      879: goto B879;
      886: goto B886;
      890: goto B890;
      897: goto B897;
      901: goto B901;
      906: goto B906;
      909: goto B909;
      911: goto B911;
      912: goto B912;
      944: goto B944;
      949: goto B949;
      999: goto B999;
    else D.Trap('invalid continuation') end;
  B852:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(867); goto B867 end else begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(867); goto B867 end;
  B867:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(879); goto B879 end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(890); goto B890 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(901); goto B901 end else begin D.Step(897); goto B897 end;
  B897:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(909); goto B909 end end else begin D.Step(906); goto B906 end;
  B906:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(909); goto B909 end;
  B909:
    v1 := D.Argument();
    if v1=0 then begin D.Step(912); goto B912 end else begin D.Step(911); goto B911 end;
  B911:
    D.ReturnFrame();
    Exit;
  B912:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+8)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) * (v15));
    v17 := LongInt(Int64(v9) + (v16));
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := D.Words[D.Check(Int64(v19)+7)];
    v21 := LongInt(Int64(v18) - (v20));
    v22 := LongInt(Int64(v17) + (v21));
    D.Words[D.Check(D.Frame^+11)] := v22;
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Words[D.Check(Int64(v23)+2)];
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(Int64(v25)+1)];
    v27 := LongInt(Int64(v24) * (v26));
    D.Words[D.Check(D.Frame^+9)] := v27;
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+10)] := v28;
    begin D.Step(944); goto B944 end;
  B944:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(999); goto B999 end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Check(D.Frame^+12)];
    v5 := D.Words[D.Global(5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v6,v9,v10);
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Global(5)];
    v13 := LongInt(Int64(v12) + (v12));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := LongInt(Int64(v16) + (v16));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v14,v18,v19);
    v20 := D.Words[D.Check(D.Frame^+12)];
    v21 := D.Words[D.Global(5)];
    v22 := LongInt(Int64(v21) * (3));
    v23 := LongInt(Int64(v20) + (v22));
    v24 := D.Words[D.Check(D.Frame^+11)];
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := LongInt(Int64(v25) * (3));
    v27 := LongInt(Int64(v24) + (v26));
    v28 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v23,v27,v28);
    v29 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Check(D.Frame^+12);
    v31 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v30)],v31);
    v32 := D.Check(D.Frame^+11);
    v33 := D.Words[D.Check(D.Frame^+8)];
    v34 := D.Words[D.Check(Int64(v33)+2)];
    Inc(D.Words[D.Check(v32)],v34);
    begin D.Step(944); goto B944 end;
  B999:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1000, B1008, B1015, B1020, B1027, B1034, B1038, B1045, B1049, B1054, B1057, B1059, B1060, B1070, B1075, B1110;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      1000: goto B1000;
      1008: goto B1008;
      1015: goto B1015;
      1020: goto B1020;
      1027: goto B1027;
      1034: goto B1034;
      1038: goto B1038;
      1045: goto B1045;
      1049: goto B1049;
      1054: goto B1054;
      1057: goto B1057;
      1059: goto B1059;
      1060: goto B1060;
      1070: goto B1070;
      1075: goto B1075;
      1110: goto B1110;
    else D.Trap('invalid continuation') end;
  B1000:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1015); goto B1015 end else begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1015); goto B1015 end;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1049); goto B1049 end else begin D.Step(1045); goto B1045 end;
  B1045:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1057); goto B1057 end end else begin D.Step(1054); goto B1054 end;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1060); goto B1060 end else begin D.Step(1059); goto B1059 end;
  B1059:
    D.ReturnFrame();
    Exit;
  B1060:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v1) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) + (v6));
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v8;
    begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v1,v2,v3);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Global(5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Global(8)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v6,v7,v8);
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Global(5)];
    v11 := LongInt(Int64(v10) + (v10));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(8)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v12,v13,v14);
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Global(5)];
    v17 := LongInt(Int64(v16) * (3));
    v18 := LongInt(Int64(v15) + (v17));
    v19 := D.Words[D.Global(8)];
    v20 := D.Words[D.Check(D.Frame^+5)];
    D.ForwardWords(v18,v19,v20);
    v21 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v21)],1);
    v22 := D.Check(D.Frame^+10);
    v23 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v22)],v23);
    begin D.Step(1070); goto B1070 end;
  B1110:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1111, B1121, B1128, B1129, B1137, B1139, B1148, B1156, B1157, B1166, B1174, B1175, B1183, B1191, B1192, B1200, B1208, B1209, B1215, B1226, B1236, B1249, B1251, B1257, B1268, B1273, B1275, B1286, B1306, B1314, B1318, B1328, B1341, B1349;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1111: goto B1111;
      1121: goto B1121;
      1128: goto B1128;
      1129: goto B1129;
      1137: goto B1137;
      1139: goto B1139;
      1148: goto B1148;
      1156: goto B1156;
      1157: goto B1157;
      1166: goto B1166;
      1174: goto B1174;
      1175: goto B1175;
      1183: goto B1183;
      1191: goto B1191;
      1192: goto B1192;
      1200: goto B1200;
      1208: goto B1208;
      1209: goto B1209;
      1215: goto B1215;
      1226: goto B1226;
      1236: goto B1236;
      1249: goto B1249;
      1251: goto B1251;
      1257: goto B1257;
      1268: goto B1268;
      1273: goto B1273;
      1275: goto B1275;
      1286: goto B1286;
      1306: goto B1306;
      1314: goto B1314;
      1318: goto B1318;
      1328: goto B1328;
      1341: goto B1341;
      1349: goto B1349;
    else D.Trap('invalid continuation') end;
  B1111:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1128;
    D.Enter(21,v5);
    Exit;
  B1128:
    D.ReturnFrame();
    Exit;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1139); goto B1139 end else begin D.Step(1137); goto B1137 end;
  B1137:
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1148); goto B1148 end;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1156;
    D.Enter(22,v6);
    Exit;
  B1156:
    D.ReturnFrame();
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1166); goto B1166 end;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1174;
    D.Enter(22,v6);
    Exit;
  B1174:
    D.ReturnFrame();
    Exit;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(1192); goto B1192 end else begin D.Step(1183); goto B1183 end;
  B1183:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1191;
    D.Enter(22,v6);
    Exit;
  B1191:
    D.ReturnFrame();
    Exit;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(1209); goto B1209 end else begin D.Step(1200); goto B1200 end;
  B1200:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1208;
    D.Enter(22,v6);
    Exit;
  B1208:
    D.ReturnFrame();
    Exit;
  B1209:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1236); goto B1236 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 1226;
    D.Enter(22,v9);
    Exit;
  B1226:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+11)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(1251); goto B1251 end else begin D.Step(1249); goto B1249 end;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1251); goto B1251 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1273); goto B1273 end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := D.Words[D.Check(D.Frame^+11)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1268;
    D.Enter(22,v9);
    Exit;
  B1268:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1275); goto B1275 end;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(1314); goto B1314 end else begin D.Step(1286); goto B1286 end;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := LongInt(Int64(v10) - (v12));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := D.Words[D.Check(D.Frame^+11)];
    v18 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1306;
    D.Enter(22,v18);
    Exit;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(1318); goto B1318 end;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1328;
    D.Enter(20,v8);
    Exit;
  B1328:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1349); goto B1349 end else begin D.Step(1341); goto B1341 end;
  B1341:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1349;
    D.Enter(22,v6);
    Exit;
  B1349:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1350, B1355, B1360, B1364, B1365, B1366, B1371, B1374, B1379, B1383, B1393, B1410, B1416, B1418, B1422;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1350: goto B1350;
      1355: goto B1355;
      1360: goto B1360;
      1364: goto B1364;
      1365: goto B1365;
      1366: goto B1366;
      1371: goto B1371;
      1374: goto B1374;
      1379: goto B1379;
      1383: goto B1383;
      1393: goto B1393;
      1410: goto B1410;
      1416: goto B1416;
      1418: goto B1418;
      1422: goto B1422;
    else D.Trap('invalid continuation') end;
  B1350:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    PC := 1355;
    D.Invoke(D.Target(1),19);
    Exit;
  B1355:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1365); goto B1365 end else begin D.Step(1360); goto B1360 end;
  B1360:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1364;
    D.Invoke(D.Target(1),20);
    Exit;
  B1364:
    D.ReturnFrame();
    Exit;
  B1365:
    PC := 1366;
    D.Enter(11,D.Frame^);
    Exit;
  B1366:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1374); goto B1374 end else begin D.Step(1371); goto B1371 end;
  B1371:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(1374); goto B1374 end;
  B1374:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1383); goto B1383 end else begin D.Step(1379); goto B1379 end;
  B1379:
    D.Words[D.Global(2)] := 2147483520;
    begin D.Step(1393); goto B1393 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+15)];
    D.Words[D.Check(Int64(v2)+15)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+15)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+14)];
    D.Words[D.Check(Int64(v6)+14)] := v8;
    begin D.Step(1393); goto B1393 end;
  B1393:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+15)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 1410;
    D.Enter(22,D.Frame^);
    Exit;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+13)] := 0;
    v2 := D.Words[D.Global(10)];
    if v2=0 then begin D.Step(1418); goto B1418 end else begin D.Step(1416); goto B1416 end;
  B1416:
    PC := 1418;
    D.Enter(17,D.Frame^);
    Exit;
  B1418:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1422;
    D.Invoke(D.Target(1),20);
    Exit;
  B1422:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1423, B1429, B1430, B1432, B1434;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1423: goto B1423;
      1429: goto B1429;
      1430: goto B1430;
      1432: goto B1432;
      1434: goto B1434;
    else D.Trap('invalid continuation') end;
  B1423:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1429); goto B1429 end;
  B1429:
    D.ReturnFrame();
    Exit;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1432;
    D.Enter(7,D.Frame^);
    Exit;
  B1432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1434;
    D.Enter(6,D.Frame^);
    Exit;
  B1434:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1435, B1444, B1473;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1435: goto B1435;
      1444: goto B1444;
      1473: goto B1473;
    else D.Trap('invalid continuation') end;
  B1435:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1444;
    D.Invoke(D.Target(5),1);
    Exit;
  B1444:
    v1 := D.Words[D.Global(20)];
    v2 := D.Check(Int64(v1)+18);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(20)];
    v5 := D.Words[D.Check(Int64(v4)+19)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v9) + (v10));
    v12 := D.Words[D.Global(20)];
    v13 := D.Words[D.Check(Int64(v12)+19)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := LongInt(Int64(v13) - (v14));
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := LongInt(Int64(v15) - (v16));
    v18 := LongInt(Int64(v17) - (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v11);
    D.ResultWord(v18);
    PC := 1473;
    D.Invoke(D.Target(5),11);
    Exit;
  B1473:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1474, B1482, B1487, B1501, B1541, B1543, B1548, B1552, B1557, B1562, B1566, B1567, B1591, B1645, B1647, B1675, B1729, B1740;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1474: goto B1474;
      1482: goto B1482;
      1487: goto B1487;
      1501: goto B1501;
      1541: goto B1541;
      1543: goto B1543;
      1548: goto B1548;
      1552: goto B1552;
      1557: goto B1557;
      1562: goto B1562;
      1566: goto B1566;
      1567: goto B1567;
      1591: goto B1591;
      1645: goto B1645;
      1647: goto B1647;
      1675: goto B1675;
      1729: goto B1729;
      1740: goto B1740;
    else D.Trap('invalid continuation') end;
  B1474:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    PC := 1482;
    D.Invoke(D.Target(1),19);
    Exit;
  B1482:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1487); goto B1487 end;
  B1487:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(3) * (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 11;
    begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>11) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(13);
    D.BitField(False);
    v5 := D.Argument();
    v6 := D.Argument();
    v7 := D.Argument();
    D.Words[D.Check(Int64(v7)+(v6))] := v5;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(19)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    if (v11<0) or (v11>11) then D.Trap('range');
    v12 := D.Words[D.Check(Int64(v10)+(v11))];
    v13 := D.Words[D.Global(18)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    if (v14<0) or (v14>11) then D.Trap('range');
    v15 := D.Words[D.Check(Int64(v13)+(v14))];
    v16 := v12 or (v15);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(13);
    D.ResultWord(v16);
    D.BitField(True);
    v17 := D.Check(D.Frame^+8);
    v18 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v17)],v18);
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := LongInt(Int64(v19) + (1));
    D.Words[D.Check(D.Frame^+6)] := v20;
    v21 := D.Words[D.Check(D.Frame^+9)];
    v22 := Ord(v20 > v21);
    if v22=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1541); goto B1541 end;
  B1541:
    begin D.Step(1729); goto B1729 end;
  B1543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1647); goto B1647 end else begin D.Step(1548); goto B1548 end;
  B1548:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1552); goto B1552 end;
  B1552:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1557); goto B1557 end;
  B1557:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1567); goto B1567 end else begin D.Step(1562); goto B1562 end;
  B1562:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1566;
    D.Invoke(D.Target(1),20);
    Exit;
  B1566:
    D.ReturnFrame();
    Exit;
  B1567:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(3) * (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(14)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+7)] := v8;
    v9 := D.Words[D.Global(7)];
    v10 := D.Words[D.Global(5)];
    v11 := LongInt(Int64(3) * (v10));
    v12 := LongInt(Int64(v9) + (v11));
    v13 := D.Words[D.Global(4)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v13) * (v14));
    v16 := LongInt(Int64(v12) + (v15));
    D.Words[D.Check(D.Frame^+8)] := v16;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 11;
    begin D.Step(1591); goto B1591 end;
  B1591:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>11) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(v5);
    D.BitField(True);
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Global(19)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>11) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(13);
    D.BitField(False);
    v12 := D.Argument();
    v13 := D.Argument();
    v14 := D.Argument();
    D.Words[D.Check(Int64(v14)+(v13))] := v12;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Global(19)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    if (v18<0) or (v18>11) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(v18))];
    v20 := D.Words[D.Global(18)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    if (v21<0) or (v21>11) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v20)+(v21))];
    v23 := v19 or (v22);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(13);
    D.ResultWord(v23);
    D.BitField(True);
    v24 := D.Check(D.Frame^+8);
    v25 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v24)],v25);
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := LongInt(Int64(v26) + (1));
    D.Words[D.Check(D.Frame^+6)] := v27;
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := Ord(v27 > v28);
    if v29=0 then begin D.Step(1591); goto B1591 end else begin D.Step(1645); goto B1645 end;
  B1645:
    begin D.Step(1729); goto B1729 end;
  B1647:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(3) * (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(14)];
    v6 := LongInt(Int64(v5) + (11));
    v7 := D.Words[D.Global(4)];
    v8 := LongInt(Int64(v6) * (v7));
    v9 := LongInt(Int64(v4) + (v8));
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Global(5)];
    v12 := LongInt(Int64(3) * (v11));
    v13 := LongInt(Int64(v10) + (v12));
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := LongInt(Int64(v14) + (11));
    v16 := D.Words[D.Global(4)];
    v17 := LongInt(Int64(v15) * (v16));
    v18 := LongInt(Int64(v13) + (v17));
    D.Words[D.Check(D.Frame^+8)] := v18;
    D.Words[D.Check(D.Frame^+6)] := 11;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(1675); goto B1675 end;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>11) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(v5);
    D.BitField(True);
    v6 := D.Check(D.Frame^+7);
    v7 := D.Words[D.Global(4)];
    Dec(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Global(19)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    if (v9<0) or (v9>11) then D.Trap('range');
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(13);
    D.BitField(False);
    v12 := D.Argument();
    v13 := D.Argument();
    v14 := D.Argument();
    D.Words[D.Check(Int64(v14)+(v13))] := v12;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Global(19)];
    v18 := D.Words[D.Check(D.Frame^+6)];
    if (v18<0) or (v18>11) then D.Trap('range');
    v19 := D.Words[D.Check(Int64(v17)+(v18))];
    v20 := D.Words[D.Global(18)];
    v21 := D.Words[D.Check(D.Frame^+6)];
    if (v21<0) or (v21>11) then D.Trap('range');
    v22 := D.Words[D.Check(Int64(v20)+(v21))];
    v23 := v19 or (v22);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(13);
    D.ResultWord(v23);
    D.BitField(True);
    v24 := D.Check(D.Frame^+8);
    v25 := D.Words[D.Global(4)];
    Dec(D.Words[D.Check(v24)],v25);
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := LongInt(Int64(v26) - (1));
    D.Words[D.Check(D.Frame^+6)] := v27;
    v28 := D.Words[D.Check(D.Frame^+9)];
    v29 := Ord(v27 < v28);
    if v29=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1729); goto B1729 end;
  B1729:
    D.Words[D.Global(17)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    PC := 1740;
    D.Invoke(D.Target(1),20);
    Exit;
  B1740:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1741, B1747, B1751, B1765, B1788, B1791, B1795;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1741: goto B1741;
      1747: goto B1747;
      1751: goto B1751;
      1765: goto B1765;
      1788: goto B1788;
      1791: goto B1791;
      1795: goto B1795;
    else D.Trap('invalid continuation') end;
  B1741:
    D.Reserve(3);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1747;
    D.Invoke(D.Target(1),19);
    Exit;
  B1747:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1791); goto B1791 end else begin D.Step(1751); goto B1751 end;
  B1751:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(3) * (v2));
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Global(4)];
    v7 := LongInt(Int64(v5) * (v6));
    v8 := LongInt(Int64(v4) + (v7));
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 11;
    begin D.Step(1765); goto B1765 end;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(13)];
    v3 := D.Words[D.Global(19)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>11) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    D.ResultWord(v5);
    D.BitField(True);
    v6 := D.Check(D.Frame^+5);
    v7 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1788); goto B1788 end;
  B1788:
    D.Words[D.Global(17)] := 0;
    begin D.Step(1791); goto B1791 end;
  B1791:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1795;
    D.Invoke(D.Target(1),20);
    Exit;
  B1795:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1796, B1804, B1811, B1815, B1817, B1824, B1834, B1842, B1853, B1857, B1859, B1867, B1871;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1796: goto B1796;
      1804: goto B1804;
      1811: goto B1811;
      1815: goto B1815;
      1817: goto B1817;
      1824: goto B1824;
      1834: goto B1834;
      1842: goto B1842;
      1853: goto B1853;
      1857: goto B1857;
      1859: goto B1859;
      1867: goto B1867;
      1871: goto B1871;
    else D.Trap('invalid continuation') end;
  B1796:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1804;
    D.Invoke(D.Target(1),19);
    Exit;
  B1804:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1817); goto B1817 end else begin D.Step(1811); goto B1811 end;
  B1811:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1815;
    D.Invoke(D.Target(1),20);
    Exit;
  B1815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(16)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1824); goto B1824 end;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(16)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := D.Words[D.Global(15)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1842); goto B1842 end;
  B1842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Cardinal(v5) shl (5 and 31));
    v7 := D.Words[D.Global(15)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1853); goto B1853 end;
  B1853:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1857;
    D.Invoke(D.Target(1),20);
    Exit;
  B1857:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1817); goto B1817 end else begin D.Step(1867); goto B1867 end;
  B1867:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1871;
    D.Invoke(D.Target(1),20);
    Exit;
  B1871:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1873, B1884, B1889, B1897, B1898, B1899, B1902, B1911, B1914, B1917, B1920, B1924, B1926, B1930, B1935, B1945, B1954, B1959, B1961, B1968, B1972, B1978, B1981, B1989, B1994, B1998, B1999, B2005, B2010, B2021, B2028, B2038, B2041, B2046, B2056, B2059, B2063, B2065, B2072;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1873: goto B1873;
      1884: goto B1884;
      1889: goto B1889;
      1897: goto B1897;
      1898: goto B1898;
      1899: goto B1899;
      1902: goto B1902;
      1911: goto B1911;
      1914: goto B1914;
      1917: goto B1917;
      1920: goto B1920;
      1924: goto B1924;
      1926: goto B1926;
      1930: goto B1930;
      1935: goto B1935;
      1945: goto B1945;
      1954: goto B1954;
      1959: goto B1959;
      1961: goto B1961;
      1968: goto B1968;
      1972: goto B1972;
      1978: goto B1978;
      1981: goto B1981;
      1989: goto B1989;
      1994: goto B1994;
      1998: goto B1998;
      1999: goto B1999;
      2005: goto B2005;
      2010: goto B2010;
      2021: goto B2021;
      2028: goto B2028;
      2038: goto B2038;
      2041: goto B2041;
      2046: goto B2046;
      2056: goto B2056;
      2059: goto B2059;
      2063: goto B2063;
      2065: goto B2065;
      2072: goto B2072;
    else D.Trap('invalid continuation') end;
  B1873:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1889); goto B1889 end else begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1889;
    D.Invoke(D.Target(1),15);
    Exit;
  B1889:
    D.Words[D.Global(21)] := 0;
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1897;
    D.Enter(24,D.Frame^);
    Exit;
  B1897:
    PC := 1898;
    D.Enter(12,D.Frame^);
    Exit;
  B1898:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1899); goto B1899 end;
  B1899:
    PC := 1902;
    D.Invoke(D.Target(7),4);
    Exit;
  B1902:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1911;
    D.Invoke(D.Target(7),2);
    Exit;
  B1911:
    PC := 1914;
    D.Invoke(D.Target(7),3);
    Exit;
  B1914:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1924); goto B1924 end end else begin D.Step(1917); goto B1917 end;
  B1917:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1924); goto B1924 end end else begin D.Step(1920); goto B1920 end;
  B1920:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2038); goto B2038 end else begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1930;
    D.Invoke(D.Target(1),19);
    Exit;
  B1930:
    v1 := D.ExternalWord(D.Target(7),2);
    if v1=0 then begin D.Step(1945); goto B1945 end else begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Global(15);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(16);
    v4 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v3)],v4);
    begin D.Step(1954); goto B1954 end;
  B1945:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(490) - (v2));
    D.Words[D.Global(16)] := v3;
    begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1961); goto B1961 end else begin D.Step(1959); goto B1959 end;
  B1959:
    D.Words[D.Global(15)] := 0;
    begin D.Step(1961); goto B1961 end;
  B1961:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 479);
    if v2=0 then begin D.Step(1972); goto B1972 end else begin D.Step(1968); goto B1968 end;
  B1968:
    D.Words[D.Global(15)] := 479;
    begin D.Step(1972); goto B1972 end;
  B1972:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1981); goto B1981 end else begin D.Step(1978); goto B1978 end;
  B1978:
    D.Words[D.Global(16)] := 0;
    begin D.Step(1981); goto B1981 end;
  B1981:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1994); goto B1994 end else begin D.Step(1989); goto B1989 end;
  B1989:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(16)] := v2;
    begin D.Step(1994); goto B1994 end;
  B1994:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1998;
    D.Invoke(D.Target(1),20);
    Exit;
  B1998:
    PC := 1999;
    D.Enter(12,D.Frame^);
    Exit;
  B1999:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2021); goto B2021 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2021); goto B2021 end else begin D.Step(2010); goto B2010 end;
  B2010:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(1);
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2021;
    D.IndirectCall();
    Exit;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2038); goto B2038 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 2038;
    D.IndirectCall();
    Exit;
  B2038:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2065); goto B2065 end else begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2065); goto B2065 end else begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+19)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(15)];
    v5 := D.Words[D.Global(16)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2056;
    D.IndirectCall();
    Exit;
  B2056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2059;
    D.Enter(12,D.Frame^);
    Exit;
  B2059:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(2065); goto B2065 end else begin D.Step(2063); goto B2063 end;
  B2063:
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(2065); goto B2065 end;
  B2065:
    D.Words[D.Global(10)] := 1;
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2072;
    D.Enter(24,D.Frame^);
    Exit;
  B2072:
    begin D.Step(1899); goto B1899 end;
  end;
  procedure Routine17;
  label B2074, B2079;
  var v1, v2: LongInt;
  begin
    case PC of
      2074: goto B2074;
      2079: goto B2079;
    else D.Trap('invalid continuation') end;
  B2074:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2079;
    D.Enter(24,D.Frame^);
    Exit;
  B2079:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2080, B2097, B2100, B2105, B2107, B2121, B2138, B2140, B2141, B2145, B2146, B2151, B2152, B2180, B2182, B2187, B2195, B2198, B2201, B2205, B2207, B2211, B2216, B2226, B2235, B2240, B2242, B2249, B2253, B2259, B2262, B2270, B2275, B2279, B2287, B2290, B2298, B2301, B2306, B2321, B2323, B2328, B2343, B2346, B2349, B2353, B2355, B2359, B2364, B2374, B2383, B2388, B2390, B2397, B2401, B2407, B2410, B2418, B2423, B2427, B2431, B2434, B2436, B2444, B2450, B2453, B2458, B2460, B2475, B2477, B2492, B2494;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2080: goto B2080;
      2097: goto B2097;
      2100: goto B2100;
      2105: goto B2105;
      2107: goto B2107;
      2121: goto B2121;
      2138: goto B2138;
      2140: goto B2140;
      2141: goto B2141;
      2145: goto B2145;
      2146: goto B2146;
      2151: goto B2151;
      2152: goto B2152;
      2180: goto B2180;
      2182: goto B2182;
      2187: goto B2187;
      2195: goto B2195;
      2198: goto B2198;
      2201: goto B2201;
      2205: goto B2205;
      2207: goto B2207;
      2211: goto B2211;
      2216: goto B2216;
      2226: goto B2226;
      2235: goto B2235;
      2240: goto B2240;
      2242: goto B2242;
      2249: goto B2249;
      2253: goto B2253;
      2259: goto B2259;
      2262: goto B2262;
      2270: goto B2270;
      2275: goto B2275;
      2279: goto B2279;
      2287: goto B2287;
      2290: goto B2290;
      2298: goto B2298;
      2301: goto B2301;
      2306: goto B2306;
      2321: goto B2321;
      2323: goto B2323;
      2328: goto B2328;
      2343: goto B2343;
      2346: goto B2346;
      2349: goto B2349;
      2353: goto B2353;
      2355: goto B2355;
      2359: goto B2359;
      2364: goto B2364;
      2374: goto B2374;
      2383: goto B2383;
      2388: goto B2388;
      2390: goto B2390;
      2397: goto B2397;
      2401: goto B2401;
      2407: goto B2407;
      2410: goto B2410;
      2418: goto B2418;
      2423: goto B2423;
      2427: goto B2427;
      2431: goto B2431;
      2434: goto B2434;
      2436: goto B2436;
      2444: goto B2444;
      2450: goto B2450;
      2453: goto B2453;
      2458: goto B2458;
      2460: goto B2460;
      2475: goto B2475;
      2477: goto B2477;
      2492: goto B2492;
      2494: goto B2494;
    else D.Trap('invalid continuation') end;
  B2080:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Pool()+7;
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2145); goto B2145 end else begin D.Step(2097); goto B2097 end;
  B2097:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2100:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2105;
    D.Enter(24,D.Frame^);
    Exit;
  B2105:
    begin D.Step(2146); goto B2146 end;
  B2107:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := D.Words[D.Global(15)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := D.Words[D.Global(16)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Words[D.Check(D.Frame^+12)] := v9;
    PC := 2121;
    D.Enter(11,D.Frame^);
    Exit;
  B2121:
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2138;
    D.Enter(23,D.Frame^);
    Exit;
  B2138:
    begin D.Step(2146); goto B2146 end;
  B2140:
    PC := 2141;
    D.Enter(11,D.Frame^);
    Exit;
  B2141:
    D.Words[D.Global(10)] := 0;
    begin D.Step(2146); goto B2146 end;
  B2145:
    v1 := D.Argument();
    begin D.Step(2146); goto B2146 end;
  B2146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2182); goto B2182 end else begin D.Step(2151); goto B2151 end;
  B2151:
    PC := 2152;
    D.Enter(11,D.Frame^);
    Exit;
  B2152:
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(15)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Global(16)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(Int64(v9)+7)];
    v11 := LongInt(Cardinal(v10) shl (5 and 31));
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Global(15)];
    v15 := D.Words[D.Check(D.Frame^+11)];
    v16 := LongInt(Int64(v14) + (v15));
    v17 := D.Words[D.Global(16)];
    v18 := D.Words[D.Check(D.Frame^+12)];
    v19 := LongInt(Int64(v17) + (v18));
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v16);
    D.ResultWord(v19);
    PC := 2180;
    D.Enter(23,D.Frame^);
    Exit;
  B2180:
    begin D.Step(2287); goto B2287 end;
  B2182:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(2287); goto B2287 end else begin D.Step(2187); goto B2187 end;
  B2187:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2195;
    D.Invoke(D.Target(7),2);
    Exit;
  B2195:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2205); goto B2205 end end else begin D.Step(2198); goto B2198 end;
  B2198:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2205); goto B2205 end end else begin D.Step(2201); goto B2201 end;
  B2201:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2205); goto B2205 end;
  B2205:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2279); goto B2279 end else begin D.Step(2207); goto B2207 end;
  B2207:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2211;
    D.Invoke(D.Target(1),19);
    Exit;
  B2211:
    v1 := D.ExternalWord(D.Target(7),2);
    if v1=0 then begin D.Step(2226); goto B2226 end else begin D.Step(2216); goto B2216 end;
  B2216:
    v1 := D.Global(15);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(16);
    v4 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v3)],v4);
    begin D.Step(2235); goto B2235 end;
  B2226:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(490) - (v2));
    D.Words[D.Global(16)] := v3;
    begin D.Step(2235); goto B2235 end;
  B2235:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2240); goto B2240 end;
  B2240:
    D.Words[D.Global(15)] := 0;
    begin D.Step(2242); goto B2242 end;
  B2242:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 479);
    if v2=0 then begin D.Step(2253); goto B2253 end else begin D.Step(2249); goto B2249 end;
  B2249:
    D.Words[D.Global(15)] := 479;
    begin D.Step(2253); goto B2253 end;
  B2253:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2262); goto B2262 end else begin D.Step(2259); goto B2259 end;
  B2259:
    D.Words[D.Global(16)] := 0;
    begin D.Step(2262); goto B2262 end;
  B2262:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2275); goto B2275 end else begin D.Step(2270); goto B2270 end;
  B2270:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(16)] := v2;
    begin D.Step(2275); goto B2275 end;
  B2275:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2279;
    D.Invoke(D.Target(1),20);
    Exit;
  B2279:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B2287:
    PC := 2290;
    D.Invoke(D.Target(7),4);
    Exit;
  B2290:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2298;
    D.Invoke(D.Target(7),2);
    Exit;
  B2298:
    PC := 2301;
    D.Invoke(D.Target(7),3);
    Exit;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2323); goto B2323 end else begin D.Step(2306); goto B2306 end;
  B2306:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2321;
    D.Enter(23,D.Frame^);
    Exit;
  B2321:
    begin D.Step(2343); goto B2343 end;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2343); goto B2343 end else begin D.Step(2328); goto B2328 end;
  B2328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Global(16)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := LongInt(Int64(v9) + (v10));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2343;
    D.Enter(23,D.Frame^);
    Exit;
  B2343:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2353); goto B2353 end end else begin D.Step(2346); goto B2346 end;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2353); goto B2353 end end else begin D.Step(2349); goto B2349 end;
  B2349:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2353); goto B2353 end;
  B2353:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2427); goto B2427 end else begin D.Step(2355); goto B2355 end;
  B2355:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2359;
    D.Invoke(D.Target(1),19);
    Exit;
  B2359:
    v1 := D.ExternalWord(D.Target(7),2);
    if v1=0 then begin D.Step(2374); goto B2374 end else begin D.Step(2364); goto B2364 end;
  B2364:
    v1 := D.Global(15);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(16);
    v4 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v3)],v4);
    begin D.Step(2383); goto B2383 end;
  B2374:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(490) - (v2));
    D.Words[D.Global(16)] := v3;
    begin D.Step(2383); goto B2383 end;
  B2383:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2390); goto B2390 end else begin D.Step(2388); goto B2388 end;
  B2388:
    D.Words[D.Global(15)] := 0;
    begin D.Step(2390); goto B2390 end;
  B2390:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 479);
    if v2=0 then begin D.Step(2401); goto B2401 end else begin D.Step(2397); goto B2397 end;
  B2397:
    D.Words[D.Global(15)] := 479;
    begin D.Step(2401); goto B2401 end;
  B2401:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2410); goto B2410 end else begin D.Step(2407); goto B2407 end;
  B2407:
    D.Words[D.Global(16)] := 0;
    begin D.Step(2410); goto B2410 end;
  B2410:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2423); goto B2423 end else begin D.Step(2418); goto B2418 end;
  B2418:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(16)] := v2;
    begin D.Step(2423); goto B2423 end;
  B2423:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2427;
    D.Invoke(D.Target(1),20);
    Exit;
  B2427:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2434); goto B2434 end end else begin D.Step(2431); goto B2431 end;
  B2431:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(12) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2434); goto B2434 end;
  B2434:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2436); goto B2436 end;
  B2436:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B2444:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2494); goto B2494 end else begin D.Step(2450); goto B2450 end;
  B2450:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2453:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2458;
    D.Enter(24,D.Frame^);
    Exit;
  B2458:
    begin D.Step(2287); goto B2287 end;
  B2460:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(16)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Cardinal(v8) shl (5 and 31));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+1)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 2475;
    D.Enter(23,D.Frame^);
    Exit;
  B2475:
    begin D.Step(2287); goto B2287 end;
  B2477:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Global(16)];
    v10 := D.Words[D.Check(D.Frame^+12)];
    v11 := LongInt(Int64(v9) + (v10));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 2492;
    D.Enter(23,D.Frame^);
    Exit;
  B2492:
    begin D.Step(2287); goto B2287 end;
  B2494:
    v1 := D.Argument();
    begin D.Step(2287); goto B2287 end;
  end;
  procedure Routine13;
  label B2497, B2504;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2497: goto B2497;
      2504: goto B2504;
    else D.Trap('invalid continuation') end;
  B2497:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    PC := 2504;
    D.Invoke(D.Target(1),19);
    Exit;
  B2504:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2505, B2512;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2505: goto B2505;
      2512: goto B2512;
    else D.Trap('invalid continuation') end;
  B2505:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    PC := 2512;
    D.Invoke(D.Target(1),20);
    Exit;
  B2512:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2513, B2525, B2529, B2533, B2557, B2588, B2594, B2608, B2620, B2623, B2707, B2738;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2513: goto B2513;
      2525: goto B2525;
      2529: goto B2529;
      2533: goto B2533;
      2557: goto B2557;
      2588: goto B2588;
      2594: goto B2594;
      2608: goto B2608;
      2620: goto B2620;
      2623: goto B2623;
      2707: goto B2707;
      2738: goto B2738;
    else D.Trap('invalid continuation') end;
  B2513:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(21)] := 1;
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2525;
    D.Invoke(D.Target(1),11);
    Exit;
  B2525:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2529;
    D.Invoke(D.Target(1),18);
    Exit;
  B2529:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 2533;
    D.Invoke(D.Target(1),18);
    Exit;
  B2533:
    D.Words[D.Global(3)] := 4;
    D.Words[D.Global(4)] := 16;
    D.Words[D.Global(5)] := 8192;
    D.Words[D.Global(6)] := 360;
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(26)] := 3;
    begin D.Step(2557); goto B2557 end;
  B2557:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(25)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    v4 := D.ExternalWord(D.Target(5),2);
    v5 := D.Words[D.Global(25)];
    if (v5<0) or (v5>3) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*6);
    D.ForwardWords(v3,v6,6);
    v7 := D.Words[D.Global(25)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Global(25)] := v8;
    v9 := D.Words[D.Global(26)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(2557); goto B2557 end else begin D.Step(2588); goto B2588 end;
  B2588:
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(26)] := 3;
    begin D.Step(2594); goto B2594 end;
  B2594:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(25)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2608;
    D.Invoke(D.Target(5),4);
    Exit;
  B2608:
    v1 := D.Words[D.Global(25)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(25)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2594); goto B2594 end else begin D.Step(2620); goto B2620 end;
  B2620:
    PC := 2623;
    D.Invoke(D.Target(5),26);
    Exit;
  B2623:
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v2)+1)] := 6;
    v3 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v3)+2)] := 30;
    v4 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v4)+3)] := 124;
    v5 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v5)+4)] := 508;
    v6 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v6)+5)] := 248;
    v7 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v7)+6)] := 504;
    v8 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v8)+7)] := 1008;
    v9 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v9)+8)] := 2000;
    v10 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v10)+9)] := 3968;
    v11 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v11)+10)] := 1792;
    v12 := D.Words[D.Global(18)];
    D.Words[D.Check(Int64(v12)+11)] := 512;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(26)] := 24;
    begin D.Step(2707); goto B2707 end;
  B2707:
    v1 := D.Words[D.Global(23)];
    v2 := D.Words[D.Global(25)];
    if (v2<0) or (v2>24) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Global(24)];
    v4 := D.Words[D.Global(25)];
    if (v4<0) or (v4>24) then D.Trap('range');
    v5 := -(1);
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    v6 := D.Words[D.Global(25)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Global(25)] := v7;
    v8 := D.Words[D.Global(26)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(2707); goto B2707 end else begin D.Step(2738); goto B2738 end;
  B2738:
    v1 := D.Words[D.Global(23)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(24)];
    D.Words[D.Global(9)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    100..100: Routine15;
    102..102: Routine16;
    104..209: Routine1;
    211..265: Routine2;
    266..320: Routine3;
    355..509: Routine18;
    510..714: Routine19;
    715..798: Routine5;
    799..805: Routine4;
    806..851: Routine6;
    852..999: Routine20;
    1000..1110: Routine21;
    1111..1349: Routine22;
    1350..1422: Routine7;
    1423..1434: Routine8;
    1435..1473: Routine23;
    1474..1740: Routine24;
    1741..1795: Routine11;
    1796..1871: Routine12;
    1873..2072: Routine9;
    2074..2079: Routine17;
    2080..2494: Routine10;
    2497..2504: Routine13;
    2505..2512: Routine14;
    2513..2738: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
