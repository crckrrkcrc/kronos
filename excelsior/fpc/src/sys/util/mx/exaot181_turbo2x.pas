unit ExAot181_turbo2x;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from mx/turbo2x.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init181(var Image: TCodeModule);
procedure Run181(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init181(var Image: TCodeModule);
  const DataBytes: array[0..323] of Byte = (
    116,117,114,98,111,50,120,0,243,204,201,219,203,207,205,32,205,206,207,199,207,32,207,219,201,194,207,203,0,0,0,0,
    32,108,105,110,101,115,32,37,100,32,32,32,116,105,109,101,32,32,37,36,50,100,99,112,32,43,32,37,36,50,100,105,
    111,32,32,32,34,37,115,46,115,121,109,34,0,0,0,0,32,108,105,110,101,115,32,37,100,32,32,32,116,105,109,101,
    32,32,37,36,50,100,99,112,32,43,32,37,36,50,100,105,111,32,32,32,34,37,115,46,99,111,100,34,32,37,100,32,
    119,111,114,100,115,0,0,0,37,52,100,32,32,110,111,32,101,114,114,111,114,115,32,32,37,115,0,0,37,52,100,32,
    32,32,49,32,101,114,114,111,114,32,32,32,37,115,0,0,37,52,100,32,32,37,50,100,32,101,114,114,111,114,115,32,
    32,37,115,0,37,45,49,54,46,49,54,115,32,37,115,0,32,37,115,32,32,34,37,115,34,0,0,0,37,49,54,99,
    32,37,115,0,109,120,70,76,65,71,83,0,109,120,79,85,84,0,0,0,0,0,0,0,109,120,69,82,82,76,73,77,
    0,0,0,0,109,120,67,80,85,0,0,0,232,2,0,0,40,0,0,0,56,0,0,0,61,0,0,0,111,0,0,0,
    186,0,0,0,81,1,0,0,134,1,0,0,152,1,0,0,70,2,0,0,3,0,0,0,32,0,0,0,2,0,0,0,
    20,0,0,0);

  begin with Image do begin
    Name := 'turbo2x'; Path := Name+'.pas';
    Pool := 67; Procs := 10; Code := Procs;
    Multi := 2; Extra := 52;
    Globals := 28; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 22;
    Imports[1].Target := 52;
    Imports[2].Target := 30;
    Imports[3].Target := 45;
    Imports[4].Target := 43;
    Imports[5].Target := 7;
    Imports[6].Target := 44;
    Imports[7].Target := 37;
    Imports[8].Target := 46;
    Imports[9].Target := 34;
  end end;

procedure Run181(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B40, B45, B55;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      40: goto B40;
      45: goto B45;
      55: goto B55;
    else D.Trap('invalid continuation') end;
  B40:
    D.SaveValues();
    D.ResultWord(0);
    PC := 45;
    D.Invoke(D.Target(5),27);
    Exit;
  B45:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(4),16);
    D.Store(v5);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 55;
    D.IndirectCall();
    Exit;
  B55:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B56;
  var v1, v2: LongInt;
  begin
    case PC of
      56: goto B56;
    else D.Trap('invalid continuation') end;
  B56:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B61, B67, B84, B91, B105, B110;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      61: goto B61;
      67: goto B67;
      84: goto B84;
      91: goto B91;
      105: goto B105;
      110: goto B110;
    else D.Trap('invalid continuation') end;
  B61:
    D.SaveValues();
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(110); goto B110 end else begin D.Step(67); goto B67 end;
  B67:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^-4)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^-3)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.ExternalWord(D.Target(4),17);
    D.Store(v8);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 84;
    D.IndirectCall();
    Exit;
  B84:
    D.Release(1);
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(10)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(110); goto B110 end else begin D.Step(91); goto B91 end;
  B91:
    v1 := D.Pool()+2;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(4),16);
    D.Store(v3);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 105;
    D.IndirectCall();
    Exit;
  B105:
    v1 := D.Words[D.Global(6)];
    v2 := D.Token(0,2);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(110); goto B110 end;
  B110:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B111, B127, B132, B138, B157, B160, B183;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      111: goto B111;
      127: goto B127;
      132: goto B132;
      138: goto B138;
      157: goto B157;
      160: goto B160;
      183: goto B183;
    else D.Trap('invalid continuation') end;
  B111:
    v1 := D.Words[D.Global(11)];
    v2 := KronosDivide(v1,1000,kdDiv);
    D.Words[D.Global(11)] := v2;
    v3 := D.Words[D.Global(12)];
    v4 := KronosDivide(v3,1000,kdDiv);
    D.Words[D.Global(12)] := v4;
    v5 := D.Words[D.Global(11)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(132); goto B132 end else begin D.Step(127); goto B127 end;
  B127:
    D.Words[D.Global(11)] := 1;
    v1 := D.Global(12);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(132); goto B132 end;
  B132:
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(160); goto B160 end else begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Pool()+8;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    v4 := D.Words[D.Global(11)];
    D.Store(v4);
    v5 := D.Words[D.Global(12)];
    D.Store(v5);
    v6 := D.ExternalWord(D.Target(8),6);
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(44);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 157;
    D.Enter(1,D.Frame^);
    Exit;
  B157:
    D.Release(4);
    D.ReturnFrame();
    Exit;
  B160:
    v1 := D.Pool()+20;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    v4 := D.Words[D.Global(11)];
    D.Store(v4);
    v5 := D.Words[D.Global(12)];
    D.Store(v5);
    v6 := D.ExternalWord(D.Target(8),6);
    D.Store(v6);
    v7 := D.ExternalWord(D.Target(8),8);
    D.Store(v7);
    D.ResultWord(v1);
    D.ResultWord(53);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 183;
    D.Enter(1,D.Frame^);
    Exit;
  B183:
    D.Release(5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B186, B194, B198, B204, B216, B222, B229, B242, B246, B269, B273, B278, B301, B305, B331, B333;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      186: goto B186;
      194: goto B194;
      198: goto B198;
      204: goto B204;
      216: goto B216;
      222: goto B222;
      229: goto B229;
      242: goto B242;
      246: goto B246;
      269: goto B269;
      273: goto B273;
      278: goto B278;
      301: goto B301;
      305: goto B305;
      331: goto B331;
      333: goto B333;
    else D.Trap('invalid continuation') end;
  B186:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Global(7)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(198); goto B198 end else begin D.Step(194); goto B194 end;
  B194:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.ReturnFrame();
    Exit;
  B198:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    PC := 204;
    D.IndirectCall();
    Exit;
  B204:
    v1 := D.ExternalWord(D.Target(4),6);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v2)+5)];
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 216;
    D.IndirectCall();
    Exit;
  B216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(229); goto B229 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    D.Bytes[D.ByteIndex(v5,v3)] := Byte(0);
    begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+6)] := v2;
    v3 := D.Global(8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(8)];
    v5 := v4 and (63);
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(333); goto B333 end else begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(273); goto B273 end else begin D.Step(246); goto B246 end;
  B246:
    v1 := D.Pool()+34;
    v2 := D.Reserve(2);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.RestoreValues(v3);
    v6 := D.ExternalWord(D.Target(4),16);
    D.Store(v6);
    D.ResultWord(1);
    PC := 269;
    D.IndirectCall();
    Exit;
  B269:
    D.Release(2);
    begin D.Step(333); goto B333 end;
  B273:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(305); goto B305 end else begin D.Step(278); goto B278 end;
  B278:
    v1 := D.Pool()+39;
    v2 := D.Reserve(2);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.RestoreValues(v3);
    v6 := D.ExternalWord(D.Target(4),16);
    D.Store(v6);
    D.ResultWord(1);
    PC := 301;
    D.IndirectCall();
    Exit;
  B301:
    D.Release(2);
    begin D.Step(333); goto B333 end;
  B305:
    v1 := D.Pool()+44;
    v2 := D.Reserve(3);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(19);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    v6 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+2)] := v6;
    D.RestoreValues(v3);
    v7 := D.ExternalWord(D.Target(4),16);
    D.Store(v7);
    D.ResultWord(2);
    PC := 331;
    D.IndirectCall();
    Exit;
  B331:
    D.Release(3);
    begin D.Step(333); goto B333 end;
  B333:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B337, B345, B349, B352, B360, B365, B387, B389;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      337: goto B337;
      345: goto B345;
      349: goto B349;
      352: goto B352;
      360: goto B360;
      365: goto B365;
      387: goto B387;
      389: goto B389;
    else D.Trap('invalid continuation') end;
  B337:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(384) shr (v1 and 31)));
    if v2=0 then begin D.Step(352); goto B352 end else begin D.Step(345); goto B345 end;
  B345:
    D.ResultWord(2);
    PC := 349;
    D.Invoke(D.Target(6),5);
    Exit;
  B349:
    v1 := D.Words[D.Global(11)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Global(11)] := v3;
    begin D.Step(352); goto B352 end;
  B352:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 360;
    D.Invoke(D.Target(10),1);
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(389); goto B389 end else begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Pool()+49;
    v2 := D.Reserve(2);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v5;
    D.RestoreValues(v3);
    v6 := D.ExternalWord(D.Target(4),16);
    D.Store(v6);
    D.ResultWord(1);
    PC := 387;
    D.IndirectCall();
    Exit;
  B387:
    D.Release(2);
    begin D.Step(389); goto B389 end;
  B389:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B390, B398, B402, B403, B407;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      390: goto B390;
      398: goto B398;
      402: goto B402;
      403: goto B403;
      407: goto B407;
    else D.Trap('invalid continuation') end;
  B390:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(403); goto B403 end else begin D.Step(398); goto B398 end;
  B398:
    D.ResultWord(2);
    PC := 402;
    D.Invoke(D.Target(6),5);
    Exit;
  B402:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 407;
    D.Invoke(D.Target(10),2);
    Exit;
  B407:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B408, B440, B451, B456, B458, B462, B468, B472, B495, B505, B531, B539, B542, B544, B548, B551, B555, B564, B568, B569, B573, B577, B581;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      408: goto B408;
      440: goto B440;
      451: goto B451;
      456: goto B456;
      458: goto B458;
      462: goto B462;
      468: goto B468;
      472: goto B472;
      495: goto B495;
      505: goto B505;
      531: goto B531;
      539: goto B539;
      542: goto B542;
      544: goto B544;
      548: goto B548;
      551: goto B551;
      555: goto B555;
      564: goto B564;
      568: goto B568;
      569: goto B569;
      573: goto B573;
      577: goto B577;
      581: goto B581;
    else D.Trap('invalid continuation') end;
  B408:
    D.Reserve(1);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 127;
    v4 := D.Pool()+52;
    D.ResultWord(v4);
    D.ResultWord(9);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(8),3);
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 440;
    D.Invoke(D.Target(1),4);
    Exit;
  B440:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := -(1);
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(458); goto B458 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 456;
    D.Invoke(D.Target(5),37);
    Exit;
  B456:
    begin D.Step(462); goto B462 end;
  B458:
    D.ResultWord(1);
    PC := 462;
    D.Invoke(D.Target(5),31);
    Exit;
  B462:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(472); goto B472 end else begin D.Step(468); goto B468 end;
  B468:
    D.ResultWord(1);
    PC := 472;
    D.Invoke(D.Target(5),31);
    Exit;
  B472:
    v1 := D.Pool()+55;
    v2 := D.Reserve(2);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    D.Words[D.Check(Int64(v3)+0)] := 32;
    v4 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    D.RestoreValues(v3);
    v5 := D.ExternalWord(D.Target(4),16);
    D.Store(v5);
    D.ResultWord(1);
    PC := 495;
    D.IndirectCall();
    Exit;
  B495:
    D.Release(2);
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(8)] := 0;
    D.ResultWord(2);
    PC := 505;
    D.Invoke(D.Target(6),5);
    Exit;
  B505:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    D.Words[D.Global(11)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Token(0,6);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Token(0,7);
    v6 := D.Token(0,3);
    v7 := D.Token(0,1);
    v8 := D.Words[D.Global(5)];
    v9 := D.Words[D.Global(4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 531;
    D.Invoke(D.Target(8),1);
    Exit;
  B531:
    D.Release(2);
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(542); goto B542 end end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Words[D.Global(9)];
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(542); goto B542 end;
  B542:
    v1 := D.Argument();
    if v1=0 then begin D.Step(551); goto B551 end else begin D.Step(544); goto B544 end;
  B544:
    D.ResultWord(2);
    PC := 548;
    D.Invoke(D.Target(6),5);
    Exit;
  B548:
    v1 := D.Words[D.Global(11)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.Words[D.Global(11)] := v3;
    begin D.Step(551); goto B551 end;
  B551:
    D.ResultWord(2);
    PC := 555;
    D.Invoke(D.Target(6),5);
    Exit;
  B555:
    v1 := D.Words[D.Global(12)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Words[D.Global(11)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Global(12)] := v5;
    v6 := D.Words[D.Global(9)];
    v7 := Ord(v6=0);
    if v7=0 then begin D.Step(573); goto B573 end else begin D.Step(564); goto B564 end;
  B564:
    D.ResultWord(1);
    PC := 568;
    D.Invoke(D.Target(5),28);
    Exit;
  B568:
    PC := 569;
    D.Enter(4,D.Frame^);
    Exit;
  B569:
    D.ResultWord(0);
    PC := 573;
    D.Invoke(D.Target(5),28);
    Exit;
  B573:
    D.ResultWord(0);
    PC := 577;
    D.Invoke(D.Target(5),31);
    Exit;
  B577:
    D.ResultWord(0);
    PC := 581;
    D.Invoke(D.Target(5),37);
    Exit;
  B581:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B582, B602, B604, B606, B611, B617, B620, B647, B651, B654, B660, B672, B678, B690, B696, B702, B704, B716, B722, B724, B734, B743;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      582: goto B582;
      602: goto B602;
      604: goto B604;
      606: goto B606;
      611: goto B611;
      617: goto B617;
      620: goto B620;
      647: goto B647;
      651: goto B651;
      654: goto B654;
      660: goto B660;
      672: goto B672;
      678: goto B678;
      690: goto B690;
      696: goto B696;
      702: goto B702;
      704: goto B704;
      716: goto B716;
      722: goto B722;
      724: goto B724;
      734: goto B734;
      743: goto B743;
    else D.Trap('invalid continuation') end;
  B582:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(8),4);
    D.Words[D.Global(5)] := v2;
    v3 := D.Pool()+57;
    v4 := D.Check(D.Frame^+4);
    D.ResultWord(v3);
    D.ResultWord(7);
    D.ResultWord(v4);
    PC := 602;
    D.Invoke(D.Target(7),4);
    Exit;
  B602:
    v1 := D.Argument();
    if v1=0 then begin D.Step(690); goto B690 end else begin D.Step(604); goto B604 end;
  B604:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(606); goto B606 end;
  B606:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(617); goto B617 end end else begin D.Step(611); goto B611 end;
  B611:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4=0);
    D.ResultWord(v5);
    begin D.Step(617); goto B617 end;
  B617:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(690); goto B690 end else begin D.Step(620); goto B620 end;
  B620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := v4 and not (32);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v11)],1);
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := Ord(v12 < 65);
    if v13<>0 then begin D.ResultWord(1); begin D.Step(651); goto B651 end end else begin D.Step(647); goto B647 end;
  B647:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 90);
    D.ResultWord(v2);
    begin D.Step(651); goto B651 end;
  B651:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(690); goto B690 end else begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(672); goto B672 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(606); goto B606 end;
  B672:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(690); goto B690 end else begin D.Step(678); goto B678 end;
  B678:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (65));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(606); goto B606 end;
  B690:
    D.Words[D.Check(D.Frame^+7)] := 97;
    D.Words[D.Check(D.Frame^+9)] := 122;
    begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(45);
    D.ResultWord(v1);
    PC := 702;
    D.Invoke(D.Target(7),3);
    Exit;
  B702:
    v1 := D.Argument();
    if v1=0 then begin D.Step(716); goto B716 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (97));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] and not (1 shl v3);
    begin D.Step(734); goto B734 end;
  B716:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(43);
    D.ResultWord(v1);
    PC := 722;
    D.Invoke(D.Target(7),3);
    Exit;
  B722:
    v1 := D.Argument();
    if v1=0 then begin D.Step(734); goto B734 end else begin D.Step(724); goto B724 end;
  B724:
    v1 := D.Global(5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (97));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Check(v1);
    if Cardinal(v3)>31 then D.Trap('set element');
    D.Words[v4] := D.Words[v4] or (1 shl v3);
    begin D.Step(734); goto B734 end;
  B734:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(696); goto B696 end else begin D.Step(743); goto B743 end;
  B743:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B744, B761, B772, B782, B803, B814, B817, B819, B828, B831, B835, B836, B844, B849, B856, B873, B887;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      744: goto B744;
      761: goto B761;
      772: goto B772;
      782: goto B782;
      803: goto B803;
      814: goto B814;
      817: goto B817;
      819: goto B819;
      828: goto B828;
      831: goto B831;
      835: goto B835;
      836: goto B836;
      844: goto B844;
      849: goto B849;
      856: goto B856;
      873: goto B873;
      887: goto B887;
    else D.Trap('invalid continuation') end;
  B744:
    D.Words[D.Global(6)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(14)] := v1;
    D.Words[D.Global(15)] := 2147483520;
    v2 := -(1);
    D.Words[D.Global(16)] := v2;
    D.ResultWord(0);
    PC := 761;
    D.Invoke(D.Target(5),27);
    Exit;
  B761:
    v1 := D.ExternalWord(D.Target(2),1);
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Global(13);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 772;
    D.Invoke(D.Target(7),4);
    Exit;
  B772:
    v1 := D.Argument();
    v2 := D.Pool()+59;
    v3 := D.Global(15);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 782;
    D.Invoke(D.Target(7),4);
    Exit;
  B782:
    v1 := D.Argument();
    v2 := D.Reserve(2);
    v3 := D.Pool()+61;
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v4 := D.Words[D.Global(13)];
    v5 := D.Words[D.Global(14)];
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Global(16)];
    v8 := D.Token(0,1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 803;
    D.Invoke(D.Target(10),3);
    Exit;
  B803:
    D.Release(2);
    v1 := D.Pool()+62;
    v2 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    PC := 814;
    D.Invoke(D.Target(7),5);
    Exit;
  B814:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(819); goto B819 end else begin D.Step(817); goto B817 end;
  B817:
    D.Words[D.Global(10)] := 8;
    begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Pool()+65;
    v2 := D.Global(4);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 828;
    D.Invoke(D.Target(7),5);
    Exit;
  B828:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(835); goto B835 end else begin D.Step(831); goto B831 end;
  B831:
    v1 := D.ExternalWord(D.Target(8),5);
    D.Words[D.Global(4)] := v1;
    begin D.Step(835); goto B835 end;
  B835:
    PC := 836;
    D.Enter(9,D.Frame^);
    Exit;
  B836:
    v1 := D.ExternalWord(D.Target(4),2);
    D.Store(v1);
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 844;
    D.IndirectCall();
    Exit;
  B844:
    v1 := D.ExternalWord(D.Target(4),3);
    D.Store(v1);
    PC := 849;
    D.IndirectCall();
    Exit;
  B849:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    v2 := D.Global(6);
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 856;
    D.Invoke(D.Target(3),1);
    Exit;
  B856:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := LongInt(Int64(v2) + (1));
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(256);
    D.ResultWord(1);
    PC := 873;
    D.Invoke(D.Target(3),3);
    Exit;
  B873:
    v1 := D.Words[D.Global(6)];
    v2 := D.Token(0,5);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    v4 := D.Words[D.Global(6)];
    v5 := D.Token(0,1);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    PC := 887;
    D.Enter(8,D.Frame^);
    Exit;
  B887:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    40..55: Routine1;
    56..56: Routine2;
    61..110: Routine3;
    111..183: Routine4;
    186..333: Routine5;
    337..389: Routine6;
    390..407: Routine7;
    408..581: Routine8;
    582..743: Routine9;
    744..887: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
