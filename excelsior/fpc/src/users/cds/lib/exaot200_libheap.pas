unit ExAot200_libHeap;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from lib/libHeap.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init200(var Image: TCodeModule);
procedure Run200(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init200(var Image: TCodeModule);
  const DataBytes: array[0..135] of Byte = (
    108,105,98,72,101,97,112,0,77,101,109,111,114,121,32,111,118,101,114,102,108,111,119,46,0,0,0,0,135,7,0,0,
    3,4,0,0,160,4,0,0,158,6,0,0,37,4,0,0,232,3,0,0,64,4,0,0,117,4,0,0,199,6,0,0,
    129,5,0,0,245,4,0,0,242,6,0,0,106,7,0,0,222,6,0,0,141,0,0,0,92,0,0,0,104,0,0,0,
    234,0,0,0,67,1,0,0,125,1,0,0,154,1,0,0,90,2,0,0,5,3,0,0,4,0,0,0,5,0,0,0,
    2,0,0,0,22,0,0,0);

  begin with Image do begin
    Name := 'libHeap'; Path := Name+'.pas';
    Pool := 7; Procs := 23; Code := Procs;
    Multi := 2; Extra := 27;
    Globals := 12; SetLength(Imports,3);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 199;
    Imports[2].Target := 0;
  end end;

procedure Run200(var PC: Integer; const D: TDirectContext);
  procedure Routine15;
  label B92, B103;
  var v1, v2: LongInt;
  begin
    case PC of
      92: goto B92;
      103: goto B103;
    else D.Trap('invalid continuation') end;
  B92:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 103;
    D.Invoke(D.Target(2),3);
    Exit;
  B103:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B104, B113, B117, B125, B130, B139;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      104: goto B104;
      113: goto B113;
      117: goto B117;
      125: goto B125;
      130: goto B130;
      139: goto B139;
    else D.Trap('invalid continuation') end;
  B104:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <= 16);
    if v3=0 then begin D.Step(117); goto B117 end else begin D.Step(113); goto B113 end;
  B113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B117:
    D.Words[D.Check(D.Frame^+5)] := 21;
    v1 := LongInt(Int64(21) - (12));
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(125); goto B125 end;
  B125:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(139); goto B139 end else begin D.Step(130); goto B130 end;
  B130:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(125); goto B125 end;
  B139:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B141, B153, B158, B167, B175, B183, B185, B190, B204, B212, B220, B229, B233;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      141: goto B141;
      153: goto B153;
      158: goto B158;
      167: goto B167;
      175: goto B175;
      183: goto B183;
      185: goto B185;
      190: goto B190;
      204: goto B204;
      212: goto B212;
      220: goto B220;
      229: goto B229;
      233: goto B233;
    else D.Trap('invalid continuation') end;
  B141:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    PC := 153;
    D.Invoke(D.Target(1),19);
    Exit;
  B153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(185); goto B185 end else begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(229); goto B229 end else begin D.Step(167); goto B167 end;
  B167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 175;
    D.IndirectCall();
    Exit;
  B175:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(167); goto B167 end else begin D.Step(183); goto B183 end;
  B183:
    begin D.Step(229); goto B229 end;
  B185:
    D.Words[D.Check(D.Frame^+8)] := 21;
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>21) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.Step(220); goto B220 end else begin D.Step(204); goto B204 end;
  B204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 212;
    D.IndirectCall();
    Exit;
  B212:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(204); goto B204 end else begin D.Step(220); goto B220 end;
  B220:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(190); goto B190 end else begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 233;
    D.Invoke(D.Target(1),20);
    Exit;
  B233:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B234, B252, B266, B271, B278, B284, B293, B298, B307;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      234: goto B234;
      252: goto B252;
      266: goto B266;
      271: goto B271;
      278: goto B278;
      284: goto B284;
      293: goto B293;
      298: goto B298;
      307: goto B307;
    else D.Trap('invalid continuation') end;
  B234:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>21) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(266); goto B266 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>21) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+(v4))] := v5;
    D.ReturnFrame();
    Exit;
  B266:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(298); goto B298 end else begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 < v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(307); goto B307 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(293); goto B293 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>21) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    begin D.Step(307); goto B307 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(266); goto B266 end;
  B298:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v2 <= v3);
    if v4=0 then begin D.Step(266); goto B266 end else begin D.Step(307); goto B307 end;
  B307:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v7)+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+4)] := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B323, B337, B345, B355, B364, B374;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      323: goto B323;
      337: goto B337;
      345: goto B345;
      355: goto B355;
      364: goto B364;
      374: goto B374;
    else D.Trap('invalid continuation') end;
  B323:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>21) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(345); goto B345 end else begin D.Step(337); goto B337 end;
  B337:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>21) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(345); goto B345 end;
  B345:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>21) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(364); goto B364 end else begin D.Step(355); goto B355 end;
  B355:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>21) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    begin D.Step(374); goto B374 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v6)+4)] := v8;
    begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+5)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B381, B387, B390, B406, B409;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      381: goto B381;
      387: goto B387;
      390: goto B390;
      406: goto B406;
      409: goto B409;
    else D.Trap('invalid continuation') end;
  B381:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(390); goto B390 end else begin D.Step(387); goto B387 end;
  B387:
    D.Trap('TRAP 72');
    Exit;
  B390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v2)+3)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    D.Words[D.Check(Int64(v6)+2)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.ResultWord(v11);
    PC := 406;
    D.Enter(16,D.Frame^);
    Exit;
  B406:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 409;
    D.Enter(18,D.Frame^);
    Exit;
  B409:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B410, B424, B427, B433, B438, B444, B449, B459, B471, B474, B483, B493, B499, B502, B506, B516, B522, B526, B530, B543, B553, B559, B562, B566, B576, B582, B586, B590, B601;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      410: goto B410;
      424: goto B424;
      427: goto B427;
      433: goto B433;
      438: goto B438;
      444: goto B444;
      449: goto B449;
      459: goto B459;
      471: goto B471;
      474: goto B474;
      483: goto B483;
      493: goto B493;
      499: goto B499;
      502: goto B502;
      506: goto B506;
      516: goto B516;
      522: goto B522;
      526: goto B526;
      530: goto B530;
      543: goto B543;
      553: goto B553;
      559: goto B559;
      562: goto B562;
      566: goto B566;
      576: goto B576;
      582: goto B582;
      586: goto B586;
      590: goto B590;
      601: goto B601;
    else D.Trap('invalid continuation') end;
  B410:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(427); goto B427 end else begin D.Step(424); goto B424 end;
  B424:
    D.Trap('TRAP 72');
    Exit;
  B427:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(438); goto B438 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(449); goto B449 end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(459); goto B459 end;
  B449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v6)+4)] := v8;
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v5);
    PC := 471;
    D.Enter(16,D.Frame^);
    Exit;
  B471:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 474;
    D.Enter(17,D.Frame^);
    Exit;
  B474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(543); goto B543 end else begin D.Step(493); goto B493 end;
  B493:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(543); goto B543 end else begin D.Step(499); goto B499 end;
  B499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 502;
    D.Enter(19,D.Frame^);
    Exit;
  B502:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 506;
    D.Enter(16,D.Frame^);
    Exit;
  B506:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) + (6));
    D.ResultWord(v7);
    PC := 516;
    D.Enter(16,D.Frame^);
    Exit;
  B516:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(530); goto B530 end else begin D.Step(522); goto B522 end;
  B522:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 526;
    D.Enter(18,D.Frame^);
    Exit;
  B526:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 530;
    D.Enter(17,D.Frame^);
    Exit;
  B530:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (6));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(D.Frame^+6)] := v6;
    begin D.Step(483); goto B483 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(601); goto B601 end else begin D.Step(553); goto B553 end;
  B553:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(601); goto B601 end else begin D.Step(559); goto B559 end;
  B559:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 562;
    D.Enter(19,D.Frame^);
    Exit;
  B562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 566;
    D.Enter(16,D.Frame^);
    Exit;
  B566:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := LongInt(Int64(v6) + (6));
    D.ResultWord(v7);
    PC := 576;
    D.Enter(16,D.Frame^);
    Exit;
  B576:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(590); goto B590 end else begin D.Step(582); goto B582 end;
  B582:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 586;
    D.Enter(18,D.Frame^);
    Exit;
  B586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 590;
    D.Enter(17,D.Frame^);
    Exit;
  B590:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (6));
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(483); goto B483 end;
  B601:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B602, B615, B618, B623, B626, B630, B644, B654, B661, B680, B688, B705, B707, B713, B716, B723, B731, B748, B753, B768, B772;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      602: goto B602;
      615: goto B615;
      618: goto B618;
      623: goto B623;
      626: goto B626;
      630: goto B630;
      644: goto B644;
      654: goto B654;
      661: goto B661;
      680: goto B680;
      688: goto B688;
      705: goto B705;
      707: goto B707;
      713: goto B713;
      716: goto B716;
      723: goto B723;
      731: goto B731;
      748: goto B748;
      753: goto B753;
      768: goto B768;
      772: goto B772;
    else D.Trap('invalid continuation') end;
  B602:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(618); goto B618 end else begin D.Step(615); goto B615 end;
  B615:
    D.Trap('TRAP 72');
    Exit;
  B618:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 6);
    if v2=0 then begin D.Step(626); goto B626 end else begin D.Step(623); goto B623 end;
  B623:
    D.Trap('TRAP 72');
    Exit;
  B626:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 630;
    D.Invoke(D.Target(1),19);
    Exit;
  B630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v2)],6);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(3)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(654); goto B654 end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+3)] := v3;
    begin D.Step(753); goto B753 end;
  B654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(3)];
    v3 := LongInt(Int64(v2) + (6));
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(680); goto B680 end else begin D.Step(661); goto B661 end;
  B661:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(3)] := v12;
    begin D.Step(753); goto B753 end;
  B680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(705); goto B705 end else begin D.Step(688); goto B688 end;
  B688:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    D.Words[D.Check(Int64(v3)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    begin D.Step(753); goto B753 end;
  B705:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(707); goto B707 end;
  B707:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(716); goto B716 end else begin D.Step(713); goto B713 end;
  B713:
    D.Trap('TRAP 72');
    Exit;
  B716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(748); goto B748 end else begin D.Step(723); goto B723 end;
  B723:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(748); goto B748 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.Words[D.Check(Int64(v3)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+2)] := v11;
    begin D.Step(753); goto B753 end;
  B748:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(707); goto B707 end;
  B753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(D.Frame^+6);
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Check(D.Frame^+6);
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 768;
    D.Enter(20,D.Frame^);
    Exit;
  B768:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 772;
    D.Invoke(D.Target(1),20);
    Exit;
  B772:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B773, B789, B792, B795, B803, B808, B814, B831, B840, B845, B849, B853, B856, B866, B878, B886, B927, B930, B936, B940, B946, B957, B974, B983, B996;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      773: goto B773;
      789: goto B789;
      792: goto B792;
      795: goto B795;
      803: goto B803;
      808: goto B808;
      814: goto B814;
      831: goto B831;
      840: goto B840;
      845: goto B845;
      849: goto B849;
      853: goto B853;
      856: goto B856;
      866: goto B866;
      878: goto B878;
      886: goto B886;
      927: goto B927;
      930: goto B930;
      936: goto B936;
      940: goto B940;
      946: goto B946;
      957: goto B957;
      974: goto B974;
      983: goto B983;
      996: goto B996;
    else D.Trap('invalid continuation') end;
  B773:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(792); goto B792 end else begin D.Step(789); goto B789 end;
  B789:
    D.Trap('TRAP 72');
    Exit;
  B792:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 795;
    D.Enter(16,D.Frame^);
    Exit;
  B795:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>21) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(878); goto B878 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 21);
    if v2=0 then begin D.Step(866); goto B866 end else begin D.Step(814); goto B814 end;
  B814:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := LongInt(Int64(v2) + (4096));
    v4 := LongInt(Int64(v3) - (1));
    v5 := SarLongInt(v4,12 and 31);
    v6 := LongInt(Cardinal(v5) shl (12 and 31));
    D.Words[D.Check(D.Frame^+10)] := v6;
    PC := 831;
    D.Invoke(D.Target(1),33);
    Exit;
  B831:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 840;
    D.Invoke(D.Target(1),28);
    Exit;
  B840:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(849); goto B849 end else begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B849:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 853;
    D.Enter(21,D.Frame^);
    Exit;
  B853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 856;
    D.Enter(16,D.Frame^);
    Exit;
  B856:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>21) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(803); goto B803 end;
  B866:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    if (v3<0) or (v3>21) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(803); goto B803 end;
  B878:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(930); goto B930 end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(Int64(v4)+1)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) - (v8));
    v10 := LongInt(Int64(v9) - (6));
    D.Words[D.Check(Int64(v5)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    D.Words[D.Check(Int64(v13)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v16)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v19)+3)] := v20;
    v21 := D.Words[D.Check(D.Frame^+8)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v22)+2)] := v23;
    v24 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v24);
    D.SaveValues();
    v25 := D.Words[D.Check(D.Frame^+8)];
    v26 := D.Words[D.Check(Int64(v25)+0)];
    D.ResultWord(v26);
    PC := 927;
    D.Enter(16,D.Frame^);
    Exit;
  B927:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 930;
    D.Enter(17,D.Frame^);
    Exit;
  B930:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(983); goto B983 end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 940;
    D.Enter(18,D.Frame^);
    Exit;
  B940:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(957); goto B957 end else begin D.Step(946); goto B946 end;
  B946:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+5)] := v4;
    begin D.Step(974); goto B974 end;
  B957:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v4)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v12)+4)] := v13;
    begin D.Step(974); goto B974 end;
  B974:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) + (6));
    D.Words[D.Check(Int64(v3)+0)] := v5;
    D.ReturnFrame();
    Exit;
  B983:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    if (v4<0) or (v4>21) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(803); goto B803 end else begin D.Step(996); goto B996 end;
  B996:
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(803); goto B803 end;
  end;
  procedure Routine5;
  label B1000, B1009, B1013, B1017, B1022, B1026;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1000: goto B1000;
      1009: goto B1009;
      1013: goto B1013;
      1017: goto B1017;
      1022: goto B1022;
      1026: goto B1026;
    else D.Trap('invalid continuation') end;
  B1000:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1013); goto B1013 end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1013:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1017;
    D.Invoke(D.Target(1),19);
    Exit;
  B1017:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1022;
    D.Enter(22,D.Frame^);
    Exit;
  B1022:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1026;
    D.Invoke(D.Target(1),20);
    Exit;
  B1026:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1027, B1035, B1039, B1043, B1049, B1053, B1059, B1060;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1027: goto B1027;
      1035: goto B1035;
      1039: goto B1039;
      1043: goto B1043;
      1049: goto B1049;
      1053: goto B1053;
      1059: goto B1059;
      1060: goto B1060;
    else D.Trap('invalid continuation') end;
  B1027:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1039); goto B1039 end else begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1039:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1043;
    D.Invoke(D.Target(1),19);
    Exit;
  B1043:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1049;
    D.Enter(22,D.Frame^);
    Exit;
  B1049:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1053;
    D.Invoke(D.Target(1),20);
    Exit;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1060); goto B1060 end else begin D.Step(1059); goto B1059 end;
  B1059:
    PC := 1060;
    D.Enter(15,D.Frame^);
    Exit;
  B1060:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1061, B1069, B1073, B1077, B1083, B1087;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1061: goto B1061;
      1069: goto B1069;
      1073: goto B1073;
      1077: goto B1077;
      1083: goto B1083;
      1087: goto B1087;
    else D.Trap('invalid continuation') end;
  B1061:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1073); goto B1073 end else begin D.Step(1069); goto B1069 end;
  B1069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  B1073:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1077;
    D.Invoke(D.Target(1),19);
    Exit;
  B1077:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1083;
    D.Enter(22,D.Frame^);
    Exit;
  B1083:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1087;
    D.Invoke(D.Target(1),20);
    Exit;
  B1087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1088, B1101, B1102, B1106, B1120, B1123, B1129, B1132, B1136, B1140;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1088: goto B1088;
      1101: goto B1101;
      1102: goto B1102;
      1106: goto B1106;
      1120: goto B1120;
      1123: goto B1123;
      1129: goto B1129;
      1132: goto B1132;
      1136: goto B1136;
      1140: goto B1140;
    else D.Trap('invalid continuation') end;
  B1088:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(1102); goto B1102 end else begin D.Step(1101); goto B1101 end;
  B1101:
    D.ReturnFrame();
    Exit;
  B1102:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1106;
    D.Invoke(D.Target(1),19);
    Exit;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (6));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v5 <> v7);
    if v8=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1120); goto B1120 end;
  B1120:
    D.Trap('TRAP 72');
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1129); goto B1129 end;
  B1129:
    D.Trap('TRAP 72');
    Exit;
  B1132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1136;
    D.Enter(20,D.Frame^);
    Exit;
  B1136:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1140;
    D.Invoke(D.Target(1),20);
    Exit;
  B1140:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1141, B1152, B1153, B1157, B1171, B1174, B1179, B1183;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1141: goto B1141;
      1152: goto B1152;
      1153: goto B1153;
      1157: goto B1157;
      1171: goto B1171;
      1174: goto B1174;
      1179: goto B1179;
      1183: goto B1183;
    else D.Trap('invalid continuation') end;
  B1141:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1152); goto B1152 end;
  B1152:
    D.ReturnFrame();
    Exit;
  B1153:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1157;
    D.Invoke(D.Target(1),19);
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (6));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := Ord(v6 = 2147483520);
    if v7=0 then begin D.Step(1174); goto B1174 end else begin D.Step(1171); goto B1171 end;
  B1171:
    D.Trap('TRAP 72');
    Exit;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1179;
    D.Enter(20,D.Frame^);
    Exit;
  B1179:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1183;
    D.Invoke(D.Target(1),20);
    Exit;
  B1183:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1184, B1196, B1197, B1201, B1215, B1218, B1225, B1228, B1235, B1238, B1245, B1248, B1256, B1259, B1264, B1268;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1184: goto B1184;
      1196: goto B1196;
      1197: goto B1197;
      1201: goto B1201;
      1215: goto B1215;
      1218: goto B1218;
      1225: goto B1225;
      1228: goto B1228;
      1235: goto B1235;
      1238: goto B1238;
      1245: goto B1245;
      1248: goto B1248;
      1256: goto B1256;
      1259: goto B1259;
      1264: goto B1264;
      1268: goto B1268;
    else D.Trap('invalid continuation') end;
  B1184:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1196); goto B1196 end;
  B1196:
    D.ReturnFrame();
    Exit;
  B1197:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1201;
    D.Invoke(D.Target(1),19);
    Exit;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (6));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := Ord(v6 <> v7);
    if v8=0 then begin D.Step(1218); goto B1218 end else begin D.Step(1215); goto B1215 end;
  B1215:
    D.Trap('TRAP 72');
    Exit;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Global(5);
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(1228); goto B1228 end else begin D.Step(1225); goto B1225 end;
  B1225:
    D.Trap('TRAP 72');
    Exit;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1238); goto B1238 end else begin D.Step(1235); goto B1235 end;
  B1235:
    D.Trap('TRAP 72');
    Exit;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1248); goto B1248 end else begin D.Step(1245); goto B1245 end;
  B1245:
    D.Trap('TRAP 72');
    Exit;
  B1248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Global(5);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1259); goto B1259 end else begin D.Step(1256); goto B1256 end;
  B1256:
    D.Trap('TRAP 72');
    Exit;
  B1259:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1264;
    D.Enter(20,D.Frame^);
    Exit;
  B1264:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1268;
    D.Invoke(D.Target(1),20);
    Exit;
  B1268:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1269, B1283, B1286, B1294, B1299, B1303, B1313, B1360, B1362, B1368, B1379, B1386, B1392, B1400, B1404;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28: LongInt;
  begin
    case PC of
      1269: goto B1269;
      1283: goto B1283;
      1286: goto B1286;
      1294: goto B1294;
      1299: goto B1299;
      1303: goto B1303;
      1313: goto B1313;
      1360: goto B1360;
      1362: goto B1362;
      1368: goto B1368;
      1379: goto B1379;
      1386: goto B1386;
      1392: goto B1392;
      1400: goto B1400;
      1404: goto B1404;
    else D.Trap('invalid continuation') end;
  B1269:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1286); goto B1286 end else begin D.Step(1283); goto B1283 end;
  B1283:
    D.Trap('TRAP 72');
    Exit;
  B1286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (6));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1299); goto B1299 end else begin D.Step(1294); goto B1294 end;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1299:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1303;
    D.Invoke(D.Target(1),19);
    Exit;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (6));
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1362); goto B1362 end else begin D.Step(1313); goto B1313 end;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) - (6));
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    D.Words[D.Check(Int64(v12)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v15)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v18)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+8)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v21)+2)] := v22;
    v23 := D.Words[D.Check(D.Frame^+8)];
    v24 := D.Global(5);
    D.Words[D.Check(Int64(v23)+1)] := v24;
    v25 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v25)+4)] := v25;
    v26 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v26)+5)] := v26;
    v27 := D.Check(D.Frame^+8);
    v28 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v27);
    D.ResultWord(v28);
    PC := 1360;
    D.Enter(20,D.Frame^);
    Exit;
  B1360:
    begin D.Step(1303); goto B1303 end;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1368); goto B1368 end;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1400); goto B1400 end else begin D.Step(1386); goto B1386 end;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(v2);
    PC := 1392;
    D.Enter(19,D.Frame^);
    Exit;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (6));
    Inc(D.Words[D.Check(v1)],v4);
    begin D.Step(1303); goto B1303 end;
  B1400:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1404;
    D.Invoke(D.Target(1),20);
    Exit;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1409, B1423, B1426, B1430, B1439, B1444, B1449, B1456, B1466, B1513, B1515, B1526, B1533, B1545, B1551, B1556, B1567, B1574, B1586, B1594, B1641, B1643, B1650, B1655, B1659, B1661, B1667, B1675, B1680, B1688, B1692;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1409: goto B1409;
      1423: goto B1423;
      1426: goto B1426;
      1430: goto B1430;
      1439: goto B1439;
      1444: goto B1444;
      1449: goto B1449;
      1456: goto B1456;
      1466: goto B1466;
      1513: goto B1513;
      1515: goto B1515;
      1526: goto B1526;
      1533: goto B1533;
      1545: goto B1545;
      1551: goto B1551;
      1556: goto B1556;
      1567: goto B1567;
      1574: goto B1574;
      1586: goto B1586;
      1594: goto B1594;
      1641: goto B1641;
      1643: goto B1643;
      1650: goto B1650;
      1655: goto B1655;
      1659: goto B1659;
      1661: goto B1661;
      1667: goto B1667;
      1675: goto B1675;
      1680: goto B1680;
      1688: goto B1688;
      1692: goto B1692;
    else D.Trap('invalid continuation') end;
  B1409:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1423); goto B1423 end;
  B1423:
    D.Trap('TRAP 72');
    Exit;
  B1426:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1430;
    D.Invoke(D.Target(1),19);
    Exit;
  B1430:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (6));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1449); goto B1449 end else begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1444;
    D.Enter(20,D.Frame^);
    Exit;
  B1444:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(1688); goto B1688 end;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1688); goto B1688 end else begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (6));
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1515); goto B1515 end else begin D.Step(1466); goto B1466 end;
  B1466:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := LongInt(Int64(v8) - (6));
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+0)] := v11;
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+2)];
    D.Words[D.Check(Int64(v12)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v15)+3)] := v16;
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+2)];
    v19 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v18)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := D.Words[D.Check(Int64(v20)+3)];
    v22 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v21)+2)] := v22;
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v23)+4)] := v23;
    v24 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v24)+5)] := v24;
    v25 := D.Words[D.Check(D.Frame^+7)];
    v26 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v25)+1)] := v26;
    v27 := D.Check(D.Frame^+7);
    v28 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v27);
    D.ResultWord(v28);
    PC := 1513;
    D.Enter(20,D.Frame^);
    Exit;
  B1513:
    begin D.Step(1688); goto B1688 end;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(1556); goto B1556 end else begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1556); goto B1556 end else begin D.Step(1533); goto B1533 end;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) + (6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := Ord(v7 = v8);
    if v9=0 then begin D.Step(1556); goto B1556 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.ResultWord(v2);
    PC := 1551;
    D.Enter(19,D.Frame^);
    Exit;
  B1551:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1688); goto B1688 end;
  B1556:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := Ord(v5 = v7);
    if v8=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1567); goto B1567 end;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1574); goto B1574 end;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v6) - (v7));
    v9 := Ord(v8 > 0);
    if v9=0 then begin D.Step(1643); goto B1643 end else begin D.Step(1586); goto B1586 end;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    PC := 1594;
    D.Enter(19,D.Frame^);
    Exit;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) - (v9));
    D.Words[D.Check(Int64(v4)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    D.Words[D.Check(Int64(v13)+2)] := v15;
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v16)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := D.Words[D.Check(Int64(v18)+2)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v19)+3)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+3)];
    v23 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v22)+2)] := v23;
    v24 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v24)+4)] := v24;
    v25 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v25)+5)] := v25;
    v26 := D.Words[D.Check(D.Frame^+7)];
    v27 := D.Check(D.Frame^+7);
    D.Words[D.Check(Int64(v26)+1)] := v27;
    v28 := D.Check(D.Frame^+7);
    v29 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v28);
    D.ResultWord(v29);
    PC := 1641;
    D.Enter(20,D.Frame^);
    Exit;
  B1641:
    begin D.Step(1688); goto B1688 end;
  B1643:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+9);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1650;
    D.Enter(22,D.Frame^);
    Exit;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1661); goto B1661 end else begin D.Step(1655); goto B1655 end;
  B1655:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1659;
    D.Invoke(D.Target(1),20);
    Exit;
  B1659:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(1675); goto B1675 end else begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ForwardWords(v1,v3,v5);
    begin D.Step(1680); goto B1680 end;
  B1675:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,v3,v4);
    begin D.Step(1680); goto B1680 end;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1688;
    D.Enter(20,D.Frame^);
    Exit;
  B1688:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1692;
    D.Invoke(D.Target(1),20);
    Exit;
  B1692:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1694, B1701, B1710, B1716, B1725, B1727, B1733, B1734;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1694: goto B1694;
      1701: goto B1701;
      1710: goto B1710;
      1716: goto B1716;
      1725: goto B1725;
      1727: goto B1727;
      1733: goto B1733;
      1734: goto B1734;
    else D.Trap('invalid continuation') end;
  B1694:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1716); goto B1716 end else begin D.Step(1701); goto B1701 end;
  B1701:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 1710;
    D.Enter(1,D.Frame^);
    Exit;
  B1710:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) * (v3));
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v6);
    PC := 1725;
    D.Enter(9,D.Frame^);
    Exit;
  B1725:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1733); goto B1733 end else begin D.Step(1727); goto B1727 end;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1733:
    PC := 1734;
    D.Enter(15,D.Frame^);
    Exit;
  B1734:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1735, B1740, B1746, B1751, B1753, B1757;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1735: goto B1735;
      1740: goto B1740;
      1746: goto B1746;
      1751: goto B1751;
      1753: goto B1753;
      1757: goto B1757;
    else D.Trap('invalid continuation') end;
  B1735:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    PC := 1740;
    D.Invoke(D.Target(1),19);
    Exit;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1753); goto B1753 end else begin D.Step(1746); goto B1746 end;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1751;
    D.Enter(20,D.Frame^);
    Exit;
  B1751:
    begin D.Step(1740); goto B1740 end;
  B1753:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1757;
    D.Invoke(D.Target(1),20);
    Exit;
  B1757:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1758, B1768, B1771;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1758: goto B1758;
      1768: goto B1768;
      1771: goto B1771;
    else D.Trap('invalid continuation') end;
  B1758:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1771); goto B1771 end else begin D.Step(1768); goto B1768 end;
  B1768:
    D.Trap('TRAP 72');
    Exit;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (6));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1778, B1791, B1792, B1803, B1809, B1813, B1819, B1824, B1834, B1840, B1848, B1855, B1858, B1867, B1870, B1887, B1897;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1778: goto B1778;
      1791: goto B1791;
      1792: goto B1792;
      1803: goto B1803;
      1809: goto B1809;
      1813: goto B1813;
      1819: goto B1819;
      1824: goto B1824;
      1834: goto B1834;
      1840: goto B1840;
      1848: goto B1848;
      1855: goto B1855;
      1858: goto B1858;
      1867: goto B1867;
      1870: goto B1870;
      1887: goto B1887;
      1897: goto B1897;
    else D.Trap('invalid continuation') end;
  B1778:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1792); goto B1792 end else begin D.Step(1791); goto B1791 end;
  B1791:
    D.ReturnFrame();
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (6));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v4);
    PC := 1803;
    D.Invoke(D.Target(1),19);
    Exit;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1813); goto B1813 end else begin D.Step(1809); goto B1809 end;
  B1809:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1813); goto B1813 end;
  B1813:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1819); goto B1819 end;
  B1819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    begin D.Step(1834); goto B1834 end;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v2)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v6)+4)] := v8;
    begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1840); goto B1840 end;
  B1840:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v2)+5)] := v2;
    begin D.Step(1887); goto B1887 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1858); goto B1858 end else begin D.Step(1855); goto B1855 end;
  B1855:
    D.Trap('TRAP 72');
    Exit;
  B1858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 <> v6);
    if v7=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1867); goto B1867 end;
  B1867:
    D.Trap('TRAP 72');
    Exit;
  B1870:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v4)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v9)+5)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+4)] := v13;
    begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v5);
    PC := 1897;
    D.Invoke(D.Target(1),20);
    Exit;
  B1897:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1898, B1906, B1912, B1920, B1922, B1926;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1898: goto B1898;
      1906: goto B1906;
      1912: goto B1912;
      1920: goto B1920;
      1922: goto B1922;
      1926: goto B1926;
    else D.Trap('invalid continuation') end;
  B1898:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v3);
    PC := 1906;
    D.Invoke(D.Target(1),19);
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1912); goto B1912 end;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (6));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1920;
    D.Enter(11,D.Frame^);
    Exit;
  B1920:
    begin D.Step(1906); goto B1906 end;
  B1922:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1926;
    D.Invoke(D.Target(1),20);
    Exit;
  B1926:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1927, B1935, B1940, B1956;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1927: goto B1927;
      1935: goto B1935;
      1940: goto B1940;
      1956: goto B1956;
    else D.Trap('invalid continuation') end;
  B1927:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1935;
    D.Invoke(D.Target(1),18);
    Exit;
  B1935:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 21;
    begin D.Step(1940); goto B1940 end;
  B1940:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>21) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Global(6)] := v4;
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1940); goto B1940 end else begin D.Step(1956); goto B1956 end;
  B1956:
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    92..103: Routine15;
    104..139: Routine16;
    141..233: Routine14;
    234..307: Routine17;
    323..374: Routine18;
    381..409: Routine19;
    410..601: Routine20;
    602..772: Routine21;
    773..996: Routine22;
    1000..1026: Routine5;
    1027..1060: Routine1;
    1061..1087: Routine4;
    1088..1140: Routine6;
    1141..1183: Routine7;
    1184..1268: Routine2;
    1269..1404: Routine10;
    1409..1692: Routine9;
    1694..1734: Routine3;
    1735..1757: Routine8;
    1758..1771: Routine13;
    1778..1897: Routine11;
    1898..1926: Routine12;
    1927..1956: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
