unit ExAot395_pedMouse;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/pedMouse.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init395(var Image: TCodeModule);
procedure Run395(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init395(var Image: TCodeModule);
  const DataBytes: array[0..95] of Byte = (
    112,101,100,77,111,117,115,101,0,0,0,0,252,0,0,0,1,1,0,0,6,1,0,0,215,0,0,0,220,0,0,0,
    225,0,0,0,185,1,0,0,37,1,0,0,41,1,0,0,77,1,0,0,110,1,0,0,130,1,0,0,36,0,0,0,
    111,0,0,0,143,1,0,0,16,0,0,0,16,0,0,0,7,0,0,0,4,0,0,0,4,0,0,0,96,0,0,0);

  begin with Image do begin
    Name := 'pedMouse'; Path := Name+'.pas';
    Pool := 9; Procs := 9; Code := Procs;
    Multi := 3; Extra := 116;
    Globals := 28; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 46;
    Imports[2].Target := 72;
    Imports[3].Target := 55;
    Imports[4].Target := 58;
    Imports[5].Target := 50;
    Imports[6].Target := 0;
  end end;

procedure Run395(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B36, B53, B57, B62, B104, B107, B108;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      36: goto B36;
      53: goto B53;
      57: goto B57;
      62: goto B62;
      104: goto B104;
      107: goto B107;
      108: goto B108;
    else D.Trap('invalid continuation') end;
  B36:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Mask^;
    v5 := v4 and not (3);
    D.Mask^ := v5;
    D.Words[D.Check(D.Frame^+7)] := v4;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 <> 2147483520);
    if v8=0 then begin D.Step(57); goto B57 end else begin D.Step(53); goto B53 end;
  B53:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 57;
    D.Invoke(D.Target(1),12);
    Exit;
  B57:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(108); goto B108 end else begin D.Step(62); goto B62 end;
  B62:
    v1 := D.Words[D.Global(6)];
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(9)];
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Global(9)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := v4 and (31);
    D.Words[D.Global(9)] := v5;
    v6 := D.Words[D.Global(4)];
    v7 := D.Words[D.Global(8)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(v7)*3);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Global(8)];
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*3);
    v13 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    v14 := D.Words[D.Global(4)];
    v15 := D.Words[D.Global(8)];
    if (v15<0) or (v15>31) then D.Trap('range');
    v16 := D.Check(Int64(v14)+Int64(v15)*3);
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+4)];
    v19 := Ord(v18=0);
    if v19=0 then begin D.ResultWord(0); begin D.Step(107); goto B107 end end else begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(5)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B111, B121, B130, B136, B142, B145, B146, B148, B157, B179, B183, B185, B190, B194, B201, B206, B212, B215, B220, B225, B230, B234, B243, B249, B252, B257, B262, B267, B271, B278, B282, B291;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      111: goto B111;
      121: goto B121;
      130: goto B130;
      136: goto B136;
      142: goto B142;
      145: goto B145;
      146: goto B146;
      148: goto B148;
      157: goto B157;
      179: goto B179;
      183: goto B183;
      185: goto B185;
      190: goto B190;
      194: goto B194;
      201: goto B201;
      206: goto B206;
      212: goto B212;
      215: goto B215;
      220: goto B220;
      225: goto B225;
      230: goto B230;
      234: goto B234;
      243: goto B243;
      249: goto B249;
      252: goto B252;
      257: goto B257;
      262: goto B262;
      267: goto B267;
      271: goto B271;
      278: goto B278;
      282: goto B282;
      291: goto B291;
    else D.Trap('invalid continuation') end;
  B111:
    D.Reserve(9);
    v1 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Pool()+6;
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 130;
    D.Invoke(D.Target(5),1);
    Exit;
  B130:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(142); goto B142 end else begin D.Step(136); goto B136 end;
  B136:
    v1 := D.ExternalWord(D.Target(5),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B142:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(146); goto B146 end end else begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    begin D.Step(146); goto B146 end;
  B146:
    v1 := D.Argument();
    if v1=0 then begin D.Step(185); goto B185 end else begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(10)];
    if v3=0 then begin D.Step(179); goto B179 end else begin D.Step(157); goto B157 end;
  B157:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v3)],v4);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(8)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := LongInt(Int64(v7) + (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v8)],v9);
    begin D.Step(183); goto B183 end;
  B179:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 183;
    D.Enter(6,D.Frame^);
    Exit;
  B183:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    begin D.Step(185); goto B185 end;
  B185:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(121); goto B121 end else begin D.Step(190); goto B190 end;
  B190:
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 2;
    begin D.Step(194); goto B194 end;
  B194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(3)];
    v4 := v2 xor (v3);
    v5 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v4) shr (v1 and 31)));
    if v5=0 then begin D.Step(282); goto B282 end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    if v3=0 then begin D.Step(243); goto B243 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(230); goto B230 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B215:
    D.Words[D.Check(D.Frame^+9)] := 182;
    begin D.Step(234); goto B234 end;
  B220:
    D.Words[D.Check(D.Frame^+9)] := 182;
    begin D.Step(234); goto B234 end;
  B225:
    D.Words[D.Check(D.Frame^+9)] := 182;
    begin D.Step(234); goto B234 end;
  B230:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B234:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    begin D.Step(278); goto B278 end;
  B243:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((v1>=0) and (v1<=2));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(267); goto B267 end else begin D.Step(249); goto B249 end;
  B249:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B252:
    D.Words[D.Check(D.Frame^+9)] := 183;
    begin D.Step(271); goto B271 end;
  B257:
    D.Words[D.Check(D.Frame^+9)] := 183;
    begin D.Step(271); goto B271 end;
  B262:
    D.Words[D.Check(D.Frame^+9)] := 183;
    begin D.Step(271); goto B271 end;
  B267:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B271:
    v1 := D.Global(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] and not (1 shl v2);
    begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 282;
    D.Enter(6,D.Frame^);
    Exit;
  B282:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(194); goto B194 end else begin D.Step(291); goto B291 end;
  B291:
    begin D.Step(121); goto B121 end;
  end;
  procedure Routine1;
  label B293;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      293: goto B293;
    else D.Trap('invalid continuation') end;
  B293:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B297;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      297: goto B297;
    else D.Trap('invalid continuation') end;
  B297:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Global(5)];
    if (v6<0) or (v6>31) then D.Trap('range');
    v7 := D.Check(Int64(v5)+Int64(v6)*3);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Global(4)];
    v11 := D.Words[D.Global(5)];
    if (v11<0) or (v11>31) then D.Trap('range');
    v12 := D.Check(Int64(v10)+Int64(v11)*3);
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.Words[D.Check(Int64(v9)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Global(4)];
    v16 := D.Words[D.Global(5)];
    if (v16<0) or (v16>31) then D.Trap('range');
    v17 := D.Check(Int64(v15)+Int64(v16)*3);
    v18 := D.Words[D.Check(Int64(v17)+2)];
    D.Words[D.Check(Int64(v14)+0)] := v18;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B333, B346, B349, B361, B363;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      333: goto B333;
      346: goto B346;
      349: goto B349;
      361: goto B361;
      363: goto B363;
    else D.Trap('invalid continuation') end;
  B333:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(349); goto B349 end else begin D.Step(346); goto B346 end;
  B346:
    D.Trap('TRAP 72');
    Exit;
  B349:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := v2 and (31);
    D.Words[D.Global(5)] := v3;
    v4 := D.Words[D.Global(8)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(363); goto B363 end else begin D.Step(361); goto B361 end;
  B361:
    D.Words[D.Global(10)] := 0;
    begin D.Step(363); goto B363 end;
  B363:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B366, B379, B383;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      366: goto B366;
      379: goto B379;
      383: goto B383;
    else D.Trap('invalid continuation') end;
  B366:
    D.Reserve(1);
    v1 := D.Mask^;
    v2 := v1 and not (3);
    D.Mask^ := v2;
    D.Words[D.Check(D.Frame^+4)] := v1;
    v3 := D.Words[D.Global(5)];
    v4 := D.Words[D.Global(6)];
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(383); goto B383 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 383;
    D.Invoke(D.Target(1),15);
    Exit;
  B383:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Mask^ := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B386, B389, B396, B397;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      386: goto B386;
      389: goto B389;
      396: goto B396;
      397: goto B397;
    else D.Trap('invalid continuation') end;
  B386:
    D.Reserve(3);
    PC := 389;
    D.Enter(4,D.Frame^);
    Exit;
  B389:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 396;
    D.Enter(2,D.Frame^);
    Exit;
  B396:
    PC := 397;
    D.Enter(3,D.Frame^);
    Exit;
  B397:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B399, B404, B427, B431, B435, B439;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      399: goto B399;
      404: goto B404;
      427: goto B427;
      431: goto B431;
      435: goto B435;
      439: goto B439;
    else D.Trap('invalid continuation') end;
  B399:
    D.Reserve(3);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(404); goto B404 end;
  B404:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+4);
    D.Words[D.Check(Int64(v2)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+6)] := 1;
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v6)+3)] := 0;
    v7 := D.Words[D.Global(12)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 427;
    D.Invoke(D.Target(2),22);
    Exit;
  B427:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(435); goto B435 end else begin D.Step(431); goto B431 end;
  B431:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 439;
    D.Enter(6,D.Frame^);
    Exit;
  B439:
    begin D.Step(404); goto B404 end;
  end;
  procedure Routine0;
  label B441, B464, B470, B476, B486, B489, B492, B497, B500, B511, B519, B541, B562, B566, B570, B580, B588, B608, B619, B623, B627, B631, B642, B646, B650, B654;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      441: goto B441;
      464: goto B464;
      470: goto B470;
      476: goto B476;
      486: goto B486;
      489: goto B489;
      492: goto B492;
      497: goto B497;
      500: goto B500;
      511: goto B511;
      519: goto B519;
      541: goto B541;
      562: goto B562;
      566: goto B566;
      570: goto B570;
      580: goto B580;
      588: goto B588;
      608: goto B608;
      619: goto B619;
      623: goto B623;
      627: goto B627;
      631: goto B631;
      642: goto B642;
      646: goto B646;
      650: goto B650;
      654: goto B654;
    else D.Trap('invalid continuation') end;
  B441:
    D.Words[D.Global(11)] := 2147483520;
    D.Words[D.Global(12)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(15)] := v1;
    D.Words[D.Global(19)] := 2147483520;
    v2 := D.ExternalWord(D.Target(6),1);
    v3 := LongInt(Int64(v2) + (13));
    v4 := D.Global(14);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(v4);
    PC := 464;
    D.Invoke(D.Target(6),1);
    Exit;
  B464:
    v1 := D.ExternalWord(D.Target(6),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(476); goto B476 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.ExternalWord(D.Target(6),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B476:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := Ord(v3 <> 47);
    if v4=0 then begin D.Step(489); goto B489 end else begin D.Step(486); goto B486 end;
  B486:
    D.Trap('TRAP 72');
    Exit;
  B489:
    PC := 492;
    D.Invoke(D.Target(2),7);
    Exit;
  B492:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    D.Words[D.Global(17)] := 1;
    begin D.Step(497); goto B497 end;
  B497:
    D.Words[D.Global(18)] := 0;
    begin D.Step(500); goto B500 end;
  B500:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Global(15)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 47);
    if v5=0 then begin D.Step(541); goto B541 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Global(15)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(541); goto B541 end else begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(18)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Global(17)];
    v5 := D.Words[D.Global(15)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v6);
    v7 := D.Global(17);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Global(18);
    Inc(D.Words[D.Check(v8)],1);
    begin D.Step(500); goto B500 end;
  B541:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(18)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Global(19)];
    v4 := D.Global(12);
    v5 := D.Words[D.Global(16)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(63);
    D.ResultWord(0);
    PC := 562;
    D.Invoke(D.Target(2),11);
    Exit;
  B562:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    if v1=0 then begin D.Step(570); goto B570 end else begin D.Step(566); goto B566 end;
  B566:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B570:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Global(15)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(588); goto B588 end else begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Global(19)] := v1;
    v2 := D.Global(17);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(497); goto B497 end;
  B588:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 1;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 608;
    D.Invoke(D.Target(1),11);
    Exit;
  B608:
    v1 := D.Global(11);
    v2 := D.Token(0,8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(300);
    PC := 619;
    D.Invoke(D.Target(1),41);
    Exit;
  B619:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    if v1=0 then begin D.Step(627); goto B627 end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B627:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 631;
    D.Invoke(D.Target(1),2);
    Exit;
  B631:
    v1 := D.Global(11);
    v2 := D.Token(0,7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(300);
    PC := 642;
    D.Invoke(D.Target(1),41);
    Exit;
  B642:
    v1 := D.Argument();
    D.Words[D.Global(13)] := v1;
    if v1=0 then begin D.Step(650); goto B650 end else begin D.Step(646); goto B646 end;
  B646:
    v1 := D.Words[D.Global(13)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B650:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 654;
    D.Invoke(D.Target(1),2);
    Exit;
  B654:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..108: Routine6;
    111..291: Routine7;
    293..293: Routine1;
    297..297: Routine2;
    333..363: Routine3;
    366..383: Routine4;
    386..397: Routine5;
    399..439: Routine8;
    441..654: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
