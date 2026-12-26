unit ExAot793_chn;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pwb/chn.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init793(var Image: TCodeModule);
procedure Run793(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init793(var Image: TCodeModule);
  const DataBytes: array[0..255] of Byte = (
    99,104,110,0,58,32,37,100,32,37,100,92,110,0,0,0,37,49,53,115,0,0,0,0,32,45,32,37,45,49,53,115,
    0,0,0,0,32,58,32,37,100,32,37,100,32,37,100,92,110,0,0,0,37,51,115,45,37,45,49,53,115,0,0,0,
    92,110,0,0,59,92,110,0,36,92,110,0,99,104,110,32,60,115,116,101,109,62,32,91,45,99,118,105,116,121,93,0,
    37,115,92,110,0,0,0,0,32,32,32,32,32,32,32,32,0,0,0,0,37,52,115,32,37,45,49,52,115,0,0,0,
    37,115,0,0,37,99,92,110,0,0,0,0,46,99,111,110,0,0,0,0,46,112,119,98,0,0,0,0,67,114,101,97,
    116,101,32,110,101,119,32,109,111,100,101,108,32,63,0,0,37,115,32,37,37,115,92,110,0,0,0,0,87,114,105,116,
    101,32,109,111,100,105,102,105,101,100,32,109,111,100,101,108,32,63,0,0,76,2,0,0,28,0,0,0,39,0,0,0,
    52,0,0,0,74,1,0,0,89,1,0,0,6,2,0,0,3,0,0,0,8,0,0,0,2,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'chn'; Path := Name+'.pas';
    Pool := 53; Procs := 7; Code := Procs;
    Multi := 2; Extra := 16;
    Globals := 20; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 36;
    Imports[2].Target := 41;
    Imports[3].Target := 7;
    Imports[4].Target := 45;
    Imports[5].Target := 34;
    Imports[6].Target := 272;
    Imports[7].Target := 792;
  end end;

procedure Run793(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B28;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      28: goto B28;
    else D.Trap('invalid continuation') end;
  B28:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) * (25000));
    v4 := KronosDivide(v3,960,kdDiv);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B39, B45, B51;
  var v1, v2: LongInt;
  begin
    case PC of
      39: goto B39;
      45: goto B45;
      51: goto B51;
    else D.Trap('invalid continuation') end;
  B39:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(51); goto B51 end else begin D.Step(45); goto B45 end;
  B45:
    v1 := D.ExternalWord(D.Target(2),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B51:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B52, B78, B79, B88, B94, B100, B110, B112, B113, B123, B124, B136, B144, B145, B152, B153, B165, B177, B178, B187, B193, B202, B214, B216, B217, B224, B225, B234, B235, B242, B243, B248, B253, B267, B279, B282, B283, B288, B298, B308, B315, B318, B319, B329;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      52: goto B52;
      78: goto B78;
      79: goto B79;
      88: goto B88;
      94: goto B94;
      100: goto B100;
      110: goto B110;
      112: goto B112;
      113: goto B113;
      123: goto B123;
      124: goto B124;
      136: goto B136;
      144: goto B144;
      145: goto B145;
      152: goto B152;
      153: goto B153;
      165: goto B165;
      177: goto B177;
      178: goto B178;
      187: goto B187;
      193: goto B193;
      202: goto B202;
      214: goto B214;
      216: goto B216;
      217: goto B217;
      224: goto B224;
      225: goto B225;
      234: goto B234;
      235: goto B235;
      242: goto B242;
      243: goto B243;
      248: goto B248;
      253: goto B253;
      267: goto B267;
      279: goto B279;
      282: goto B282;
      283: goto B283;
      288: goto B288;
      298: goto B298;
      308: goto B308;
      315: goto B315;
      318: goto B318;
      319: goto B319;
      329: goto B329;
    else D.Trap('invalid continuation') end;
  B52:
    D.Reserve(14);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Global(4)];
    v4 := D.Check(D.Frame^+15);
    v5 := D.Check(D.Frame^+16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 78;
    D.Invoke(D.Target(2),8);
    Exit;
  B78:
    PC := 79;
    D.Enter(2,D.Frame^);
    Exit;
  B79:
    v1 := D.Pool()+1;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    PC := 88;
    D.Enter(1,D.Frame^);
    Exit;
  B88:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v3);
    PC := 94;
    D.Enter(1,D.Frame^);
    Exit;
  B94:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(1);
    PC := 100;
    D.Invoke(D.Target(6),12);
    Exit;
  B100:
    D.Release(2);
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 110;
    D.Invoke(D.Target(2),45);
    Exit;
  B110:
    v1 := D.Argument();
    if v1=0 then begin D.Step(318); goto B318 end else begin D.Step(112); goto B112 end;
  B112:
    PC := 113;
    D.Enter(2,D.Frame^);
    Exit;
  B113:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 123;
    D.Invoke(D.Target(2),18);
    Exit;
  B123:
    PC := 124;
    D.Enter(2,D.Frame^);
    Exit;
  B124:
    v1 := D.Pool()+4;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 136;
    D.Invoke(D.Target(6),12);
    Exit;
  B136:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 144;
    D.Invoke(D.Target(2),19);
    Exit;
  B144:
    PC := 145;
    D.Enter(2,D.Frame^);
    Exit;
  B145:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 152;
    D.Invoke(D.Target(2),6);
    Exit;
  B152:
    PC := 153;
    D.Enter(2,D.Frame^);
    Exit;
  B153:
    v1 := D.Pool()+6;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 165;
    D.Invoke(D.Target(6),12);
    Exit;
  B165:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+15);
    v3 := D.Check(D.Frame^+16);
    v4 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 177;
    D.Invoke(D.Target(2),22);
    Exit;
  B177:
    PC := 178;
    D.Enter(2,D.Frame^);
    Exit;
  B178:
    v1 := D.Pool()+9;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v3);
    PC := 187;
    D.Enter(1,D.Frame^);
    Exit;
  B187:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v3);
    PC := 193;
    D.Enter(1,D.Frame^);
    Exit;
  B193:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v3);
    D.ResultWord(2);
    PC := 202;
    D.Invoke(D.Target(6),12);
    Exit;
  B202:
    D.Release(3);
    D.Words[D.Global(5)] := 0;
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 214;
    D.Invoke(D.Target(2),43);
    Exit;
  B214:
    v1 := D.Argument();
    if v1=0 then begin D.Step(282); goto B282 end else begin D.Step(216); goto B216 end;
  B216:
    PC := 217;
    D.Enter(2,D.Frame^);
    Exit;
  B217:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 224;
    D.Invoke(D.Target(2),28);
    Exit;
  B224:
    PC := 225;
    D.Enter(2,D.Frame^);
    Exit;
  B225:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 234;
    D.Invoke(D.Target(2),36);
    Exit;
  B234:
    PC := 235;
    D.Enter(2,D.Frame^);
    Exit;
  B235:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 242;
    D.Invoke(D.Target(2),28);
    Exit;
  B242:
    PC := 243;
    D.Enter(2,D.Frame^);
    Exit;
  B243:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(253); goto B253 end else begin D.Step(248); goto B248 end;
  B248:
    D.Words[D.Global(5)] := 0;
    PC := 253;
    D.Invoke(D.Target(6),4);
    Exit;
  B253:
    v1 := D.Pool()+13;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 267;
    D.Invoke(D.Target(6),12);
    Exit;
  B267:
    D.Release(2);
    v1 := D.Global(5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+8);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 279;
    D.Invoke(D.Target(2),44);
    Exit;
  B279:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(216); goto B216 end else begin D.Step(282); goto B282 end;
  B282:
    PC := 283;
    D.Enter(2,D.Frame^);
    Exit;
  B283:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(298); goto B298 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Pool()+16;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 298;
    D.Invoke(D.Target(6),12);
    Exit;
  B298:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 308;
    D.Invoke(D.Target(6),12);
    Exit;
  B308:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 315;
    D.Invoke(D.Target(2),46);
    Exit;
  B315:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(112); goto B112 end else begin D.Step(318); goto B318 end;
  B318:
    PC := 319;
    D.Enter(2,D.Frame^);
    Exit;
  B319:
    v1 := D.Pool()+18;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 329;
    D.Invoke(D.Target(6),12);
    Exit;
  B329:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B330, B333, B341, B344;
  var v1: LongInt;
  begin
    case PC of
      330: goto B330;
      333: goto B333;
      341: goto B341;
      344: goto B344;
    else D.Trap('invalid continuation') end;
  B330:
    PC := 333;
    D.Invoke(D.Target(5),3);
    Exit;
  B333:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 341;
    D.Invoke(D.Target(5),4);
    Exit;
  B341:
    D.Finished^ := True;
    Exit;
  B344:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B345, B371, B373, B380, B392, B407, B409, B419, B424, B429, B433, B443, B457, B472, B475, B480, B483, B489, B494, B504, B507, B514, B517;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      345: goto B345;
      371: goto B371;
      373: goto B373;
      380: goto B380;
      392: goto B392;
      407: goto B407;
      409: goto B409;
      419: goto B419;
      424: goto B424;
      429: goto B429;
      433: goto B433;
      443: goto B443;
      457: goto B457;
      472: goto B472;
      475: goto B475;
      480: goto B480;
      483: goto B483;
      489: goto B489;
      494: goto B494;
      504: goto B504;
      507: goto B507;
      514: goto B514;
      517: goto B517;
    else D.Trap('invalid continuation') end;
  B345:
    D.Reserve(13);
    v1 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+12)] := v3;
    D.Words[D.Check(D.Frame^+13)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v4 := D.Check(D.Frame^+13);
    v5 := D.Check(D.Frame^+6);
    v6 := D.Words[D.Global(4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 371;
    D.Invoke(D.Target(2),41);
    Exit;
  B371:
    v1 := D.Argument();
    if v1=0 then begin D.Step(517); goto B517 end else begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 380;
    D.Invoke(D.Target(2),28);
    Exit;
  B380:
    v1 := D.Pool()+24;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 392;
    D.Invoke(D.Target(6),12);
    Exit;
  B392:
    D.Release(1);
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+14);
    v3 := D.Check(D.Frame^+8);
    v4 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(79);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 407;
    D.Invoke(D.Target(2),37);
    Exit;
  B407:
    v1 := D.Argument();
    if v1=0 then begin D.Step(475); goto B475 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(79);
    PC := 419;
    D.Invoke(D.Target(2),18);
    Exit;
  B419:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 3);
    if v2=0 then begin D.Step(429); goto B429 end else begin D.Step(424); goto B424 end;
  B424:
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 429;
    D.Invoke(D.Target(6),4);
    Exit;
  B429:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(443); goto B443 end else begin D.Step(433); goto B433 end;
  B433:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Pool()+26;
    D.ResultWord(v2);
    D.ResultWord(8);
    PC := 443;
    D.Invoke(D.Target(6),3);
    Exit;
  B443:
    v1 := D.Pool()+29;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 457;
    D.Invoke(D.Target(6),12);
    Exit;
  B457:
    D.Release(2);
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+14);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 472;
    D.Invoke(D.Target(2),38);
    Exit;
  B472:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(409); goto B409 end else begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(483); goto B483 end else begin D.Step(480); goto B480 end;
  B480:
    PC := 483;
    D.Invoke(D.Target(6),4);
    Exit;
  B483:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+16)] := 67;
    begin D.Step(489); goto B489 end;
  B489:
    D.ResultWord(45);
    PC := 494;
    D.Invoke(D.Target(6),1);
    Exit;
  B494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(489); goto B489 end else begin D.Step(504); goto B504 end;
  B504:
    PC := 507;
    D.Invoke(D.Target(6),4);
    Exit;
  B507:
    v1 := D.Check(D.Frame^+13);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 514;
    D.Invoke(D.Target(2),42);
    Exit;
  B514:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(373); goto B373 end else begin D.Step(517); goto B517 end;
  B517:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B518, B529, B531, B533, B545, B547, B552, B561, B563, B572, B584;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      518: goto B518;
      529: goto B529;
      531: goto B531;
      533: goto B533;
      545: goto B545;
      547: goto B547;
      552: goto B552;
      561: goto B561;
      563: goto B563;
      572: goto B572;
      584: goto B584;
    else D.Trap('invalid continuation') end;
  B518:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(45);
    D.ResultWord(121);
    PC := 529;
    D.Invoke(D.Target(4),3);
    Exit;
  B529:
    v1 := D.Argument();
    if v1=0 then begin D.Step(533); goto B533 end else begin D.Step(531); goto B531 end;
  B531:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B533:
    v1 := D.Pool()+32;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 545;
    D.Invoke(D.Target(5),5);
    Exit;
  B545:
    D.Release(1);
    begin D.Step(547); goto B547 end;
  B547:
    v1 := D.Global(10);
    D.ResultWord(v1);
    PC := 552;
    D.Invoke(D.Target(8),1);
    Exit;
  B552:
    v1 := D.Words[D.Global(10)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 78);
    if v3=0 then begin D.Step(563); goto B563 end else begin D.Step(561); goto B561 end;
  B561:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B563:
    v1 := D.Words[D.Global(10)];
    v2 := v1 and not (32);
    v3 := Ord(v2 = 89);
    if v3=0 then begin D.Step(547); goto B547 end else begin D.Step(572); goto B572 end;
  B572:
    v1 := D.Pool()+33;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 584;
    D.Invoke(D.Target(5),5);
    Exit;
  B584:
    D.Release(1);
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B588, B597, B605, B613, B621, B629, B631, B636, B638, B639, B642, B688, B708, B713, B719, B722, B725, B745, B751, B754, B756, B764, B770, B789, B795, B798, B801, B804, B805, B806, B808, B815, B818, B824, B827, B830, B837, B843, B846, B849, B850, B853, B854;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      588: goto B588;
      597: goto B597;
      605: goto B605;
      613: goto B613;
      621: goto B621;
      629: goto B629;
      631: goto B631;
      636: goto B636;
      638: goto B638;
      639: goto B639;
      642: goto B642;
      688: goto B688;
      708: goto B708;
      713: goto B713;
      719: goto B719;
      722: goto B722;
      725: goto B725;
      745: goto B745;
      751: goto B751;
      754: goto B754;
      756: goto B756;
      764: goto B764;
      770: goto B770;
      789: goto B789;
      795: goto B795;
      798: goto B798;
      801: goto B801;
      804: goto B804;
      805: goto B805;
      806: goto B806;
      808: goto B808;
      815: goto B815;
      818: goto B818;
      824: goto B824;
      827: goto B827;
      830: goto B830;
      837: goto B837;
      843: goto B843;
      846: goto B846;
      849: goto B849;
      850: goto B850;
      853: goto B853;
      854: goto B854;
    else D.Trap('invalid continuation') end;
  B588:
    D.Words[D.Global(4)] := 2147483520;
    D.ResultWord(45);
    D.ResultWord(99);
    PC := 597;
    D.Invoke(D.Target(4),3);
    Exit;
  B597:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(45);
    D.ResultWord(118);
    PC := 605;
    D.Invoke(D.Target(4),3);
    Exit;
  B605:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.ResultWord(45);
    D.ResultWord(105);
    PC := 613;
    D.Invoke(D.Target(4),3);
    Exit;
  B613:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    D.ResultWord(45);
    D.ResultWord(116);
    PC := 621;
    D.Invoke(D.Target(4),3);
    Exit;
  B621:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 629;
    D.Invoke(D.Target(4),3);
    Exit;
  B629:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(636); goto B636 end end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(636); goto B636 end;
  B636:
    v1 := D.Argument();
    if v1=0 then begin D.Step(642); goto B642 end else begin D.Step(638); goto B638 end;
  B638:
    PC := 639;
    D.Enter(4,D.Frame^);
    Exit;
  B639:
    D.Finished^ := True;
    Exit;
  B642:
    v1 := D.Words[D.Global(2)];
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    if (v7<0) or (v7>31) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (4));
    v9 := SarLongInt(v8,2 and 31);
    D.ForwardWords(v1,v6,v9);
    v10 := D.Words[D.Global(3)];
    v11 := D.Words[D.Global(2)];
    D.ForwardWords(v10,v11,8);
    v12 := D.Reserve(2);
    v13 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v12)+1)] := v13;
    D.Words[D.Check(Int64(v12)+0)] := 31;
    v14 := D.Pool()+35;
    v15 := -(1);
    D.ResultWord(v14);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v15);
    PC := 688;
    D.Invoke(D.Target(3),5);
    Exit;
  B688:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 31;
    v3 := D.Pool()+37;
    v4 := -(1);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 708;
    D.Invoke(D.Target(3),5);
    Exit;
  B708:
    D.Release(2);
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(756); goto B756 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 719;
    D.Enter(6,D.Frame^);
    Exit;
  B719:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(725); goto B725 end else begin D.Step(722); goto B722 end;
  B722:
    D.Finished^ := True;
    Exit;
  B725:
    v1 := D.Global(4);
    v2 := D.ExternalWord(D.Target(4),2);
    v3 := D.ExternalWord(D.Target(4),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 745;
    D.Invoke(D.Target(2),1);
    Exit;
  B745:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(795); goto B795 end else begin D.Step(751); goto B751 end;
  B751:
    D.Trap('TRAP 72');
    Exit;
  B754:
    begin D.Step(795); goto B795 end;
  B756:
    v1 := D.Global(4);
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 764;
    D.Invoke(D.Target(2),13);
    Exit;
  B764:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(795); goto B795 end else begin D.Step(770); goto B770 end;
  B770:
    v1 := D.ExternalWord(D.Target(2),3);
    v2 := D.Pool()+44;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 789;
    D.Invoke(D.Target(5),7);
    Exit;
  B789:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B795:
    v1 := D.Words[D.Global(6)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(806); goto B806 end end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Words[D.Global(8)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(806); goto B806 end end else begin D.Step(801); goto B801 end;
  B801:
    v1 := D.Words[D.Global(7)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(805); goto B805 end end else begin D.Step(804); goto B804 end;
  B804:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    begin D.Step(805); goto B805 end;
  B805:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Argument();
    if v1=0 then begin D.Step(846); goto B846 end else begin D.Step(808); goto B808 end;
  B808:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 815;
    D.Invoke(D.Target(1),1);
    Exit;
  B815:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(846); goto B846 end else begin D.Step(818); goto B818 end;
  B818:
    v1 := D.Pool()+47;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 824;
    D.Enter(6,D.Frame^);
    Exit;
  B824:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(830); goto B830 end else begin D.Step(827); goto B827 end;
  B827:
    D.Finished^ := True;
    Exit;
  B830:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 837;
    D.Invoke(D.Target(2),14);
    Exit;
  B837:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(846); goto B846 end else begin D.Step(843); goto B843 end;
  B843:
    D.Trap('TRAP 72');
    Exit;
  B846:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(850); goto B850 end else begin D.Step(849); goto B849 end;
  B849:
    PC := 850;
    D.Enter(3,D.Frame^);
    Exit;
  B850:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(854); goto B854 end else begin D.Step(853); goto B853 end;
  B853:
    PC := 854;
    D.Enter(5,D.Frame^);
    Exit;
  B854:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    28..28: Routine1;
    39..51: Routine2;
    52..329: Routine3;
    330..344: Routine4;
    345..517: Routine5;
    518..584: Routine6;
    588..854: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
