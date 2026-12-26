unit ExAot407_Windows;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/Windows.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init407(var Image: TCodeModule);
procedure Run407(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init407(var Image: TCodeModule);
  const DataBytes: array[0..255] of Byte = (
    87,105,110,100,111,119,115,0,240,197,210,197,208,207,204,206,197,206,193,32,196,201,206,193,205,201,222,197,211,203,193,209,
    32,208,193,205,209,212,216,44,32,207,222,197,206,216,32,214,193,204,216,46,46,46,0,0,142,9,0,0,149,9,0,0,
    142,9,0,0,232,8,0,0,166,9,0,0,45,8,0,0,52,8,0,0,45,8,0,0,85,8,0,0,202,9,0,0,
    104,0,0,0,211,0,0,0,10,1,0,0,24,3,0,0,196,2,0,0,31,3,0,0,63,5,0,0,136,5,0,0,
    74,7,0,0,25,8,0,0,198,6,0,0,253,6,0,0,186,9,0,0,194,9,0,0,100,0,0,0,102,0,0,0,
    19,8,0,0,92,1,0,0,247,1,0,0,77,3,0,0,225,3,0,0,80,4,0,0,148,5,0,0,187,5,0,0,
    24,0,0,0,25,0,0,0,23,0,0,0,25,0,0,0,22,0,0,0,4,0,0,0,20,0,0,0,24,0,0,0,
    19,0,0,0,12,0,0,0,18,0,0,0,12,0,0,0,12,0,0,0,5,0,0,0,11,0,0,0,5,0,0,0);

  begin with Image do begin
    Name := 'Windows'; Path := Name+'.pas';
    Pool := 23; Procs := 25; Code := Procs;
    Multi := 8; Extra := 112;
    Globals := 35; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 416;
    Imports[1].Target := 405;
    Imports[2].Target := 406;
    Imports[3].Target := 403;
    Imports[4].Target := 408;
    Imports[5].Target := 55;
    Imports[6].Target := 0;
  end end;

procedure Run407(var PC: Integer; const D: TDirectContext);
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
    D.Invoke(D.Target(3),4);
    Exit;
  B123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 130;
    D.Invoke(D.Target(3),4);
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
    D.Invoke(D.Target(3),5);
    Exit;
  B258:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 265;
    D.Invoke(D.Target(3),5);
    Exit;
  B265:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B266, B273, B295, B298, B300, B312, B313;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      266: goto B266;
      273: goto B273;
      295: goto B295;
      298: goto B298;
      300: goto B300;
      312: goto B312;
      313: goto B313;
    else D.Trap('invalid continuation') end;
  B266:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 273;
    D.Enter(7,D.Frame^);
    Exit;
  B273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) * (v4));
    v6 := D.Words[D.Global(3)];
    v7 := LongInt(Int64(v5) * (v6));
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) * (v9));
    v11 := D.Words[D.Global(3)];
    v12 := LongInt(Int64(v10) * (v11));
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := LongInt(Int64(v13) + (3));
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v16);
    PC := 295;
    D.Invoke(D.Target(3),6);
    Exit;
  B295:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(313); goto B313 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 300;
    D.Enter(6,D.Frame^);
    Exit;
  B300:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Pool()+2;
    D.ForwardWords(v1,v2,12);
    D.ResultWord(3);
    PC := 312;
    D.Invoke(D.Target(4),4);
    Exit;
  B312:
    D.ReturnFrame();
    Exit;
  B313:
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
  label B348, B356, B363, B368, B375, B382, B386, B393, B397, B402, B405, B407, B408, B446, B451, B502;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35: LongInt;
  begin
    case PC of
      348: goto B348;
      356: goto B356;
      363: goto B363;
      368: goto B368;
      375: goto B375;
      382: goto B382;
      386: goto B386;
      393: goto B393;
      397: goto B397;
      402: goto B402;
      405: goto B405;
      407: goto B407;
      408: goto B408;
      446: goto B446;
      451: goto B451;
      502: goto B502;
    else D.Trap('invalid continuation') end;
  B348:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(363); goto B363 end else begin D.Step(356); goto B356 end;
  B356:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(375); goto B375 end else begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(386); goto B386 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(397); goto B397 end else begin D.Step(393); goto B393 end;
  B393:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(397); goto B397 end;
  B397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(405); goto B405 end end else begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(405); goto B405 end;
  B405:
    v1 := D.Argument();
    if v1=0 then begin D.Step(408); goto B408 end else begin D.Step(407); goto B407 end;
  B407:
    D.ReturnFrame();
    Exit;
  B408:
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
    begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(502); goto B502 end else begin D.Step(451); goto B451 end;
  B451:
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
    begin D.Step(446); goto B446 end;
  B502:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B503, B510, B517, B518, B527, B536, B537, B546, B555, B556, B564, B573, B574, B582, B591, B592, B598, B610, B620, B633, B635, B641, B653, B664, B685, B698, B707;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      503: goto B503;
      510: goto B510;
      517: goto B517;
      518: goto B518;
      527: goto B527;
      536: goto B536;
      537: goto B537;
      546: goto B546;
      555: goto B555;
      556: goto B556;
      564: goto B564;
      573: goto B573;
      574: goto B574;
      582: goto B582;
      591: goto B591;
      592: goto B592;
      598: goto B598;
      610: goto B610;
      620: goto B620;
      633: goto B633;
      635: goto B635;
      641: goto B641;
      653: goto B653;
      664: goto B664;
      685: goto B685;
      698: goto B698;
      707: goto B707;
    else D.Trap('invalid continuation') end;
  B503:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(518); goto B518 end else begin D.Step(510); goto B510 end;
  B510:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 517;
    D.Enter(18,v5);
    Exit;
  B517:
    D.ReturnFrame();
    Exit;
  B518:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(537); goto B537 end else begin D.Step(527); goto B527 end;
  B527:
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
    PC := 536;
    D.Enter(19,v7);
    Exit;
  B536:
    D.ReturnFrame();
    Exit;
  B537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(556); goto B556 end else begin D.Step(546); goto B546 end;
  B546:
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
    PC := 555;
    D.Enter(19,v7);
    Exit;
  B555:
    D.ReturnFrame();
    Exit;
  B556:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(574); goto B574 end else begin D.Step(564); goto B564 end;
  B564:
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
    PC := 573;
    D.Enter(19,v7);
    Exit;
  B573:
    D.ReturnFrame();
    Exit;
  B574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(592); goto B592 end else begin D.Step(582); goto B582 end;
  B582:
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
    PC := 591;
    D.Enter(19,v7);
    Exit;
  B591:
    D.ReturnFrame();
    Exit;
  B592:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(620); goto B620 end else begin D.Step(598); goto B598 end;
  B598:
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
    PC := 610;
    D.Enter(19,v10);
    Exit;
  B610:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(620); goto B620 end;
  B620:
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
    if v9=0 then begin D.Step(635); goto B635 end else begin D.Step(633); goto B633 end;
  B633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(635); goto B635 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(653); goto B653 end else begin D.Step(641); goto B641 end;
  B641:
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
    PC := 653;
    D.Enter(19,v10);
    Exit;
  B653:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(685); goto B685 end else begin D.Step(664); goto B664 end;
  B664:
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
    PC := 685;
    D.Enter(19,v19);
    Exit;
  B685:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(D.Frame^+9)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(707); goto B707 end else begin D.Step(698); goto B698 end;
  B698:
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
    PC := 707;
    D.Enter(19,v7);
    Exit;
  B707:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B708, B717, B722, B726, B727, B728, B733, B739, B744, B746, B752, B757, B765, B770, B782, B785, B787, B791;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      708: goto B708;
      717: goto B717;
      722: goto B722;
      726: goto B726;
      727: goto B727;
      728: goto B728;
      733: goto B733;
      739: goto B739;
      744: goto B744;
      746: goto B746;
      752: goto B752;
      757: goto B757;
      765: goto B765;
      770: goto B770;
      782: goto B782;
      785: goto B785;
      787: goto B787;
      791: goto B791;
    else D.Trap('invalid continuation') end;
  B708:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(11)];
    D.ResultWord(v4);
    PC := 717;
    D.Invoke(D.Target(1),19);
    Exit;
  B717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(727); goto B727 end else begin D.Step(722); goto B722 end;
  B722:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 726;
    D.Invoke(D.Target(1),20);
    Exit;
  B726:
    D.ReturnFrame();
    Exit;
  B727:
    PC := 728;
    D.Enter(11,D.Frame^);
    Exit;
  B728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(739); goto B739 end else begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(739); goto B739 end;
  B739:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(746); goto B746 end else begin D.Step(744); goto B744 end;
  B744:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(746); goto B746 end;
  B746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(757); goto B757 end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v3 > v5);
    if v6=0 then begin D.Step(770); goto B770 end else begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    begin D.Step(770); goto B770 end;
  B770:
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
    PC := 782;
    D.Enter(19,D.Frame^);
    Exit;
  B782:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(787); goto B787 end else begin D.Step(785); goto B785 end;
  B785:
    PC := 787;
    D.Enter(17,D.Frame^);
    Exit;
  B787:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 791;
    D.Invoke(D.Target(1),20);
    Exit;
  B791:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B792, B798;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      792: goto B792;
      798: goto B798;
    else D.Trap('invalid continuation') end;
  B792:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 798;
    D.Enter(5,D.Frame^);
    Exit;
  B798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B799, B804, B808, B812, B813, B818, B833, B842, B844;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      799: goto B799;
      804: goto B804;
      808: goto B808;
      812: goto B812;
      813: goto B813;
      818: goto B818;
      833: goto B833;
      842: goto B842;
      844: goto B844;
    else D.Trap('invalid continuation') end;
  B799:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    PC := 804;
    D.Invoke(D.Target(1),19);
    Exit;
  B804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    if v2=0 then begin D.Step(813); goto B813 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 812;
    D.Invoke(D.Target(1),20);
    Exit;
  B812:
    D.ReturnFrame();
    Exit;
  B813:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(833); goto B833 end else begin D.Step(818); goto B818 end;
  B818:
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
    begin D.Step(833); goto B833 end;
  B833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+13)] := 1;
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v3);
    PC := 842;
    D.Invoke(D.Target(1),20);
    Exit;
  B842:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 844;
    D.Enter(4,D.Frame^);
    Exit;
  B844:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B845, B853, B860, B865, B872, B879, B883, B890, B894, B899, B902, B904, B905, B937, B942, B992;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34: LongInt;
  begin
    case PC of
      845: goto B845;
      853: goto B853;
      860: goto B860;
      865: goto B865;
      872: goto B872;
      879: goto B879;
      883: goto B883;
      890: goto B890;
      894: goto B894;
      899: goto B899;
      902: goto B902;
      904: goto B904;
      905: goto B905;
      937: goto B937;
      942: goto B942;
      992: goto B992;
    else D.Trap('invalid continuation') end;
  B845:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(860); goto B860 end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(872); goto B872 end else begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(883); goto B883 end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(883); goto B883 end;
  B883:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(894); goto B894 end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(894); goto B894 end;
  B894:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(902); goto B902 end end else begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Argument();
    if v1=0 then begin D.Step(905); goto B905 end else begin D.Step(904); goto B904 end;
  B904:
    D.ReturnFrame();
    Exit;
  B905:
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
    begin D.Step(937); goto B937 end;
  B937:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(992); goto B992 end else begin D.Step(942); goto B942 end;
  B942:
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
    begin D.Step(937); goto B937 end;
  B992:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B993, B1001, B1008, B1013, B1020, B1027, B1031, B1038, B1042, B1047, B1050, B1052, B1053, B1063, B1068, B1103;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      993: goto B993;
      1001: goto B1001;
      1008: goto B1008;
      1013: goto B1013;
      1020: goto B1020;
      1027: goto B1027;
      1031: goto B1031;
      1038: goto B1038;
      1042: goto B1042;
      1047: goto B1047;
      1050: goto B1050;
      1052: goto B1052;
      1053: goto B1053;
      1063: goto B1063;
      1068: goto B1068;
      1103: goto B1103;
    else D.Trap('invalid continuation') end;
  B993:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1008); goto B1008 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1020); goto B1020 end else begin D.Step(1013); goto B1013 end;
  B1013:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := -(v2);
    Dec(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(4)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1031); goto B1031 end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(1031); goto B1031 end;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1050); goto B1050 end end else begin D.Step(1047); goto B1047 end;
  B1047:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 0);
    D.ResultWord(v2);
    begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1052); goto B1052 end;
  B1052:
    D.ReturnFrame();
    Exit;
  B1053:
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
    begin D.Step(1063); goto B1063 end;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1103); goto B1103 end else begin D.Step(1068); goto B1068 end;
  B1068:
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
    begin D.Step(1063); goto B1063 end;
  B1103:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1104, B1114, B1121, B1122, B1130, B1132, B1141, B1149, B1150, B1159, B1167, B1168, B1176, B1184, B1185, B1193, B1201, B1202, B1208, B1219, B1229, B1242, B1244, B1250, B1261, B1266, B1268, B1279, B1299, B1307, B1311, B1321, B1334, B1342;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1104: goto B1104;
      1114: goto B1114;
      1121: goto B1121;
      1122: goto B1122;
      1130: goto B1130;
      1132: goto B1132;
      1141: goto B1141;
      1149: goto B1149;
      1150: goto B1150;
      1159: goto B1159;
      1167: goto B1167;
      1168: goto B1168;
      1176: goto B1176;
      1184: goto B1184;
      1185: goto B1185;
      1193: goto B1193;
      1201: goto B1201;
      1202: goto B1202;
      1208: goto B1208;
      1219: goto B1219;
      1229: goto B1229;
      1242: goto B1242;
      1244: goto B1244;
      1250: goto B1250;
      1261: goto B1261;
      1266: goto B1266;
      1268: goto B1268;
      1279: goto B1279;
      1299: goto B1299;
      1307: goto B1307;
      1311: goto B1311;
      1321: goto B1321;
      1334: goto B1334;
      1342: goto B1342;
    else D.Trap('invalid continuation') end;
  B1104:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1122); goto B1122 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1121;
    D.Enter(21,v5);
    Exit;
  B1121:
    D.ReturnFrame();
    Exit;
  B1122:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1130); goto B1130 end;
  B1130:
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    begin D.Step(1132); goto B1132 end;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(1150); goto B1150 end else begin D.Step(1141); goto B1141 end;
  B1141:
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
    PC := 1149;
    D.Enter(22,v6);
    Exit;
  B1149:
    D.ReturnFrame();
    Exit;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := Ord(v1 >= v6);
    if v7=0 then begin D.Step(1168); goto B1168 end else begin D.Step(1159); goto B1159 end;
  B1159:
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
    PC := 1167;
    D.Enter(22,v6);
    Exit;
  B1167:
    D.ReturnFrame();
    Exit;
  B1168:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1176); goto B1176 end;
  B1176:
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
    PC := 1184;
    D.Enter(22,v6);
    Exit;
  B1184:
    D.ReturnFrame();
    Exit;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1193); goto B1193 end;
  B1193:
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
    PC := 1201;
    D.Enter(22,v6);
    Exit;
  B1201:
    D.ReturnFrame();
    Exit;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1229); goto B1229 end else begin D.Step(1208); goto B1208 end;
  B1208:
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
    PC := 1219;
    D.Enter(22,v9);
    Exit;
  B1219:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) - (v4));
    Dec(D.Words[D.Check(v1)],v5);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    begin D.Step(1229); goto B1229 end;
  B1229:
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
    if v9=0 then begin D.Step(1244); goto B1244 end else begin D.Step(1242); goto B1242 end;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(1244); goto B1244 end;
  B1244:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(1266); goto B1266 end else begin D.Step(1250); goto B1250 end;
  B1250:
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
    PC := 1261;
    D.Enter(22,v9);
    Exit;
  B1261:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1268); goto B1268 end;
  B1266:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1268); goto B1268 end;
  B1268:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := Ord(v3 > v8);
    if v9=0 then begin D.Step(1307); goto B1307 end else begin D.Step(1279); goto B1279 end;
  B1279:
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
    PC := 1299;
    D.Enter(22,v18);
    Exit;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(D.Frame^+10)] := v5;
    begin D.Step(1311); goto B1311 end;
  B1307:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1311); goto B1311 end;
  B1311:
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
    PC := 1321;
    D.Enter(20,v8);
    Exit;
  B1321:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+11)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Check(D.Frame^+11)];
    Dec(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1342); goto B1342 end else begin D.Step(1334); goto B1334 end;
  B1334:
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
    PC := 1342;
    D.Enter(22,v6);
    Exit;
  B1342:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1343, B1348, B1353, B1357, B1358, B1359, B1364, B1367, B1372, B1376, B1386, B1403, B1409, B1411, B1415;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1343: goto B1343;
      1348: goto B1348;
      1353: goto B1353;
      1357: goto B1357;
      1358: goto B1358;
      1359: goto B1359;
      1364: goto B1364;
      1367: goto B1367;
      1372: goto B1372;
      1376: goto B1376;
      1386: goto B1386;
      1403: goto B1403;
      1409: goto B1409;
      1411: goto B1411;
      1415: goto B1415;
    else D.Trap('invalid continuation') end;
  B1343:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    PC := 1348;
    D.Invoke(D.Target(1),19);
    Exit;
  B1348:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1358); goto B1358 end else begin D.Step(1353); goto B1353 end;
  B1353:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1357;
    D.Invoke(D.Target(1),20);
    Exit;
  B1357:
    D.ReturnFrame();
    Exit;
  B1358:
    PC := 1359;
    D.Enter(11,D.Frame^);
    Exit;
  B1359:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1367); goto B1367 end else begin D.Step(1364); goto B1364 end;
  B1364:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Global(2)] := v2;
    begin D.Step(1367); goto B1367 end;
  B1367:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1376); goto B1376 end else begin D.Step(1372); goto B1372 end;
  B1372:
    D.Words[D.Global(2)] := 2147483520;
    begin D.Step(1386); goto B1386 end;
  B1376:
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
    begin D.Step(1386); goto B1386 end;
  B1386:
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
    PC := 1403;
    D.Enter(22,D.Frame^);
    Exit;
  B1403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+13)] := 0;
    v2 := D.Words[D.Global(10)];
    if v2=0 then begin D.Step(1411); goto B1411 end else begin D.Step(1409); goto B1409 end;
  B1409:
    PC := 1411;
    D.Enter(17,D.Frame^);
    Exit;
  B1411:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1415;
    D.Invoke(D.Target(1),20);
    Exit;
  B1415:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1416, B1422, B1423, B1425, B1427;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1416: goto B1416;
      1422: goto B1422;
      1423: goto B1423;
      1425: goto B1425;
      1427: goto B1427;
    else D.Trap('invalid continuation') end;
  B1416:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1422); goto B1422 end;
  B1422:
    D.ReturnFrame();
    Exit;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1425;
    D.Enter(7,D.Frame^);
    Exit;
  B1425:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1427;
    D.Enter(6,D.Frame^);
    Exit;
  B1427:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1428, B1437, B1466;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1428: goto B1428;
      1437: goto B1437;
      1466: goto B1466;
    else D.Trap('invalid continuation') end;
  B1428:
    D.SaveValues();
    v1 := D.Words[D.Global(20)];
    v2 := D.Check(Int64(v1)+18);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1437;
    D.Invoke(D.Target(5),1);
    Exit;
  B1437:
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
    PC := 1466;
    D.Invoke(D.Target(5),11);
    Exit;
  B1466:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1467, B1475, B1480, B1494, B1534, B1536, B1541, B1545, B1550, B1555, B1559, B1560, B1584, B1638, B1640, B1668, B1722, B1733;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1467: goto B1467;
      1475: goto B1475;
      1480: goto B1480;
      1494: goto B1494;
      1534: goto B1534;
      1536: goto B1536;
      1541: goto B1541;
      1545: goto B1545;
      1550: goto B1550;
      1555: goto B1555;
      1559: goto B1559;
      1560: goto B1560;
      1584: goto B1584;
      1638: goto B1638;
      1640: goto B1640;
      1668: goto B1668;
      1722: goto B1722;
      1733: goto B1733;
    else D.Trap('invalid continuation') end;
  B1467:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    PC := 1475;
    D.Invoke(D.Target(1),19);
    Exit;
  B1475:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1536); goto B1536 end else begin D.Step(1480); goto B1480 end;
  B1480:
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
    begin D.Step(1494); goto B1494 end;
  B1494:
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
    if v22=0 then begin D.Step(1494); goto B1494 end else begin D.Step(1534); goto B1534 end;
  B1534:
    begin D.Step(1722); goto B1722 end;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1640); goto B1640 end else begin D.Step(1541); goto B1541 end;
  B1541:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1560); goto B1560 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1560); goto B1560 end else begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1560); goto B1560 end else begin D.Step(1555); goto B1555 end;
  B1555:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1559;
    D.Invoke(D.Target(1),20);
    Exit;
  B1559:
    D.ReturnFrame();
    Exit;
  B1560:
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
    begin D.Step(1584); goto B1584 end;
  B1584:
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
    if v29=0 then begin D.Step(1584); goto B1584 end else begin D.Step(1638); goto B1638 end;
  B1638:
    begin D.Step(1722); goto B1722 end;
  B1640:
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
    begin D.Step(1668); goto B1668 end;
  B1668:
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
    if v29=0 then begin D.Step(1668); goto B1668 end else begin D.Step(1722); goto B1722 end;
  B1722:
    D.Words[D.Global(17)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v2;
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v3);
    PC := 1733;
    D.Invoke(D.Target(1),20);
    Exit;
  B1733:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1734, B1740, B1744, B1758, B1781, B1784, B1788;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1734: goto B1734;
      1740: goto B1740;
      1744: goto B1744;
      1758: goto B1758;
      1781: goto B1781;
      1784: goto B1784;
      1788: goto B1788;
    else D.Trap('invalid continuation') end;
  B1734:
    D.Reserve(3);
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1740;
    D.Invoke(D.Target(1),19);
    Exit;
  B1740:
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(1784); goto B1784 end else begin D.Step(1744); goto B1744 end;
  B1744:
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
    begin D.Step(1758); goto B1758 end;
  B1758:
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
    if v11=0 then begin D.Step(1758); goto B1758 end else begin D.Step(1781); goto B1781 end;
  B1781:
    D.Words[D.Global(17)] := 0;
    begin D.Step(1784); goto B1784 end;
  B1784:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 1788;
    D.Invoke(D.Target(1),20);
    Exit;
  B1788:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1789, B1797, B1804, B1808, B1810, B1817, B1827, B1835, B1846, B1850, B1852, B1860, B1864;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1789: goto B1789;
      1797: goto B1797;
      1804: goto B1804;
      1808: goto B1808;
      1810: goto B1810;
      1817: goto B1817;
      1827: goto B1827;
      1835: goto B1835;
      1846: goto B1846;
      1850: goto B1850;
      1852: goto B1852;
      1860: goto B1860;
      1864: goto B1864;
    else D.Trap('invalid continuation') end;
  B1789:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1797;
    D.Invoke(D.Target(1),19);
    Exit;
  B1797:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1810); goto B1810 end else begin D.Step(1804); goto B1804 end;
  B1804:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1808;
    D.Invoke(D.Target(1),20);
    Exit;
  B1808:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1810:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Global(16)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1817); goto B1817 end;
  B1817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Global(16)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1827); goto B1827 end;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Cardinal(v2) shl (5 and 31));
    v4 := D.Words[D.Global(15)];
    v5 := Ord(v3 <= v4);
    if v5=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := LongInt(Cardinal(v5) shl (5 and 31));
    v7 := D.Words[D.Global(15)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1852); goto B1852 end else begin D.Step(1846); goto B1846 end;
  B1846:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1850;
    D.Invoke(D.Target(1),20);
    Exit;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1810); goto B1810 end else begin D.Step(1860); goto B1860 end;
  B1860:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1864;
    D.Invoke(D.Target(1),20);
    Exit;
  B1864:
    D.ResultWord(2147483520);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1866, B1877, B1882, B1890, B1891, B1892, B1895, B1904, B1907, B1910, B1913, B1917, B1919, B1923, B1928, B1938, B1947, B1952, B1954, B1961, B1965, B1971, B1974, B1982, B1987, B1991, B1992, B1998, B2003, B2014, B2021, B2031, B2034, B2039, B2049, B2052, B2056, B2058, B2065;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1866: goto B1866;
      1877: goto B1877;
      1882: goto B1882;
      1890: goto B1890;
      1891: goto B1891;
      1892: goto B1892;
      1895: goto B1895;
      1904: goto B1904;
      1907: goto B1907;
      1910: goto B1910;
      1913: goto B1913;
      1917: goto B1917;
      1919: goto B1919;
      1923: goto B1923;
      1928: goto B1928;
      1938: goto B1938;
      1947: goto B1947;
      1952: goto B1952;
      1954: goto B1954;
      1961: goto B1961;
      1965: goto B1965;
      1971: goto B1971;
      1974: goto B1974;
      1982: goto B1982;
      1987: goto B1987;
      1991: goto B1991;
      1992: goto B1992;
      1998: goto B1998;
      2003: goto B2003;
      2014: goto B2014;
      2021: goto B2021;
      2031: goto B2031;
      2034: goto B2034;
      2039: goto B2039;
      2049: goto B2049;
      2052: goto B2052;
      2056: goto B2056;
      2058: goto B2058;
      2065: goto B2065;
    else D.Trap('invalid continuation') end;
  B1866:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1882); goto B1882 end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    PC := 1882;
    D.Invoke(D.Target(1),15);
    Exit;
  B1882:
    D.Words[D.Global(21)] := 0;
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1890;
    D.Enter(24,D.Frame^);
    Exit;
  B1890:
    PC := 1891;
    D.Enter(12,D.Frame^);
    Exit;
  B1891:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1892); goto B1892 end;
  B1892:
    PC := 1895;
    D.Invoke(D.Target(7),4);
    Exit;
  B1895:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1904;
    D.Invoke(D.Target(7),2);
    Exit;
  B1904:
    PC := 1907;
    D.Invoke(D.Target(7),3);
    Exit;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1917); goto B1917 end end else begin D.Step(1910); goto B1910 end;
  B1910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1917); goto B1917 end end else begin D.Step(1913); goto B1913 end;
  B1913:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1917); goto B1917 end;
  B1917:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2031); goto B2031 end else begin D.Step(1919); goto B1919 end;
  B1919:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1923;
    D.Invoke(D.Target(1),19);
    Exit;
  B1923:
    v1 := D.ExternalWord(D.Target(7),2);
    if v1=0 then begin D.Step(1938); goto B1938 end else begin D.Step(1928); goto B1928 end;
  B1928:
    v1 := D.Global(15);
    v2 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(16);
    v4 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v3)],v4);
    begin D.Step(1947); goto B1947 end;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(490) - (v2));
    D.Words[D.Global(16)] := v3;
    begin D.Step(1947); goto B1947 end;
  B1947:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1954); goto B1954 end else begin D.Step(1952); goto B1952 end;
  B1952:
    D.Words[D.Global(15)] := 0;
    begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 479);
    if v2=0 then begin D.Step(1965); goto B1965 end else begin D.Step(1961); goto B1961 end;
  B1961:
    D.Words[D.Global(15)] := 479;
    begin D.Step(1965); goto B1965 end;
  B1965:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1974); goto B1974 end else begin D.Step(1971); goto B1971 end;
  B1971:
    D.Words[D.Global(16)] := 0;
    begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1987); goto B1987 end else begin D.Step(1982); goto B1982 end;
  B1982:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(16)] := v2;
    begin D.Step(1987); goto B1987 end;
  B1987:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1991;
    D.Invoke(D.Target(1),20);
    Exit;
  B1991:
    PC := 1992;
    D.Enter(12,D.Frame^);
    Exit;
  B1992:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2014); goto B2014 end else begin D.Step(1998); goto B1998 end;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2003); goto B2003 end;
  B2003:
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
    PC := 2014;
    D.IndirectCall();
    Exit;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2031); goto B2031 end else begin D.Step(2021); goto B2021 end;
  B2021:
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
    PC := 2031;
    D.IndirectCall();
    Exit;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2034); goto B2034 end;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2039); goto B2039 end;
  B2039:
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
    PC := 2049;
    D.IndirectCall();
    Exit;
  B2049:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2052;
    D.Enter(12,D.Frame^);
    Exit;
  B2052:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 <> v2);
    if v4=0 then begin D.Step(2058); goto B2058 end else begin D.Step(2056); goto B2056 end;
  B2056:
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    begin D.Step(2058); goto B2058 end;
  B2058:
    D.Words[D.Global(10)] := 1;
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2065;
    D.Enter(24,D.Frame^);
    Exit;
  B2065:
    begin D.Step(1892); goto B1892 end;
  end;
  procedure Routine17;
  label B2067, B2072;
  var v1, v2: LongInt;
  begin
    case PC of
      2067: goto B2067;
      2072: goto B2072;
    else D.Trap('invalid continuation') end;
  B2067:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2072;
    D.Enter(24,D.Frame^);
    Exit;
  B2072:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B2073, B2090, B2093, B2098, B2100, B2114, B2131, B2133, B2134, B2138, B2139, B2144, B2145, B2173, B2175, B2180, B2188, B2191, B2194, B2198, B2200, B2204, B2209, B2219, B2228, B2233, B2235, B2242, B2246, B2252, B2255, B2263, B2268, B2272, B2280, B2283, B2291, B2294, B2299, B2314, B2316, B2321, B2336, B2339, B2342, B2346, B2348, B2352, B2357, B2367, B2376, B2381, B2383, B2390, B2394, B2400, B2403, B2411, B2416, B2420, B2424, B2427, B2429, B2437, B2443, B2446, B2451, B2453, B2468, B2470, B2485, B2487;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2073: goto B2073;
      2090: goto B2090;
      2093: goto B2093;
      2098: goto B2098;
      2100: goto B2100;
      2114: goto B2114;
      2131: goto B2131;
      2133: goto B2133;
      2134: goto B2134;
      2138: goto B2138;
      2139: goto B2139;
      2144: goto B2144;
      2145: goto B2145;
      2173: goto B2173;
      2175: goto B2175;
      2180: goto B2180;
      2188: goto B2188;
      2191: goto B2191;
      2194: goto B2194;
      2198: goto B2198;
      2200: goto B2200;
      2204: goto B2204;
      2209: goto B2209;
      2219: goto B2219;
      2228: goto B2228;
      2233: goto B2233;
      2235: goto B2235;
      2242: goto B2242;
      2246: goto B2246;
      2252: goto B2252;
      2255: goto B2255;
      2263: goto B2263;
      2268: goto B2268;
      2272: goto B2272;
      2280: goto B2280;
      2283: goto B2283;
      2291: goto B2291;
      2294: goto B2294;
      2299: goto B2299;
      2314: goto B2314;
      2316: goto B2316;
      2321: goto B2321;
      2336: goto B2336;
      2339: goto B2339;
      2342: goto B2342;
      2346: goto B2346;
      2348: goto B2348;
      2352: goto B2352;
      2357: goto B2357;
      2367: goto B2367;
      2376: goto B2376;
      2381: goto B2381;
      2383: goto B2383;
      2390: goto B2390;
      2394: goto B2394;
      2400: goto B2400;
      2403: goto B2403;
      2411: goto B2411;
      2416: goto B2416;
      2420: goto B2420;
      2424: goto B2424;
      2427: goto B2427;
      2429: goto B2429;
      2437: goto B2437;
      2443: goto B2443;
      2446: goto B2446;
      2451: goto B2451;
      2453: goto B2453;
      2468: goto B2468;
      2470: goto B2470;
      2485: goto B2485;
      2487: goto B2487;
    else D.Trap('invalid continuation') end;
  B2073:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Pool()+14;
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Pool()+19;
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2138); goto B2138 end else begin D.Step(2090); goto B2090 end;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2093:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2098;
    D.Enter(24,D.Frame^);
    Exit;
  B2098:
    begin D.Step(2139); goto B2139 end;
  B2100:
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
    PC := 2114;
    D.Enter(11,D.Frame^);
    Exit;
  B2114:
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
    PC := 2131;
    D.Enter(23,D.Frame^);
    Exit;
  B2131:
    begin D.Step(2139); goto B2139 end;
  B2133:
    PC := 2134;
    D.Enter(11,D.Frame^);
    Exit;
  B2134:
    D.Words[D.Global(10)] := 0;
    begin D.Step(2139); goto B2139 end;
  B2138:
    v1 := D.Argument();
    begin D.Step(2139); goto B2139 end;
  B2139:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2175); goto B2175 end else begin D.Step(2144); goto B2144 end;
  B2144:
    PC := 2145;
    D.Enter(11,D.Frame^);
    Exit;
  B2145:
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
    PC := 2173;
    D.Enter(23,D.Frame^);
    Exit;
  B2173:
    begin D.Step(2280); goto B2280 end;
  B2175:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(2280); goto B2280 end else begin D.Step(2180); goto B2180 end;
  B2180:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2188;
    D.Invoke(D.Target(7),2);
    Exit;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2198); goto B2198 end end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2198); goto B2198 end end else begin D.Step(2194); goto B2194 end;
  B2194:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2198); goto B2198 end;
  B2198:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2272); goto B2272 end else begin D.Step(2200); goto B2200 end;
  B2200:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2204;
    D.Invoke(D.Target(1),19);
    Exit;
  B2204:
    v1 := D.ExternalWord(D.Target(7),2);
    if v1=0 then begin D.Step(2219); goto B2219 end else begin D.Step(2209); goto B2209 end;
  B2209:
    v1 := D.Global(15);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(16);
    v4 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v3)],v4);
    begin D.Step(2228); goto B2228 end;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(490) - (v2));
    D.Words[D.Global(16)] := v3;
    begin D.Step(2228); goto B2228 end;
  B2228:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2235); goto B2235 end else begin D.Step(2233); goto B2233 end;
  B2233:
    D.Words[D.Global(15)] := 0;
    begin D.Step(2235); goto B2235 end;
  B2235:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 479);
    if v2=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2242); goto B2242 end;
  B2242:
    D.Words[D.Global(15)] := 479;
    begin D.Step(2246); goto B2246 end;
  B2246:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2255); goto B2255 end else begin D.Step(2252); goto B2252 end;
  B2252:
    D.Words[D.Global(16)] := 0;
    begin D.Step(2255); goto B2255 end;
  B2255:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2268); goto B2268 end else begin D.Step(2263); goto B2263 end;
  B2263:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(16)] := v2;
    begin D.Step(2268); goto B2268 end;
  B2268:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2272;
    D.Invoke(D.Target(1),20);
    Exit;
  B2272:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B2280:
    PC := 2283;
    D.Invoke(D.Target(7),4);
    Exit;
  B2283:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2291;
    D.Invoke(D.Target(7),2);
    Exit;
  B2291:
    PC := 2294;
    D.Invoke(D.Target(7),3);
    Exit;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2316); goto B2316 end else begin D.Step(2299); goto B2299 end;
  B2299:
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
    PC := 2314;
    D.Enter(23,D.Frame^);
    Exit;
  B2314:
    begin D.Step(2336); goto B2336 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2336); goto B2336 end else begin D.Step(2321); goto B2321 end;
  B2321:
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
    PC := 2336;
    D.Enter(23,D.Frame^);
    Exit;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2346); goto B2346 end end else begin D.Step(2339); goto B2339 end;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(2346); goto B2346 end end else begin D.Step(2342); goto B2342 end;
  B2342:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2346); goto B2346 end;
  B2346:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2420); goto B2420 end else begin D.Step(2348); goto B2348 end;
  B2348:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2352;
    D.Invoke(D.Target(1),19);
    Exit;
  B2352:
    v1 := D.ExternalWord(D.Target(7),2);
    if v1=0 then begin D.Step(2367); goto B2367 end else begin D.Step(2357); goto B2357 end;
  B2357:
    v1 := D.Global(15);
    v2 := D.Words[D.Check(D.Frame^+9)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(16);
    v4 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v3)],v4);
    begin D.Step(2376); goto B2376 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Global(15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(490) - (v2));
    D.Words[D.Global(16)] := v3;
    begin D.Step(2376); goto B2376 end;
  B2376:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2383); goto B2383 end else begin D.Step(2381); goto B2381 end;
  B2381:
    D.Words[D.Global(15)] := 0;
    begin D.Step(2383); goto B2383 end;
  B2383:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 > 479);
    if v2=0 then begin D.Step(2394); goto B2394 end else begin D.Step(2390); goto B2390 end;
  B2390:
    D.Words[D.Global(15)] := 479;
    begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Words[D.Global(16)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2400); goto B2400 end;
  B2400:
    D.Words[D.Global(16)] := 0;
    begin D.Step(2403); goto B2403 end;
  B2403:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(2416); goto B2416 end else begin D.Step(2411); goto B2411 end;
  B2411:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(16)] := v2;
    begin D.Step(2416); goto B2416 end;
  B2416:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2420;
    D.Invoke(D.Target(1),20);
    Exit;
  B2420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2427); goto B2427 end end else begin D.Step(2424); goto B2424 end;
  B2424:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(12) shr (v1 and 31)));
    D.ResultWord(v2);
    begin D.Step(2427); goto B2427 end;
  B2427:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2437); goto B2437 end else begin D.Step(2429); goto B2429 end;
  B2429:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B2437:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2487); goto B2487 end else begin D.Step(2443); goto B2443 end;
  B2443:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2446:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2451;
    D.Enter(24,D.Frame^);
    Exit;
  B2451:
    begin D.Step(2280); goto B2280 end;
  B2453:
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
    PC := 2468;
    D.Enter(23,D.Frame^);
    Exit;
  B2468:
    begin D.Step(2280); goto B2280 end;
  B2470:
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
    PC := 2485;
    D.Enter(23,D.Frame^);
    Exit;
  B2485:
    begin D.Step(2280); goto B2280 end;
  B2487:
    v1 := D.Argument();
    begin D.Step(2280); goto B2280 end;
  end;
  procedure Routine13;
  label B2490, B2497;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2490: goto B2490;
      2497: goto B2497;
    else D.Trap('invalid continuation') end;
  B2490:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    PC := 2497;
    D.Invoke(D.Target(1),19);
    Exit;
  B2497:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B2498, B2505;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2498: goto B2498;
      2505: goto B2505;
    else D.Trap('invalid continuation') end;
  B2498:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(Int64(v2)+22);
    D.ResultWord(v3);
    PC := 2505;
    D.Invoke(D.Target(1),20);
    Exit;
  B2505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2506, B2518, B2522, B2526, B2550, B2581, B2587, B2601, B2613, B2616, B2700, B2731;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2506: goto B2506;
      2518: goto B2518;
      2522: goto B2522;
      2526: goto B2526;
      2550: goto B2550;
      2581: goto B2581;
      2587: goto B2587;
      2601: goto B2601;
      2613: goto B2613;
      2616: goto B2616;
      2700: goto B2700;
      2731: goto B2731;
    else D.Trap('invalid continuation') end;
  B2506:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(21)] := 1;
    v1 := D.Words[D.Global(22)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2518;
    D.Invoke(D.Target(1),11);
    Exit;
  B2518:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 2522;
    D.Invoke(D.Target(1),18);
    Exit;
  B2522:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 2526;
    D.Invoke(D.Target(1),18);
    Exit;
  B2526:
    D.Words[D.Global(3)] := 4;
    D.Words[D.Global(4)] := 16;
    D.Words[D.Global(5)] := 8192;
    D.Words[D.Global(6)] := 360;
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Global(7)] := v2;
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(26)] := 3;
    begin D.Step(2550); goto B2550 end;
  B2550:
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
    if v10=0 then begin D.Step(2550); goto B2550 end else begin D.Step(2581); goto B2581 end;
  B2581:
    D.Words[D.Global(25)] := 0;
    D.Words[D.Global(26)] := 3;
    begin D.Step(2587); goto B2587 end;
  B2587:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(25)];
    if (v2<0) or (v2>3) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*6);
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2601;
    D.Invoke(D.Target(5),4);
    Exit;
  B2601:
    v1 := D.Words[D.Global(25)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(25)] := v2;
    v3 := D.Words[D.Global(26)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2587); goto B2587 end else begin D.Step(2613); goto B2613 end;
  B2613:
    PC := 2616;
    D.Invoke(D.Target(5),26);
    Exit;
  B2616:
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
    begin D.Step(2700); goto B2700 end;
  B2700:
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
    if v9=0 then begin D.Step(2700); goto B2700 end else begin D.Step(2731); goto B2731 end;
  B2731:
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
    266..313: Routine3;
    348..502: Routine18;
    503..707: Routine19;
    708..791: Routine5;
    792..798: Routine4;
    799..844: Routine6;
    845..992: Routine20;
    993..1103: Routine21;
    1104..1342: Routine22;
    1343..1415: Routine7;
    1416..1427: Routine8;
    1428..1466: Routine23;
    1467..1733: Routine24;
    1734..1788: Routine11;
    1789..1864: Routine12;
    1866..2065: Routine9;
    2067..2072: Routine17;
    2073..2487: Routine10;
    2490..2497: Routine13;
    2498..2505: Routine14;
    2506..2731: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
