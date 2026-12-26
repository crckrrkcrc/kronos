unit ExAot497_lkOpt;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/lkOpt.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init497(var Image: TCodeModule);
procedure Run497(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init497(var Image: TCodeModule);
  const DataBytes: array[0..51] of Byte = (
    108,107,79,112,116,0,0,0,165,2,0,0,44,0,0,0,56,0,0,0,80,0,0,0,117,0,0,0,252,0,0,0,
    10,1,0,0,154,1,0,0,232,1,0,0,198,0,0,0,97,1,0,0);

  begin with Image do begin
    Name := 'lkOpt'; Path := Name+'.pas';
    Pool := 2; Procs := 11; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 10; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 493;
    Imports[1].Target := 498;
    Imports[2].Target := 720;
  end end;

procedure Run497(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B47;
  begin
    case PC of
      44: goto B44;
      47: goto B47;
    else D.Trap('invalid continuation') end;
  B44:
    PC := 47;
    D.Invoke(D.Target(3),5);
    Exit;
  B47:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B56, B68;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      56: goto B56;
      68: goto B68;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 68;
    D.Invoke(D.Target(3),1);
    Exit;
  B68:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(5)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B80, B91, B109, B116;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      80: goto B80;
      91: goto B91;
      109: goto B109;
      116: goto B116;
    else D.Trap('invalid continuation') end;
  B80:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 91;
    D.Invoke(D.Target(3),1);
    Exit;
  B91:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v7;
    PC := 109;
    D.Invoke(D.Target(1),28);
    Exit;
  B109:
    D.ResultWord(194);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 116;
    D.Invoke(D.Target(1),11);
    Exit;
  B116:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B117, B125, B130, B140, B145, B149, B155, B158, B163, B197;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      117: goto B117;
      125: goto B125;
      130: goto B130;
      140: goto B140;
      145: goto B145;
      149: goto B149;
      155: goto B155;
      158: goto B158;
      163: goto B163;
      197: goto B197;
    else D.Trap('invalid continuation') end;
  B117:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(125); goto B125 end;
  B125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(197); goto B197 end else begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(163); goto B163 end else begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(163); goto B163 end else begin D.Step(149); goto B149 end;
  B149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(158); goto B158 end else begin D.Step(155); goto B155 end;
  B155:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(140); goto B140 end;
  B163:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>29999) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := v4 and (255);
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v5);
    v6 := D.ExternalWord(D.Target(1),3);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (2));
    if (v8<0) or (v8>29999) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := SarLongInt(v9,8 and 31);
    D.Bytes[D.ByteIndex(v6,v8)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    D.Words[D.Check(D.Frame^+4)] := v12;
    begin D.Step(125); goto B125 end;
  B197:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B198, B207, B210, B215, B221, B225, B230, B233, B239, B250;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      198: goto B198;
      207: goto B207;
      210: goto B210;
      215: goto B215;
      221: goto B221;
      225: goto B225;
      230: goto B230;
      233: goto B233;
      239: goto B239;
      250: goto B250;
    else D.Trap('invalid continuation') end;
  B198:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(207); goto B207 end;
  B207:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(230); goto B230 end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(230); goto B230 end else begin D.Step(215); goto B215 end;
  B215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(225); goto B225 end else begin D.Step(221); goto B221 end;
  B221:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(207); goto B207 end;
  B225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(207); goto B207 end;
  B230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(250); goto B250 end else begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 239;
    D.Invoke(D.Target(3),1);
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(2)] := v6;
    begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B252, B259;
  var v1, v2: LongInt;
  begin
    case PC of
      252: goto B252;
      259: goto B259;
    else D.Trap('invalid continuation') end;
  B252:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 259;
    D.Enter(9,D.Frame^);
    Exit;
  B259:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B266, B281, B283, B299, B305, B319, B322, B327, B332, B335, B340, B343, B346, B352;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      266: goto B266;
      281: goto B281;
      283: goto B283;
      299: goto B299;
      305: goto B305;
      319: goto B319;
      322: goto B322;
      327: goto B327;
      332: goto B332;
      335: goto B335;
      340: goto B340;
      343: goto B343;
      346: goto B346;
      352: goto B352;
    else D.Trap('invalid continuation') end;
  B266:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v4);
    D.ResultWord(4);
    PC := 281;
    D.Invoke(D.Target(3),1);
    Exit;
  B281:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 283;
    D.Enter(9,D.Frame^);
    Exit;
  B283:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v4)+1)] := v5;
    v6 := D.ExternalWord(D.Target(1),2);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    if v7=0 then begin D.Step(305); goto B305 end else begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 > 0);
    if v8=0 then begin D.Step(332); goto B332 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(327); goto B327 end else begin D.Step(322); goto B322 end;
  B322:
    D.Words[D.Check(D.Frame^+10)] := 28;
    begin D.Step(343); goto B343 end;
  B327:
    D.Words[D.Check(D.Frame^+10)] := 29;
    begin D.Step(343); goto B343 end;
  B332:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(340); goto B340 end else begin D.Step(335); goto B335 end;
  B335:
    D.Words[D.Check(D.Frame^+10)] := 24;
    begin D.Step(343); goto B343 end;
  B340:
    D.Words[D.Check(D.Frame^+10)] := 25;
    begin D.Step(343); goto B343 end;
  B343:
    PC := 346;
    D.Invoke(D.Target(1),28);
    Exit;
  B346:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 352;
    D.Invoke(D.Target(1),11);
    Exit;
  B352:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B353, B375, B380, B386, B388, B393, B395, B400, B409;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      353: goto B353;
      375: goto B375;
      380: goto B380;
      386: goto B386;
      388: goto B388;
      393: goto B393;
      395: goto B395;
      400: goto B400;
      409: goto B409;
    else D.Trap('invalid continuation') end;
  B353:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := v5 or (1073741824);
    D.Words[D.Check(Int64(v4)+2)] := v6;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v7;
    begin D.Step(375); goto B375 end;
  B375:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(393); goto B393 end else begin D.Step(380); goto B380 end;
  B380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(388); goto B388 end else begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(388); goto B388 end;
  B388:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(375); goto B375 end;
  B393:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(409); goto B409 end else begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (2));
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(395); goto B395 end;
  B409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B410, B416, B419, B423, B428, B446, B449, B462, B468, B472, B478, B482, B487;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      410: goto B410;
      416: goto B416;
      419: goto B419;
      423: goto B423;
      428: goto B428;
      446: goto B446;
      449: goto B449;
      462: goto B462;
      468: goto B468;
      472: goto B472;
      478: goto B478;
      482: goto B482;
      487: goto B487;
    else D.Trap('invalid continuation') end;
  B410:
    D.Reserve(7);
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(416); goto B416 end;
  B416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(487); goto B487 end else begin D.Step(419); goto B419 end;
  B419:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(416); goto B416 end else begin D.Step(428); goto B428 end;
  B428:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord((Cardinal(31)<32) and Odd(Cardinal(v3) shr (31 and 31)));
    v5 := Ord(v4=0);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord((Cardinal(30)<32) and Odd(Cardinal(v6) shr (30 and 31)));
    v8 := Ord(v7=0);
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    if v9=0 then begin D.Step(482); goto B482 end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Check(D.Frame^+10)];
    if v1=0 then begin D.Step(482); goto B482 end else begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := Ord(v6 < 0);
    if v7=0 then begin D.Step(468); goto B468 end else begin D.Step(462); goto B462 end;
  B462:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(2) - (v1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(472); goto B472 end;
  B468:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(472); goto B472 end;
  B472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(482); goto B482 end else begin D.Step(478); goto B478 end;
  B478:
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 482;
    D.Enter(10,D.Frame^);
    Exit;
  B482:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(423); goto B423 end;
  B487:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B488, B494, B499, B524, B539, B568, B601, B608, B612, B626, B631, B638, B642, B671, B676;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      488: goto B488;
      494: goto B494;
      499: goto B499;
      524: goto B524;
      539: goto B539;
      568: goto B568;
      601: goto B601;
      608: goto B608;
      612: goto B612;
      626: goto B626;
      631: goto B631;
      638: goto B638;
      642: goto B642;
      671: goto B671;
      676: goto B676;
    else D.Trap('invalid continuation') end;
  B488:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(494); goto B494 end;
  B494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(676); goto B676 end else begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 and (1073741823);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v3) - (v6));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(D.Frame^+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+2)];
    v12 := Ord((Cardinal(30)<32) and Odd(Cardinal(v11) shr (30 and 31)));
    if v12=0 then begin D.Step(626); goto B626 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.ExternalWord(D.Target(1),2);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(568); goto B568 end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>29999) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(1),3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    if (v5<0) or (v5>29999) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(539); goto B539 end else begin D.Step(568); goto B568 end;
  B568:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.ExternalAddress(D.Target(1),2)] := v2;
    v3 := D.ExternalWord(D.Target(1),3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>29999) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(1),3);
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>29999) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := LongInt(Int64(v7) + (2));
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v9 < 0);
    if v10=0 then begin D.Step(608); goto B608 end else begin D.Step(601); goto B601 end;
  B601:
    v1 := -(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(612); goto B612 end;
  B608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (2));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(612); goto B612 end;
  B612:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>29999) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v4);
    begin D.Step(671); goto B671 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(638); goto B638 end else begin D.Step(631); goto B631 end;
  B631:
    v1 := -(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(642); goto B642 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(642); goto B642 end;
  B642:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>29999) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := v4 and (255);
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v5);
    v6 := D.ExternalWord(D.Target(1),3);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) + (2));
    if (v8<0) or (v8>29999) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := SarLongInt(v9,8 and 31);
    D.Bytes[D.ByteIndex(v6,v8)] := Byte(v10);
    begin D.Step(671); goto B671 end;
  B671:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+4)] := v2;
    begin D.Step(494); goto B494 end;
  B676:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B677;
  begin
    case PC of
      677: goto B677;
    else D.Trap('invalid continuation') end;
  B677:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..47: Routine1;
    56..68: Routine2;
    80..116: Routine3;
    117..197: Routine4;
    198..250: Routine9;
    252..259: Routine5;
    266..352: Routine6;
    353..409: Routine10;
    410..487: Routine7;
    488..676: Routine8;
    677..677: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
