unit ExAot133_pmWM;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from graph/pmWM.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init133(var Image: TCodeModule);
procedure Run133(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init133(var Image: TCodeModule);
  const DataBytes: array[0..1083] of Byte = (
    112,109,87,77,0,0,0,0,113,2,0,0,92,2,0,0,125,2,0,0,101,2,0,0,100,3,0,0,128,3,0,0,
    153,3,0,0,204,3,0,0,84,10,0,0,91,10,0,0,96,10,0,0,101,10,0,0,108,10,0,0,80,5,0,0,
    0,0,0,0,16,4,0,0,239,0,0,0,145,4,0,0,129,0,0,0,81,5,0,0,129,0,0,0,129,0,0,0,
    129,0,0,0,255,0,0,0,85,5,0,0,0,0,0,0,1,4,0,0,0,0,0,0,1,4,0,0,63,0,0,0,
    33,4,0,0,33,0,0,0,33,4,0,0,33,0,0,0,127,5,0,0,127,0,0,0,65,0,0,0,253,1,0,0,
    5,1,0,0,5,1,0,0,247,7,0,0,20,4,0,0,28,4,0,0,16,4,0,0,16,4,0,0,240,7,0,0,
    146,4,0,0,0,0,0,0,0,0,0,0,146,4,0,0,0,0,0,0,0,0,0,0,146,4,0,0,0,0,0,0,
    0,0,0,0,146,4,0,0,0,0,0,0,8,7,0,0,153,2,0,0,91,1,0,0,109,1,0,0,255,1,0,0,
    128,3,0,0,191,6,0,0,161,7,0,0,161,4,0,0,161,1,0,0,191,2,0,0,192,1,0,0,96,0,0,0,
    48,4,0,0,48,4,0,0,96,6,0,0,240,3,0,0,184,1,0,0,28,0,0,0,14,0,0,0,7,0,0,0,
    2,0,0,0,255,7,0,0,1,4,0,0,193,5,0,0,129,5,0,0,65,5,0,0,61,4,0,0,37,4,0,0,
    37,4,0,0,61,4,0,0,1,4,0,0,255,7,0,0,32,0,0,0,34,2,0,0,36,1,0,0,1,4,0,0,
    172,0,0,0,114,1,0,0,217,2,0,0,201,4,0,0,250,2,0,0,116,1,0,0,168,0,0,0,64,0,0,0,
    176,1,0,0,8,2,0,0,104,2,0,0,164,4,0,0,40,2,0,0,8,2,0,0,188,1,0,0,78,0,0,0,
    7,0,0,0,2,0,0,0,0,0,0,0,4,1,0,0,142,3,0,0,220,1,0,0,248,0,0,0,112,0,0,0,
    248,0,0,0,220,1,0,0,142,3,0,0,4,1,0,0,0,0,0,0,248,0,0,0,4,1,0,0,2,2,0,0,
    114,2,0,0,140,1,0,0,136,0,0,0,144,0,0,0,80,0,0,0,140,1,0,0,2,2,0,0,2,2,0,0,
    254,3,0,0,48,0,0,0,120,0,0,0,252,0,0,0,48,0,0,0,48,0,0,0,254,3,0,0,50,2,0,0,
    50,2,0,0,2,2,0,0,2,2,0,0,254,3,0,0,254,3,0,0,2,2,0,0,2,2,0,0,50,2,0,0,
    50,2,0,0,254,3,0,0,48,0,0,0,48,0,0,0,252,0,0,0,120,0,0,0,48,0,0,0,2,2,0,0,
    87,7,0,0,222,3,0,0,220,1,0,0,222,3,0,0,0,0,0,0,222,3,0,0,220,1,0,0,222,3,0,0,
    87,7,0,0,2,2,0,0,143,7,0,0,7,7,0,0,143,7,0,0,221,5,0,0,136,0,0,0,0,0,0,0,
    136,0,0,0,221,5,0,0,143,7,0,0,7,7,0,0,143,7,0,0,128,0,0,0,192,0,0,0,224,0,0,0,
    240,0,0,0,248,0,0,0,252,0,0,0,248,0,0,0,240,0,0,0,224,0,0,0,192,0,0,0,128,0,0,0,
    8,0,0,0,24,0,0,0,56,0,0,0,120,0,0,0,248,0,0,0,248,1,0,0,248,0,0,0,120,0,0,0,
    56,0,0,0,24,0,0,0,8,0,0,0,0,0,0,0,0,0,0,0,32,0,0,0,112,0,0,0,248,0,0,0,
    252,1,0,0,254,3,0,0,255,7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,255,7,0,0,254,3,0,0,252,1,0,0,248,0,0,0,112,0,0,0,32,0,0,0,0,0,0,0,
    0,0,0,0,62,15,0,0,214,0,0,0,87,1,0,0,173,1,0,0,138,1,0,0,42,11,0,0,51,12,0,0,
    16,13,0,0,80,13,0,0,183,12,0,0,162,13,0,0,168,0,0,0,175,0,0,0,182,0,0,0,188,0,0,0,
    194,0,0,0,163,5,0,0,208,1,0,0,77,2,0,0,145,2,0,0,6,4,0,0,48,4,0,0,247,4,0,0,
    78,5,0,0,64,7,0,0,7,7,0,0,144,9,0,0,210,7,0,0,255,7,0,0,50,8,0,0,13,8,0,0,
    228,8,0,0,195,8,0,0,133,9,0,0,130,10,0,0,181,10,0,0,213,10,0,0,172,11,0,0,201,11,0,0,
    11,12,0,0,154,14,0,0,135,14,0,0,22,0,0,0,10,0,0,0,21,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'pmWM'; Path := Name+'.pas';
    Pool := 225; Procs := 42; Code := Procs;
    Multi := 2; Extra := 14;
    Globals := 39; SetLength(Imports,14);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 6;
    Imports[2].Target := 72;
    Imports[3].Target := 66;
    Imports[4].Target := 128;
    Imports[5].Target := 130;
    Imports[6].Target := 131;
    Imports[7].Target := 129;
    Imports[8].Target := 56;
    Imports[9].Target := 55;
    Imports[10].Target := 35;
    Imports[11].Target := 67;
    Imports[12].Target := 68;
    Imports[13].Target := 134;
  end end;

procedure Run133(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B168;
  var v1: LongInt;
  begin
    case PC of
      168: goto B168;
    else D.Trap('invalid continuation') end;
  B168:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B175;
  var v1: LongInt;
  begin
    case PC of
      175: goto B175;
    else D.Trap('invalid continuation') end;
  B175:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(14),3);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B182;
  begin
    case PC of
      182: goto B182;
    else D.Trap('invalid continuation') end;
  B182:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 135;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B188, B192;
  var v1: LongInt;
  begin
    case PC of
      188: goto B188;
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B188:
    D.Words[D.Global(2)] := 0;
    D.ResultWord(142);
    begin D.Step(192); goto B192 end;
  B192:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B194, B200, B205, B210, B213;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      194: goto B194;
      200: goto B200;
      205: goto B205;
      210: goto B210;
      213: goto B213;
    else D.Trap('invalid continuation') end;
  B194:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(213); goto B213 end end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(213); goto B213 end end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(213); goto B213 end end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(213); goto B213 end;
  B213:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B214, B225, B231, B232, B233, B237, B240, B243, B244, B250, B251, B252, B255, B258, B261, B264, B265, B271, B273, B274, B292, B295, B301, B302, B308, B310, B311, B330, B336;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      214: goto B214;
      225: goto B225;
      231: goto B231;
      232: goto B232;
      233: goto B233;
      237: goto B237;
      240: goto B240;
      243: goto B243;
      244: goto B244;
      250: goto B250;
      251: goto B251;
      252: goto B252;
      255: goto B255;
      258: goto B258;
      261: goto B261;
      264: goto B264;
      265: goto B265;
      271: goto B271;
      273: goto B273;
      274: goto B274;
      292: goto B292;
      295: goto B295;
      301: goto B301;
      302: goto B302;
      308: goto B308;
      310: goto B310;
      311: goto B311;
      330: goto B330;
      336: goto B336;
    else D.Trap('invalid continuation') end;
  B214:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 225;
    D.Invoke(D.Target(14),4);
    Exit;
  B225:
    v1 := D.ExternalWord(D.Target(14),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(233); goto B233 end else begin D.Step(231); goto B231 end;
  B231:
    PC := 232;
    D.Enter(12,D.Frame^);
    Exit;
  B232:
    D.ReturnFrame();
    Exit;
  B233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 237;
    D.Invoke(D.Target(1),1);
    Exit;
  B237:
    v1 := D.ExternalWord(D.Target(1),2);
    D.ResultWord(v1);
    begin D.Step(240); goto B240 end;
  B240:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(251); goto B251 end else begin D.Step(243); goto B243 end;
  B243:
    PC := 244;
    D.Enter(11,D.Frame^);
    Exit;
  B244:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 250;
    D.Invoke(D.Target(14),5);
    Exit;
  B250:
    D.ReturnFrame();
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(15);
    D.ResultWord(15);
    begin D.Step(255); goto B255 end;
  B255:
    PC := 258;
    D.Invoke(D.Target(1),6);
    Exit;
  B258:
    v1 := D.ExternalWord(D.Target(1),2);
    D.ResultWord(v1);
    begin D.Step(261); goto B261 end;
  B261:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(274); goto B274 end else begin D.Step(264); goto B264 end;
  B264:
    PC := 265;
    D.Enter(11,D.Frame^);
    Exit;
  B265:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 271;
    D.Invoke(D.Target(14),5);
    Exit;
  B271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 273;
    D.Enter(2,D.Frame^);
    Exit;
  B273:
    D.ReturnFrame();
    Exit;
  B274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v5) - (4));
    v7 := LongInt(Int64(v6) - (4));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (15));
    v12 := LongInt(Int64(v11) - (4));
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(4);
    D.ResultWord(v7);
    D.ResultWord(v12);
    begin D.Step(292); goto B292 end;
  B292:
    PC := 295;
    D.Invoke(D.Target(1),8);
    Exit;
  B295:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(311); goto B311 end else begin D.Step(301); goto B301 end;
  B301:
    PC := 302;
    D.Enter(11,D.Frame^);
    Exit;
  B302:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 308;
    D.Invoke(D.Target(14),5);
    Exit;
  B308:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 310;
    D.Enter(2,D.Frame^);
    Exit;
  B310:
    D.ReturnFrame();
    Exit;
  B311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+3)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := D.Token(0,16);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 330;
    D.Invoke(D.Target(1),24);
    Exit;
  B330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 336;
    D.Invoke(D.Target(1),26);
    Exit;
  B336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(19)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B343, B347, B354, B355, B361, B365, B366, B370, B374, B379, B384, B386, B387, B393;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      343: goto B343;
      347: goto B347;
      354: goto B354;
      355: goto B355;
      361: goto B361;
      365: goto B365;
      366: goto B366;
      370: goto B370;
      374: goto B374;
      379: goto B379;
      384: goto B384;
      386: goto B386;
      387: goto B387;
      393: goto B393;
    else D.Trap('invalid continuation') end;
  B343:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(2147483520);
    begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(355); goto B355 end else begin D.Step(354); goto B354 end;
  B354:
    D.ReturnFrame();
    Exit;
  B355:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(366); goto B366 end else begin D.Step(361); goto B361 end;
  B361:
    D.Words[D.Global(5)] := 2147483520;
    v1 := -(1);
    D.ResultWord(v1);
    begin D.Step(365); goto B365 end;
  B365:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    begin D.Step(366); goto B366 end;
  B366:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 374;
    D.Invoke(D.Target(1),2);
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(384); goto B384 end end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(384); goto B384 end;
  B384:
    v1 := D.Argument();
    if v1=0 then begin D.Step(387); goto B387 end else begin D.Step(386); goto B386 end;
  B386:
    D.ReturnFrame();
    Exit;
  B387:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 393;
    D.Invoke(D.Target(14),5);
    Exit;
  B393:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B394, B396, B404, B405, B406, B414, B419, B421, B422, B423;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      394: goto B394;
      396: goto B396;
      404: goto B404;
      405: goto B405;
      406: goto B406;
      414: goto B414;
      419: goto B419;
      421: goto B421;
      422: goto B422;
      423: goto B423;
    else D.Trap('invalid continuation') end;
  B394:
    D.Reserve(2);
    begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(406); goto B406 end else begin D.Step(404); goto B404 end;
  B404:
    PC := 405;
    D.Enter(13,D.Frame^);
    Exit;
  B405:
    D.ReturnFrame();
    Exit;
  B406:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(419); goto B419 end end else begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(419); goto B419 end;
  B419:
    v1 := D.Argument();
    if v1=0 then begin D.Step(423); goto B423 end else begin D.Step(421); goto B421 end;
  B421:
    PC := 422;
    D.Enter(14,D.Frame^);
    Exit;
  B422:
    D.ReturnFrame();
    Exit;
  B423:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B429, B432, B439, B440, B441, B444, B449, B454, B456, B457, B458;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      429: goto B429;
      432: goto B432;
      439: goto B439;
      440: goto B440;
      441: goto B441;
      444: goto B444;
      449: goto B449;
      454: goto B454;
      456: goto B456;
      457: goto B457;
      458: goto B458;
    else D.Trap('invalid continuation') end;
  B429:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(432); goto B432 end;
  B432:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(441); goto B441 end else begin D.Step(439); goto B439 end;
  B439:
    PC := 440;
    D.Enter(13,D.Frame^);
    Exit;
  B440:
    D.ReturnFrame();
    Exit;
  B441:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.ResultWord(v2);
    D.ResultWord(v2);
    begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Argument();
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(454); goto B454 end end else begin D.Step(449); goto B449 end;
  B449:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Argument();
    if v1=0 then begin D.Step(458); goto B458 end else begin D.Step(456); goto B456 end;
  B456:
    PC := 457;
    D.Enter(14,D.Frame^);
    Exit;
  B457:
    D.ReturnFrame();
    Exit;
  B458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.Words[D.Global(2)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B464, B476, B480, B487, B492, B508, B509, B511, B514, B518, B520, B540, B546, B552, B562, B566, B586;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      464: goto B464;
      476: goto B476;
      480: goto B480;
      487: goto B487;
      492: goto B492;
      508: goto B508;
      509: goto B509;
      511: goto B511;
      514: goto B514;
      518: goto B518;
      520: goto B520;
      540: goto B540;
      546: goto B546;
      552: goto B552;
      562: goto B562;
      566: goto B566;
      586: goto B586;
    else D.Trap('invalid continuation') end;
  B464:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Reserve(10);
    D.Words[D.Check(D.Frame^-1)] := v2;
    D.ResultWord(v2);
    D.ResultWord(v1);
    D.ResultWord(10);
    begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := D.Argument();
    D.ForwardWords(v3,v2,v1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if v4=0 then begin D.Step(487); goto B487 end else begin D.Step(480); goto B480 end;
  B480:
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(492); goto B492 end;
  B487:
    v1 := D.Words[D.Global(15)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(492); goto B492 end;
  B492:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Global(20)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v6) - (1));
    D.ResultWord(v5);
    D.ResultWord(v7);
    begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(1);
    begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    D.ResultWord(v3);
    PC := 518;
    D.Invoke(D.Target(10),8);
    Exit;
  B518:
    D.Release(1);
    begin D.Step(520); goto B520 end;
  B520:
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := LongInt(Int64(v11) + (v12));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 540;
    D.Invoke(D.Target(10),8);
    Exit;
  B540:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(546); goto B546 end;
  B546:
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(1);
    begin D.Step(562); goto B562 end;
  B562:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.ResultWord(v3);
    PC := 566;
    D.Invoke(D.Target(10),8);
    Exit;
  B566:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) + (v11));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 586;
    D.Invoke(D.Target(10),8);
    Exit;
  B586:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B589, B601, B604, B613, B616, B625, B626, B637, B652, B656;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      589: goto B589;
      601: goto B601;
      604: goto B604;
      613: goto B613;
      616: goto B616;
      625: goto B625;
      626: goto B626;
      637: goto B637;
      652: goto B652;
      656: goto B656;
    else D.Trap('invalid continuation') end;
  B589:
    D.SaveValues();
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord((v3>=0) and (v3<=3));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(652); goto B652 end else begin D.Step(601); goto B601 end;
  B601:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    D.ReturnFrame();
    Exit;
  B613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    begin D.Step(616); goto B616 end;
  B616:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B625:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := LongInt(Int64(v6) + (v8));
    D.Words[D.Check(Int64(v4)+0)] := v9;
    D.ReturnFrame();
    Exit;
  B637:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(Int64(v7)+0)] := v12;
    D.ReturnFrame();
    Exit;
  B652:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B657, B665, B690, B702, B703, B729, B762, B787, B797, B822, B825, B832, B837, B840, B845, B848, B864, B868, B892, B896, B910, B917, B921, B945, B968, B972, B990, B996, B1000, B1004, B1008, B1022, B1025, B1029;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      657: goto B657;
      665: goto B665;
      690: goto B690;
      702: goto B702;
      703: goto B703;
      729: goto B729;
      762: goto B762;
      787: goto B787;
      797: goto B797;
      822: goto B822;
      825: goto B825;
      832: goto B832;
      837: goto B837;
      840: goto B840;
      845: goto B845;
      848: goto B848;
      864: goto B864;
      868: goto B868;
      892: goto B892;
      896: goto B896;
      910: goto B910;
      917: goto B917;
      921: goto B921;
      945: goto B945;
      968: goto B968;
      972: goto B972;
      990: goto B990;
      996: goto B996;
      1000: goto B1000;
      1004: goto B1004;
      1008: goto B1008;
      1022: goto B1022;
      1025: goto B1025;
      1029: goto B1029;
    else D.Trap('invalid continuation') end;
  B657:
    D.Reserve(13);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+6;
    D.ResultWord(v4);
    begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := 9+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+5)] := v4;
    D.CopyWords(v4,v2,v3);
    v5 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v6;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v7 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+10)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Check(D.Frame^+11);
    v11 := D.Check(D.Frame^+12);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 690;
    D.Enter(18,D.Frame^);
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 702;
    D.Enter(17,D.Frame^);
    Exit;
  B702:
    D.ResultWord(1);
    begin D.Step(703); goto B703 end;
  B703:
    v1 := D.Argument();
    D.Release(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := LongInt(Int64(v2) + (6));
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    D.Words[D.Check(Int64(v3)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Words[D.Check(Int64(v6)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Check(Int64(v11)+31);
    v13 := SarLongInt(v12,5 and 31);
    D.Words[D.Check(Int64(v9)+2)] := v13;
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    D.Words[D.Check(Int64(v14)+1)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v17);
    begin D.Step(729); goto B729 end;
  B729:
    v1 := D.Argument();
    D.Words[D.Check(Int64(v1)+5)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v3)+8)] := 0;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v8)+1)] := 1;
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v11)+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v14)+3)] := 0;
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v15);
    D.ResultWord(0);
    begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v10)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+5)];
    v14 := LongInt(Int64(v13) + (4));
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v16) + (4));
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 787;
    D.Invoke(D.Target(10),1);
    Exit;
  B787:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(825); goto B825 end else begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(20)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+12)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := LongInt(Int64(v12) + (v14));
    v16 := LongInt(Int64(v15) - (1));
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v11);
    D.ResultWord(v16);
    PC := 822;
    D.Invoke(D.Target(10),10);
    Exit;
  B822:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B825:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    if v3=0 then begin D.Step(837); goto B837 end else begin D.Step(832); goto B832 end;
  B832:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(840); goto B840 end;
  B837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(RolDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v3;
    begin D.Step(845); goto B845 end;
  B845:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(1029); goto B1029 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := v3 and (1);
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := v5 and (2);
    v7 := v4 or (v6);
    v8 := Ord((v7>=0) and (v7<=3));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1000); goto B1000 end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B868:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Global(20)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(v15);
    PC := 892;
    D.Invoke(D.Target(10),10);
    Exit;
  B892:
    D.Release(1);
    begin D.Step(1004); goto B1004 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 917;
    D.Invoke(D.Target(10),2);
    Exit;
  B917:
    D.Release(2);
    begin D.Step(1004); goto B1004 end;
  B921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(20)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    v14 := LongInt(Int64(v11) + (v13));
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(v15);
    PC := 945;
    D.Invoke(D.Target(10),10);
    Exit;
  B945:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(20)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v8) + (4));
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 968;
    D.Invoke(D.Target(10),2);
    Exit;
  B968:
    D.Release(2);
    begin D.Step(1004); goto B1004 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(20)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := LongInt(Int64(v6) + (v8));
    v10 := LongInt(Int64(v9) - (1));
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    begin D.Step(990); goto B990 end;
  B990:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := LongInt(Int64(v3) - (1));
    D.ResultWord(v4);
    PC := 996;
    D.Invoke(D.Target(10),10);
    Exit;
  B996:
    D.Release(1);
    begin D.Step(1004); goto B1004 end;
  B1000:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1004:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := v1 and not (v3);
    D.ResultWord(v4);
    begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(RolDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(Int64(v2)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := v5 and not (1);
    v7 := LongInt(RorDWord(Cardinal(v6),1 and 31));
    D.Words[D.Check(D.Frame^+14)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v8);
    begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Argument();
    v2 := v1 and not (1);
    D.ResultWord(v2);
    D.ResultWord(1);
    begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(RorDWord(Cardinal(v2),v1 and 31));
    D.Words[D.Check(D.Frame^+13)] := v3;
    begin D.Step(845); goto B845 end;
  B1029:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1030, B1040, B1044, B1049, B1052, B1055, B1057, B1061, B1066, B1071;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1030: goto B1030;
      1040: goto B1040;
      1044: goto B1044;
      1049: goto B1049;
      1052: goto B1052;
      1055: goto B1055;
      1057: goto B1057;
      1061: goto B1061;
      1066: goto B1066;
      1071: goto B1071;
    else D.Trap('invalid continuation') end;
  B1030:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.ResultWord(v4);
    begin D.Step(1040); goto B1040 end;
  B1040:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1044); goto B1044 end;
  B1044:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1071); goto B1071 end else begin D.Step(1049); goto B1049 end;
  B1049:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    D.ResultWord(0);
    begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord(v2 > v1);
    if v3=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1055); goto B1055 end;
  B1055:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    begin D.Step(1057); goto B1057 end;
  B1057:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1066;
    D.Enter(19,D.Frame^);
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(1044); goto B1044 end;
  B1071:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1072, B1085, B1096, B1121, B1128, B1133, B1150, B1169, B1170, B1173, B1175, B1188, B1193, B1218, B1225, B1230, B1249, B1268, B1270;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1072: goto B1072;
      1085: goto B1085;
      1096: goto B1096;
      1121: goto B1121;
      1128: goto B1128;
      1133: goto B1133;
      1150: goto B1150;
      1169: goto B1169;
      1170: goto B1170;
      1173: goto B1173;
      1175: goto B1175;
      1188: goto B1188;
      1193: goto B1193;
      1218: goto B1218;
      1225: goto B1225;
      1230: goto B1230;
      1249: goto B1249;
      1268: goto B1268;
      1270: goto B1270;
    else D.Trap('invalid continuation') end;
  B1072:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := 9+1;
    v3 := D.Reserve(v2);
    D.Words[D.Check(D.Frame^+8)] := v3;
    D.CopyWords(v3,v1,v2);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Global(20)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v7);
    begin D.Step(1085); goto B1085 end;
  B1085:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1096;
    D.Invoke(D.Target(10),8);
    Exit;
  B1096:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (2));
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 1121;
    D.Invoke(D.Target(10),8);
    Exit;
  B1121:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1175); goto B1175 end else begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := LongInt(Int64(v9) - (1));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 1150;
    D.Invoke(D.Target(10),8);
    Exit;
  B1150:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := LongInt(Int64(v8) + (v9));
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v11) + (v12));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v10);
    D.ResultWord(v13);
    D.ResultWord(1);
    begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.ResultWord(v3);
    begin D.Step(1170); goto B1170 end;
  B1170:
    PC := 1173;
    D.Invoke(D.Target(10),8);
    Exit;
  B1173:
    D.Release(1);
    begin D.Step(1175); goto B1175 end;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(20)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^-1)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(1);
    begin D.Step(1188); goto B1188 end;
  B1188:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1193;
    D.Invoke(D.Target(10),8);
    Exit;
  B1193:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.Words[D.Check(D.Frame^-1)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^-1)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    v11 := LongInt(Int64(v10) - (1));
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 1218;
    D.Invoke(D.Target(10),8);
    Exit;
  B1218:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1270); goto B1270 end else begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v9) + (v10));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 1249;
    D.Invoke(D.Target(10),8);
    Exit;
  B1249:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v10) + (v11));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 1268;
    D.Invoke(D.Target(10),8);
    Exit;
  B1268:
    D.Release(1);
    begin D.Step(1270); goto B1270 end;
  B1270:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1271, B1293, B1327, B1345, B1355;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      1271: goto B1271;
      1293: goto B1293;
      1327: goto B1327;
      1345: goto B1345;
      1355: goto B1355;
    else D.Trap('invalid continuation') end;
  B1271:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 1;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := LongInt(Int64(v4) - (13));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(1);
    PC := 1293;
    D.Enter(17,D.Frame^);
    Exit;
  B1293:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Global(20)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (2));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v11) + (2));
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (13));
    v15 := LongInt(Int64(v14) - (3));
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := LongInt(Int64(v16) + (13));
    v18 := LongInt(Int64(v17) - (3));
    D.ResultWord(v8);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v15);
    D.ResultWord(v18);
    PC := 1327;
    D.Invoke(D.Target(10),11);
    Exit;
  B1327:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (13));
    v8 := LongInt(Int64(v7) - (6));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (13));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v10);
    begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (4));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (13));
    v5 := LongInt(Int64(v4) - (4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1355;
    D.Invoke(D.Target(10),10);
    Exit;
  B1355:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1358, B1360, B1361, B1365, B1407, B1409, B1415, B1440;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29: LongInt;
  begin
    case PC of
      1358: goto B1358;
      1360: goto B1360;
      1361: goto B1361;
      1365: goto B1365;
      1407: goto B1407;
      1409: goto B1409;
      1415: goto B1415;
      1440: goto B1440;
    else D.Trap('invalid continuation') end;
  B1358:
    D.Reserve(2);
    begin D.Step(1360); goto B1360 end;
  B1360:
    D.ResultWord(2147483520);
    begin D.Step(1361); goto B1361 end;
  B1361:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(10);
    D.ResultWord(v2);
    D.ResultWord(v2);
    begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Argument();
    D.ForwardWords(v4,v3,10);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(Int64(v6)+14)];
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+8)] := 0;
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v10)+0)] := 3;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Check(Int64(v11)+1)] := v14;
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Check(D.Frame^)];
    v17 := D.Words[D.Check(Int64(v16)+8)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.Words[D.Check(Int64(v15)+2)] := v18;
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v19);
    v20 := D.Words[D.Check(D.Frame^+5)];
    v21 := D.Words[D.Check(D.Frame^)];
    v22 := D.Words[D.Check(Int64(v21)+13)];
    v23 := D.Words[D.Check(D.Frame^)];
    v24 := D.Words[D.Check(Int64(v23)+15)];
    v25 := LongInt(Int64(v22) + (v24));
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := D.Words[D.Check(Int64(v26)+8)];
    v28 := D.Words[D.Check(Int64(v27)+2)];
    v29 := LongInt(Int64(v28) - (1));
    D.ResultWord(v20);
    D.ResultWord(v25);
    D.ResultWord(0);
    D.ResultWord(v29);
    begin D.Step(1407); goto B1407 end;
  B1407:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1415;
    D.Invoke(D.Target(10),10);
    Exit;
  B1415:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+14)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+16)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v14) - (1));
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v7);
    D.ResultWord(v11);
    D.ResultWord(v15);
    PC := 1440;
    D.Invoke(D.Target(10),10);
    Exit;
  B1440:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1443, B1462, B1468, B1470, B1472, B1473, B1483, B1484, B1493, B1501, B1521, B1584, B1604, B1624, B1632, B1649, B1673, B1685, B1691, B1697, B1699, B1705, B1711, B1713, B1719, B1727, B1739, B1755, B1768, B1770, B1783, B1788, B1792, B1798;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37: LongInt;
  begin
    case PC of
      1443: goto B1443;
      1462: goto B1462;
      1468: goto B1468;
      1470: goto B1470;
      1472: goto B1472;
      1473: goto B1473;
      1483: goto B1483;
      1484: goto B1484;
      1493: goto B1493;
      1501: goto B1501;
      1521: goto B1521;
      1584: goto B1584;
      1604: goto B1604;
      1624: goto B1624;
      1632: goto B1632;
      1649: goto B1649;
      1673: goto B1673;
      1685: goto B1685;
      1691: goto B1691;
      1697: goto B1697;
      1699: goto B1699;
      1705: goto B1705;
      1711: goto B1711;
      1713: goto B1713;
      1719: goto B1719;
      1727: goto B1727;
      1739: goto B1739;
      1755: goto B1755;
      1768: goto B1768;
      1770: goto B1770;
      1783: goto B1783;
      1788: goto B1788;
      1792: goto B1792;
      1798: goto B1798;
    else D.Trap('invalid continuation') end;
  B1443:
    D.SaveValues();
    D.Reserve(8);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4 = 2147483520);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1470); goto B1470 end end else begin D.Step(1462); goto B1462 end;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1470); goto B1470 end end else begin D.Step(1468); goto B1468 end;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.ResultWord(v2);
    begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1473); goto B1473 end else begin D.Step(1472); goto B1472 end;
  B1472:
    D.ReturnFrame();
    Exit;
  B1473:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+12)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Global(19)];
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(1484); goto B1484 end else begin D.Step(1483); goto B1483 end;
  B1483:
    D.ReturnFrame();
    Exit;
  B1484:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+17)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 1493;
    D.Invoke(D.Target(1),27);
    Exit;
  B1493:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Check(Int64(v2)+25);
    D.ForwardWords(v1,v3,10);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    begin D.Step(1501); goto B1501 end;
  B1501:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+0)] := v1;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (4));
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (4));
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 1521;
    D.Invoke(D.Target(10),1);
    Exit;
  B1521:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(20)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v8)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+8)];
    v12 := D.Words[D.Check(Int64(v11)+23)];
    D.Words[D.Check(D.Frame^+13)] := v12;
    v13 := D.Words[D.Check(D.Frame^+8)];
    v14 := D.Words[D.Check(Int64(v13)+21)];
    D.Words[D.Check(D.Frame^+15)] := v14;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(Int64(v15)+24)];
    D.Words[D.Check(D.Frame^+14)] := v16;
    v17 := D.Words[D.Check(D.Frame^+8)];
    v18 := D.Words[D.Check(Int64(v17)+22)];
    D.Words[D.Check(D.Frame^+16)] := v18;
    v19 := D.Words[D.Check(D.Frame^+11)];
    v20 := D.Words[D.Check(D.Frame^+9)];
    v21 := D.Words[D.Check(Int64(v20)+8)];
    v22 := -(v21);
    D.Words[D.Check(Int64(v19)+0)] := v22;
    v23 := D.Words[D.Check(D.Frame^+11)];
    v24 := D.Words[D.Global(21)];
    v25 := D.Words[D.Check(Int64(v24)+2)];
    D.Words[D.Check(Int64(v23)+2)] := v25;
    v26 := D.Words[D.Check(D.Frame^+11)];
    v27 := D.Words[D.Check(D.Frame^+9)];
    v28 := D.Words[D.Check(Int64(v27)+9)];
    v29 := -(v28);
    D.Words[D.Check(Int64(v26)+1)] := v29;
    v30 := D.Words[D.Check(D.Frame^+11)];
    v31 := D.Words[D.Global(21)];
    v32 := D.Words[D.Check(Int64(v31)+3)];
    D.Words[D.Check(Int64(v30)+3)] := v32;
    v33 := D.Words[D.Check(D.Frame^+9)];
    v34 := LongInt(Int64(v33) + (4));
    v35 := D.Words[D.Check(D.Frame^+11)];
    v36 := D.Words[D.Check(D.Frame^+9)];
    v37 := LongInt(Int64(v36) + (4));
    D.ResultWord(v34);
    D.ResultWord(v35);
    D.ResultWord(v37);
    PC := 1584;
    D.Invoke(D.Target(10),1);
    Exit;
  B1584:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(20)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (2));
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := LongInt(Int64(v8) - (2));
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1604;
    D.Invoke(D.Target(10),10);
    Exit;
  B1604:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := D.Words[D.Check(D.Frame^+16)];
    v9 := LongInt(Int64(v7) + (v8));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    PC := 1624;
    D.Invoke(D.Target(10),10);
    Exit;
  B1624:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) - (2));
    v10 := D.Words[D.Check(D.Frame^+14)];
    v11 := D.Words[D.Check(D.Frame^+16)];
    v12 := LongInt(Int64(v10) + (v11));
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 1649;
    D.Invoke(D.Target(10),10);
    Exit;
  B1649:
    D.Release(1);
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) + (1));
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := LongInt(Int64(v8) - (2));
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v11) - (2));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v6);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 1673;
    D.Invoke(D.Target(10),10);
    Exit;
  B1673:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1685;
    D.Enter(21,D.Frame^);
    Exit;
  B1685:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(1699); goto B1699 end else begin D.Step(1691); goto B1691 end;
  B1691:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+14)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(1699); goto B1699 end else begin D.Step(1697); goto B1697 end;
  B1697:
    PC := 1699;
    D.Enter(23,D.Frame^);
    Exit;
  B1699:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 >= 15);
    if v3=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1705); goto B1705 end;
  B1705:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 >= 15);
    if v3=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1711); goto B1711 end;
  B1711:
    PC := 1713;
    D.Enter(22,D.Frame^);
    Exit;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1719;
    D.Invoke(D.Target(1),27);
    Exit;
  B1719:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    Dec(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    begin D.Step(1727); goto B1727 end;
  B1727:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(Int64(v5)+19);
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1739;
    D.Invoke(D.Target(10),1);
    Exit;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+23)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+24)];
    Inc(D.Words[D.Check(v5)],v7);
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v8)+8)];
    if v9=0 then begin D.Step(1770); goto B1770 end else begin D.Step(1755); goto B1755 end;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 1768;
    D.IndirectCall();
    Exit;
  B1768:
    begin D.Step(1783); goto B1783 end;
  B1770:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 1783;
    D.IndirectCall();
    Exit;
  B1783:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1788;
    D.Invoke(D.Target(1),27);
    Exit;
  B1788:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1792;
    D.Enter(20,D.Frame^);
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1798;
    D.Invoke(D.Target(1),27);
    Exit;
  B1798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1799, B1822, B1853;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1799: goto B1799;
      1822: goto B1822;
      1853: goto B1853;
    else D.Trap('invalid continuation') end;
  B1799:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(15) * (v4));
    v6 := LongInt(Int64(1) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    D.Words[D.Check(D.Frame^+8)] := 1;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(13);
    D.ResultWord(13);
    D.ResultWord(v11);
    PC := 1822;
    D.Enter(17,D.Frame^);
    Exit;
  B1822:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    v8 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v7)+3)] := v8;
    v9 := D.Words[D.Global(20)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+9)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := LongInt(Int64(v12) + (1));
    v14 := D.Words[D.Check(D.Frame^+8)];
    v15 := LongInt(Int64(v14) + (1));
    v16 := D.Words[D.Global(4)];
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 1853;
    D.Invoke(D.Target(10),31);
    Exit;
  B1853:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1856, B1879, B1896, B1935, B1942, B1953, B1963, B1974, B1981, B1986, B1991, B1996, B2001;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26: LongInt;
  begin
    case PC of
      1856: goto B1856;
      1879: goto B1879;
      1896: goto B1896;
      1935: goto B1935;
      1942: goto B1942;
      1953: goto B1953;
      1963: goto B1963;
      1974: goto B1974;
      1981: goto B1981;
      1986: goto B1986;
      1991: goto B1991;
      1996: goto B1996;
      2001: goto B2001;
    else D.Trap('invalid continuation') end;
  B1856:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Check(Int64(v5)+25);
    D.ForwardWords(v4,v6,10);
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Argument();
    v2 := D.Argument();
    D.Words[D.Check(Int64(v2)+1)] := v1;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (4));
    v9 := D.Words[D.Check(D.Frame^+11)];
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) + (4));
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 1896;
    D.Invoke(D.Target(10),1);
    Exit;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Global(20)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.Words[D.Check(Int64(v8)+9)] := v10;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+8)];
    v14 := -(v13);
    D.Words[D.Check(Int64(v11)+0)] := v14;
    v15 := D.Words[D.Check(D.Frame^+10)];
    v16 := D.Words[D.Global(21)];
    v17 := D.Words[D.Check(Int64(v16)+2)];
    D.Words[D.Check(Int64(v15)+2)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(D.Frame^+9)];
    v20 := D.Words[D.Check(Int64(v19)+9)];
    v21 := -(v20);
    D.Words[D.Check(Int64(v18)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+10)];
    v23 := D.Words[D.Global(21)];
    v24 := D.Words[D.Check(Int64(v23)+3)];
    D.Words[D.Check(Int64(v22)+3)] := v24;
    v25 := D.Words[D.Check(D.Frame^+9)];
    v26 := LongInt(Int64(v25) + (4));
    D.ResultWord(v26);
    begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1942;
    D.Invoke(D.Target(10),1);
    Exit;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Global(20)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(v5);
    begin D.Step(1953); goto B1953 end;
  B1953:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v5) - (2));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1963;
    D.Invoke(D.Target(10),10);
    Exit;
  B1963:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1974;
    D.Enter(21,D.Frame^);
    Exit;
  B1974:
    D.Release(1);
    D.ResultWord(0);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 1981;
    D.Enter(25,D.Frame^);
    Exit;
  B1981:
    D.ResultWord(1);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 1986;
    D.Enter(25,D.Frame^);
    Exit;
  B1986:
    D.ResultWord(2);
    D.ResultWord(2);
    D.ResultWord(1);
    PC := 1991;
    D.Enter(25,D.Frame^);
    Exit;
  B1991:
    D.ResultWord(3);
    D.ResultWord(5);
    D.ResultWord(1);
    PC := 1996;
    D.Enter(25,D.Frame^);
    Exit;
  B1996:
    D.ResultWord(4);
    D.ResultWord(3);
    D.ResultWord(1);
    PC := 2001;
    D.Enter(25,D.Frame^);
    Exit;
  B2001:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2002, B2016, B2031, B2033, B2035, B2039, B2044;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2002: goto B2002;
      2016: goto B2016;
      2031: goto B2031;
      2033: goto B2033;
      2035: goto B2035;
      2039: goto B2039;
      2044: goto B2044;
    else D.Trap('invalid continuation') end;
  B2002:
    D.Reserve(3);
    v1 := D.ExternalWord(D.Target(8),7);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 4;
    begin D.Step(2016); goto B2016 end;
  B2016:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(15) * (v5));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v1) - (v7));
    v9 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(14);
    D.ResultWord(14);
    PC := 2031;
    D.Enter(15,D.Frame^);
    Exit;
  B2031:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2035); goto B2035 end else begin D.Step(2033); goto B2033 end;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B2035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(v2);
    begin D.Step(2039); goto B2039 end;
  B2039:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Argument();
    v4 := Ord(v3 > v2);
    if v4=0 then begin D.Step(2016); goto B2016 end else begin D.Step(2044); goto B2044 end;
  B2044:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2047, B2048, B2051, B2060;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2047: goto B2047;
      2048: goto B2048;
      2051: goto B2051;
      2060: goto B2060;
    else D.Trap('invalid continuation') end;
  B2047:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(2048); goto B2048 end;
  B2048:
    PC := 2051;
    D.Invoke(D.Target(8),2);
    Exit;
  B2051:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v2 and (v3);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2048); goto B2048 end else begin D.Step(2060); goto B2060 end;
  B2060:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2061, B2095;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19: LongInt;
  begin
    case PC of
      2061: goto B2061;
      2095: goto B2095;
    else D.Trap('invalid continuation') end;
  B2061:
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.ExternalWord(D.Target(8),6);
    v5 := LongInt(Int64(v4) - (1));
    v6 := D.ExternalWord(D.Target(8),7);
    v7 := LongInt(Int64(v6) - (1));
    v8 := D.ExternalWord(D.Target(8),6);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v8) + (v12));
    v14 := D.ExternalWord(D.Target(8),7);
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(v15)];
    v17 := D.Words[D.Check(Int64(v16)+4)];
    v18 := D.Words[D.Check(Int64(v17)+3)];
    v19 := LongInt(Int64(v14) - (v18));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v13);
    D.ResultWord(v19);
    PC := 2095;
    D.Invoke(D.Target(10),11);
    Exit;
  B2095:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2098, B2129, B2133, B2135, B2142, B2144, B2149, B2151, B2160, B2166, B2171, B2173, B2186, B2192, B2194, B2196, B2200, B2212, B2216, B2231, B2242;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      2098: goto B2098;
      2129: goto B2129;
      2133: goto B2133;
      2135: goto B2135;
      2142: goto B2142;
      2144: goto B2144;
      2149: goto B2149;
      2151: goto B2151;
      2160: goto B2160;
      2166: goto B2166;
      2171: goto B2171;
      2173: goto B2173;
      2186: goto B2186;
      2192: goto B2192;
      2194: goto B2194;
      2196: goto B2196;
      2200: goto B2200;
      2212: goto B2212;
      2216: goto B2216;
      2231: goto B2231;
      2242: goto B2242;
    else D.Trap('invalid continuation') end;
  B2098:
    D.Reserve(4);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(22)];
    D.ForwardWords(v2,v3,10);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(8),9);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 2;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    v15 := D.Words[D.Check(Int64(v14)+3)];
    v16 := LongInt(Int64(v12) + (v15));
    D.ResultWord(v9);
    D.ResultWord(v16);
    PC := 2129;
    D.Invoke(D.Target(8),4);
    Exit;
  B2129:
    D.ResultWord(1);
    PC := 2133;
    D.Invoke(D.Target(8),5);
    Exit;
  B2133:
    PC := 2135;
    D.Enter(30,D.Frame^);
    Exit;
  B2135:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2142;
    D.Invoke(D.Target(8),1);
    Exit;
  B2142:
    PC := 2144;
    D.Enter(30,D.Frame^);
    Exit;
  B2144:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 13);
    if v2=0 then begin D.Step(2151); goto B2151 end else begin D.Step(2149); goto B2149 end;
  B2149:
    D.Words[D.Check(D.Frame^+7)] := 13;
    begin D.Step(2151); goto B2151 end;
  B2151:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v3) - (13));
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2160); goto B2160 end;
  B2160:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (13));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(2166); goto B2166 end;
  B2166:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2171;
    D.Invoke(D.Target(8),4);
    Exit;
  B2171:
    PC := 2173;
    D.Enter(30,D.Frame^);
    Exit;
  B2173:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(23)];
    v4 := v2 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(D.Frame^+5)] := v5;
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2192); goto B2192 end end else begin D.Step(2186); goto B2186 end;
  B2186:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (1);
    D.ResultWord(v3);
    begin D.Step(2192); goto B2192 end;
  B2192:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2135); goto B2135 end else begin D.Step(2194); goto B2194 end;
  B2194:
    PC := 2196;
    D.Enter(30,D.Frame^);
    Exit;
  B2196:
    D.ResultWord(0);
    PC := 2200;
    D.Invoke(D.Target(8),5);
    Exit;
  B2200:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(23)];
    v4 := 1 or (v3);
    v5 := v2 and (v4);
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    PC := 2212;
    D.Enter(28,v6);
    Exit;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2216); goto B2216 end;
  B2216:
    D.Words[D.Global(8)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := LongInt(Int64(v2) - (v5));
    D.Words[D.Global(10)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    if v9=0 then begin D.Step(2242); goto B2242 end else begin D.Step(2231); goto B2231 end;
  B2231:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v4) - (v7));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 2242;
    D.Invoke(D.Target(1),5);
    Exit;
  B2242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2243, B2273;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2243: goto B2243;
      2273: goto B2273;
    else D.Trap('invalid continuation') end;
  B2243:
    v1 := D.Words[D.Global(20)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(v4)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(Int64(v11)+1)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.ExternalWord(D.Target(8),6);
    v15 := LongInt(Int64(v14) - (1));
    v16 := D.ExternalWord(D.Target(8),7);
    v17 := LongInt(Int64(v16) - (1));
    D.ResultWord(v3);
    D.ResultWord(v8);
    D.ResultWord(v13);
    D.ResultWord(v15);
    D.ResultWord(v17);
    PC := 2273;
    D.Invoke(D.Target(10),11);
    Exit;
  B2273:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2276, B2315, B2319, B2321, B2328, B2330, B2339, B2345, B2354, B2360, B2365, B2367, B2380, B2386, B2388, B2390, B2394, B2406, B2410, B2429, B2436;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      2276: goto B2276;
      2315: goto B2315;
      2319: goto B2319;
      2321: goto B2321;
      2328: goto B2328;
      2330: goto B2330;
      2339: goto B2339;
      2345: goto B2345;
      2354: goto B2354;
      2360: goto B2360;
      2365: goto B2365;
      2367: goto B2367;
      2380: goto B2380;
      2386: goto B2386;
      2388: goto B2388;
      2390: goto B2390;
      2394: goto B2394;
      2406: goto B2406;
      2410: goto B2410;
      2429: goto B2429;
      2436: goto B2436;
    else D.Trap('invalid continuation') end;
  B2276:
    D.Reserve(4);
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(22)];
    D.ForwardWords(v2,v3,10);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(8),9);
    D.Words[D.Check(Int64(v4)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+0)] := 2;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    v12 := D.Words[D.Check(Int64(v11)+2)];
    v13 := LongInt(Int64(v9) + (v12));
    v14 := LongInt(Int64(v13) + (1));
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := D.Words[D.Check(Int64(v18)+4)];
    v20 := D.Words[D.Check(Int64(v19)+3)];
    v21 := LongInt(Int64(v17) + (v20));
    v22 := LongInt(Int64(v21) + (1));
    D.ResultWord(v14);
    D.ResultWord(v22);
    PC := 2315;
    D.Invoke(D.Target(8),4);
    Exit;
  B2315:
    D.ResultWord(1);
    PC := 2319;
    D.Invoke(D.Target(8),5);
    Exit;
  B2319:
    PC := 2321;
    D.Enter(32,D.Frame^);
    Exit;
  B2321:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2328;
    D.Invoke(D.Target(8),1);
    Exit;
  B2328:
    PC := 2330;
    D.Enter(32,D.Frame^);
    Exit;
  B2330:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) + (15));
    v6 := Ord(v1 < v5);
    if v6=0 then begin D.Step(2345); goto B2345 end else begin D.Step(2339); goto B2339 end;
  B2339:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (15));
    D.Words[D.Check(D.Frame^+6)] := v4;
    begin D.Step(2345); goto B2345 end;
  B2345:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) + (15));
    v6 := Ord(v1 < v5);
    if v6=0 then begin D.Step(2360); goto B2360 end else begin D.Step(2354); goto B2354 end;
  B2354:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) + (15));
    D.Words[D.Check(D.Frame^+7)] := v4;
    begin D.Step(2360); goto B2360 end;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2365;
    D.Invoke(D.Target(8),4);
    Exit;
  B2365:
    PC := 2367;
    D.Enter(32,D.Frame^);
    Exit;
  B2367:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(23)];
    v4 := v2 and (v3);
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(D.Frame^+5)] := v5;
    if v5<>0 then begin D.ResultWord(1); begin D.Step(2386); goto B2386 end end else begin D.Step(2380); goto B2380 end;
  B2380:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := v2 and (1);
    D.ResultWord(v3);
    begin D.Step(2386); goto B2386 end;
  B2386:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2321); goto B2321 end else begin D.Step(2388); goto B2388 end;
  B2388:
    PC := 2390;
    D.Enter(32,D.Frame^);
    Exit;
  B2390:
    D.ResultWord(0);
    PC := 2394;
    D.Invoke(D.Target(8),5);
    Exit;
  B2394:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.Words[D.Global(23)];
    v4 := 1 or (v3);
    v5 := v2 and (v4);
    v6 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v5);
    PC := 2406;
    D.Enter(28,v6);
    Exit;
  B2406:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2410); goto B2410 end;
  B2410:
    D.Words[D.Global(11)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v1) - (v4));
    D.Words[D.Global(12)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    v10 := LongInt(Int64(v6) - (v9));
    D.Words[D.Global(13)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    if v13=0 then begin D.Step(2436); goto B2436 end else begin D.Step(2429); goto B2429 end;
  B2429:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Global(13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2436;
    D.Invoke(D.Target(1),6);
    Exit;
  B2436:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B2437, B2441, B2447;
  var v1, v2: LongInt;
  begin
    case PC of
      2437: goto B2437;
      2441: goto B2441;
      2447: goto B2447;
    else D.Trap('invalid continuation') end;
  B2437:
    D.ResultWord(0);
    PC := 2441;
    D.Invoke(D.Target(8),5);
    Exit;
  B2441:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    D.ResultWord(v2);
    PC := 2447;
    D.Invoke(D.Target(1),2);
    Exit;
  B2447:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B2448, B2467, B2473, B2474, B2475, B2480, B2488, B2495, B2503, B2505, B2515, B2522, B2536, B2541, B2548, B2555, B2559, B2563, B2567, B2582, B2586, B2594, B2611, B2615, B2617, B2624, B2626, B2632, B2635, B2641, B2644, B2646, B2650, B2651, B2653, B2655, B2656, B2658, B2660, B2661, B2663, B2667, B2668, B2670, B2676, B2680, B2681, B2685, B2687, B2689;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2448: goto B2448;
      2467: goto B2467;
      2473: goto B2473;
      2474: goto B2474;
      2475: goto B2475;
      2480: goto B2480;
      2488: goto B2488;
      2495: goto B2495;
      2503: goto B2503;
      2505: goto B2505;
      2515: goto B2515;
      2522: goto B2522;
      2536: goto B2536;
      2541: goto B2541;
      2548: goto B2548;
      2555: goto B2555;
      2559: goto B2559;
      2563: goto B2563;
      2567: goto B2567;
      2582: goto B2582;
      2586: goto B2586;
      2594: goto B2594;
      2611: goto B2611;
      2615: goto B2615;
      2617: goto B2617;
      2624: goto B2624;
      2626: goto B2626;
      2632: goto B2632;
      2635: goto B2635;
      2641: goto B2641;
      2644: goto B2644;
      2646: goto B2646;
      2650: goto B2650;
      2651: goto B2651;
      2653: goto B2653;
      2655: goto B2655;
      2656: goto B2656;
      2658: goto B2658;
      2660: goto B2660;
      2661: goto B2661;
      2663: goto B2663;
      2667: goto B2667;
      2668: goto B2668;
      2670: goto B2670;
      2676: goto B2676;
      2680: goto B2680;
      2681: goto B2681;
      2685: goto B2685;
      2687: goto B2687;
      2689: goto B2689;
    else D.Trap('invalid continuation') end;
  B2448:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+10;
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+12)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    PC := 2467;
    D.Invoke(D.Target(1),1);
    Exit;
  B2467:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2475); goto B2475 end else begin D.Step(2473); goto B2473 end;
  B2473:
    PC := 2474;
    D.Enter(11,D.Frame^);
    Exit;
  B2474:
    D.ReturnFrame();
    Exit;
  B2475:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2480;
    D.Invoke(D.Target(1),22);
    Exit;
  B2480:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 2488;
    D.Invoke(D.Target(1),7);
    Exit;
  B2488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(75);
    D.ResultWord(15);
    PC := 2495;
    D.Invoke(D.Target(1),6);
    Exit;
  B2495:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2505); goto B2505 end else begin D.Step(2503); goto B2503 end;
  B2503:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(2505); goto B2505 end;
  B2505:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := LongInt(Int64(v1) + (v3));
    v5 := D.Words[D.Global(21)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(2522); goto B2522 end else begin D.Step(2515); goto B2515 end;
  B2515:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    begin D.Step(2522); goto B2522 end;
  B2522:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) - (13));
    v9 := LongInt(Int64(v8) - (2));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v9);
    PC := 2536;
    D.Invoke(D.Target(1),5);
    Exit;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2541;
    D.Invoke(D.Target(1),27);
    Exit;
  B2541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2548;
    D.Invoke(D.Target(1),23);
    Exit;
  B2548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,24);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2555;
    D.Invoke(D.Target(1),24);
    Exit;
  B2555:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2559;
    D.Invoke(D.Target(1),10);
    Exit;
  B2559:
    D.ResultWord(0);
    PC := 2563;
    D.Invoke(D.Target(8),5);
    Exit;
  B2563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2567;
    D.Invoke(D.Target(1),3);
    Exit;
  B2567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := LongInt(Int64(v6) + (3));
    v8 := LongInt(Int64(v7) + (6));
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 2582;
    D.Invoke(D.Target(8),4);
    Exit;
  B2582:
    D.ResultWord(1);
    PC := 2586;
    D.Invoke(D.Target(8),5);
    Exit;
  B2586:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    PC := 2594;
    D.Invoke(D.Target(8),2);
    Exit;
  B2594:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := v3 xor (v4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := v5 and (v6);
    v8 := D.Words[D.Global(23)];
    v9 := v7 and (v8);
    if v9=0 then begin D.Step(2617); goto B2617 end else begin D.Step(2611); goto B2611 end;
  B2611:
    v1 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    PC := 2615;
    D.Enter(28,D.Frame^);
    Exit;
  B2615:
    begin D.Step(2687); goto B2687 end;
  B2617:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := v1 and (v2);
    v4 := v3 and (1);
    if v4=0 then begin D.Step(2586); goto B2586 end else begin D.Step(2624); goto B2624 end;
  B2624:
    PC := 2626;
    D.Enter(27,D.Frame^);
    Exit;
  B2626:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(2586); goto B2586 end else begin D.Step(2632); goto B2632 end;
  B2632:
    D.ResultWord(1);
    PC := 2635;
    D.Enter(28,D.Frame^);
    Exit;
  B2635:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2681); goto B2681 end else begin D.Step(2641); goto B2641 end;
  B2641:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2644:
    PC := 2646;
    D.Enter(33,D.Frame^);
    Exit;
  B2646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2650;
    D.Invoke(D.Target(1),10);
    Exit;
  B2650:
    D.ReturnFrame();
    Exit;
  B2651:
    PC := 2653;
    D.Enter(33,D.Frame^);
    Exit;
  B2653:
    PC := 2655;
    D.Enter(29,D.Frame^);
    Exit;
  B2655:
    D.ReturnFrame();
    Exit;
  B2656:
    PC := 2658;
    D.Enter(33,D.Frame^);
    Exit;
  B2658:
    PC := 2660;
    D.Enter(31,D.Frame^);
    Exit;
  B2660:
    D.ReturnFrame();
    Exit;
  B2661:
    PC := 2663;
    D.Enter(33,D.Frame^);
    Exit;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2667;
    D.Invoke(D.Target(1),11);
    Exit;
  B2667:
    D.ReturnFrame();
    Exit;
  B2668:
    PC := 2670;
    D.Enter(33,D.Frame^);
    Exit;
  B2670:
    D.Words[D.Global(7)] := 1;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(2680); goto B2680 end else begin D.Step(2676); goto B2676 end;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2680;
    D.Invoke(D.Target(1),4);
    Exit;
  B2680:
    D.ReturnFrame();
    Exit;
  B2681:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2685:
    begin D.Step(2586); goto B2586 end;
  B2687:
    PC := 2689;
    D.Enter(33,D.Frame^);
    Exit;
  B2689:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B2690, B2700, B2705, B2707, B2709, B2740;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      2690: goto B2690;
      2700: goto B2700;
      2705: goto B2705;
      2707: goto B2707;
      2709: goto B2709;
      2740: goto B2740;
    else D.Trap('invalid continuation') end;
  B2690:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+22)];
    v4 := Ord(v3 <= 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2705); goto B2705 end end else begin D.Step(2700); goto B2700 end;
  B2700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+21)];
    v3 := Ord(v2 <= 0);
    D.ResultWord(v3);
    begin D.Step(2705); goto B2705 end;
  B2705:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2709); goto B2709 end else begin D.Step(2707); goto B2707 end;
  B2707:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2709:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.ExternalWord(D.Target(8),7);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+23)];
    v12 := LongInt(Int64(v9) - (v11));
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(D.Frame^+4)];
    v15 := D.Words[D.Check(Int64(v14)+24)];
    v16 := LongInt(Int64(v13) - (v15));
    v17 := D.Words[D.Check(D.Frame^+4)];
    v18 := D.Words[D.Check(Int64(v17)+21)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    v20 := D.Words[D.Check(Int64(v19)+22)];
    D.ResultWord(v12);
    D.ResultWord(v16);
    D.ResultWord(v18);
    D.ResultWord(v20);
    PC := 2740;
    D.Enter(15,D.Frame^);
    Exit;
  B2740:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B2741, B2772;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      2741: goto B2741;
      2772: goto B2772;
    else D.Trap('invalid continuation') end;
  B2741:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(8),6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.ExternalWord(D.Target(8),7);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) - (v8));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+3)];
    v15 := LongInt(Int64(v14) - (1));
    v16 := LongInt(Int64(v15) - (13));
    v17 := LongInt(Int64(v12) - (v16));
    D.ResultWord(v11);
    D.ResultWord(v17);
    D.ResultWord(13);
    D.ResultWord(13);
    PC := 2772;
    D.Enter(15,D.Frame^);
    Exit;
  B2772:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B2773, B2788, B2793, B2795, B2796, B2813, B2818, B2826, B2837, B2839, B2843, B2852, B2857;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2773: goto B2773;
      2788: goto B2788;
      2793: goto B2793;
      2795: goto B2795;
      2796: goto B2796;
      2813: goto B2813;
      2818: goto B2818;
      2826: goto B2826;
      2837: goto B2837;
      2839: goto B2839;
      2843: goto B2843;
      2852: goto B2852;
      2857: goto B2857;
    else D.Trap('invalid continuation') end;
  B2773:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(2793); goto B2793 end end else begin D.Step(2788); goto B2788 end;
  B2788:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(2793); goto B2793 end;
  B2793:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2796); goto B2796 end else begin D.Step(2795); goto B2795 end;
  B2795:
    D.ReturnFrame();
    Exit;
  B2796:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.ExternalWord(D.Target(8),7);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v5) - (v7));
    D.Words[D.Check(D.Frame^+9)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+3)];
    D.Words[D.Check(D.Frame^+10)] := v10;
    begin D.Step(2813); goto B2813 end;
  B2813:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2857); goto B2857 end else begin D.Step(2818); goto B2818 end;
  B2818:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2826;
    D.Enter(18,D.Frame^);
    Exit;
  B2826:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    D.ResultWord(v3);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 2837;
    D.Enter(15,D.Frame^);
    Exit;
  B2837:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2852); goto B2852 end else begin D.Step(2839); goto B2839 end;
  B2839:
    D.ResultWord(0);
    PC := 2843;
    D.Invoke(D.Target(8),5);
    Exit;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 2852;
    D.Enter(8,D.Frame^);
    Exit;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(2813); goto B2813 end;
  B2857:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B2858, B2889, B2893, B2901, B2913, B2922, B2930, B2935, B2937, B2944, B2949, B2956, B2959, B2961, B2964, B2965, B2968, B2971, B2973, B2977, B2978, B2979, B2980, B2983, B2987;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2858: goto B2858;
      2889: goto B2889;
      2893: goto B2893;
      2901: goto B2901;
      2913: goto B2913;
      2922: goto B2922;
      2930: goto B2930;
      2935: goto B2935;
      2937: goto B2937;
      2944: goto B2944;
      2949: goto B2949;
      2956: goto B2956;
      2959: goto B2959;
      2961: goto B2961;
      2964: goto B2964;
      2965: goto B2965;
      2968: goto B2968;
      2971: goto B2971;
      2973: goto B2973;
      2977: goto B2977;
      2978: goto B2978;
      2979: goto B2979;
      2980: goto B2980;
      2983: goto B2983;
      2987: goto B2987;
    else D.Trap('invalid continuation') end;
  B2858:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(6)] := v1;
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(13)] := 0;
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2893); goto B2893 end else begin D.Step(2889); goto B2889 end;
  B2889:
    D.ResultWord(1);
    PC := 2893;
    D.Invoke(D.Target(8),5);
    Exit;
  B2893:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    PC := 2901;
    D.Invoke(D.Target(8),2);
    Exit;
  B2901:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+7)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := v3 xor (v4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    if v5=0 then begin D.Step(2980); goto B2980 end else begin D.Step(2913); goto B2913 end;
  B2913:
    v1 := D.ExternalWord(D.Target(8),6);
    v2 := D.ExternalWord(D.Target(8),7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2922;
    D.Invoke(D.Target(1),19);
    Exit;
  B2922:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(2935); goto B2935 end else begin D.Step(2930); goto B2930 end;
  B2930:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(2937); goto B2937 end;
  B2935:
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    begin D.Step(2937); goto B2937 end;
  B2937:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v1 and (v2);
    v4 := v3 and (1);
    if v4=0 then begin D.Step(2979); goto B2979 end else begin D.Step(2944); goto B2944 end;
  B2944:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2979); goto B2979 end else begin D.Step(2949); goto B2949 end;
  B2949:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(2979); goto B2979 end else begin D.Step(2956); goto B2956 end;
  B2956:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2959;
    D.Enter(35,D.Frame^);
    Exit;
  B2959:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2965); goto B2965 end else begin D.Step(2961); goto B2961 end;
  B2961:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2964;
    D.Enter(26,D.Frame^);
    Exit;
  B2964:
    D.ReturnFrame();
    Exit;
  B2965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2968;
    D.Enter(36,D.Frame^);
    Exit;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2971;
    D.Enter(34,D.Frame^);
    Exit;
  B2971:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2978); goto B2978 end else begin D.Step(2973); goto B2973 end;
  B2973:
    D.ResultWord(0);
    PC := 2977;
    D.Invoke(D.Target(8),5);
    Exit;
  B2977:
    D.ReturnFrame();
    Exit;
  B2978:
    D.ReturnFrame();
    Exit;
  B2979:
    D.ReturnFrame();
    Exit;
  B2980:
    PC := 2983;
    D.Invoke(D.Target(13),5);
    Exit;
  B2983:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2893); goto B2893 end else begin D.Step(2987); goto B2987 end;
  B2987:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B2988, B3007, B3016;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      2988: goto B2988;
      3007: goto B3007;
      3016: goto B3016;
    else D.Trap('invalid continuation') end;
  B2988:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) + (9));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Check(Int64(v10)+31);
    v12 := SarLongInt(v11,5 and 31);
    v13 := LongInt(Int64(v7) * (v12));
    D.ResultWord(v4);
    D.ResultWord(v13);
    PC := 3007;
    D.Invoke(D.Target(14),5);
    Exit;
  B3007:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(12);
    PC := 3016;
    D.Invoke(D.Target(14),5);
    Exit;
  B3016:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B3017, B3030, B3035, B3042, B3049, B3054, B3062, B3070, B3075, B3079;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3017: goto B3017;
      3030: goto B3030;
      3035: goto B3035;
      3042: goto B3042;
      3049: goto B3049;
      3054: goto B3054;
      3062: goto B3062;
      3070: goto B3070;
      3075: goto B3075;
      3079: goto B3079;
    else D.Trap('invalid continuation') end;
  B3017:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    begin D.Step(3030); goto B3030 end;
  B3030:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3049); goto B3049 end else begin D.Step(3035); goto B3035 end;
  B3035:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(3049); goto B3049 end else begin D.Step(3042); goto B3042 end;
  B3042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(3030); goto B3030 end;
  B3049:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3062); goto B3062 end else begin D.Step(3054); goto B3054 end;
  B3054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    D.ReturnFrame();
    Exit;
  B3062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    PC := 3070;
    D.Enter(37,D.Frame^);
    Exit;
  B3070:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3079); goto B3079 end else begin D.Step(3075); goto B3075 end;
  B3075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    D.ReturnFrame();
    Exit;
  B3079:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B3083, B3091, B3092, B3096, B3104, B3122;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      3083: goto B3083;
      3091: goto B3091;
      3092: goto B3092;
      3096: goto B3096;
      3104: goto B3104;
      3122: goto B3122;
    else D.Trap('invalid continuation') end;
  B3083:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    if v4=0 then begin D.Step(3092); goto B3092 end else begin D.Step(3091); goto B3091 end;
  B3091:
    D.ReturnFrame();
    Exit;
  B3092:
    D.ResultWord(0);
    PC := 3096;
    D.Invoke(D.Target(8),5);
    Exit;
  B3096:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3104;
    D.Enter(18,D.Frame^);
    Exit;
  B3104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v4) - (2));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    v8 := LongInt(Int64(v7) + (4));
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+5)];
    v11 := LongInt(Int64(v10) + (4));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v8);
    D.ResultWord(v11);
    PC := 3122;
    D.Invoke(D.Target(1),15);
    Exit;
  B3122:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B3123, B3136, B3137, B3138, B3147, B3152, B3154, B3155, B3156, B3164, B3170, B3171, B3172, B3227, B3233, B3234, B3238, B3239, B3245, B3249, B3254;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      3123: goto B3123;
      3136: goto B3136;
      3137: goto B3137;
      3138: goto B3138;
      3147: goto B3147;
      3152: goto B3152;
      3154: goto B3154;
      3155: goto B3155;
      3156: goto B3156;
      3164: goto B3164;
      3170: goto B3170;
      3171: goto B3171;
      3172: goto B3172;
      3227: goto B3227;
      3233: goto B3233;
      3234: goto B3234;
      3238: goto B3238;
      3239: goto B3239;
      3245: goto B3245;
      3249: goto B3249;
      3254: goto B3254;
    else D.Trap('invalid continuation') end;
  B3123:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3138); goto B3138 end else begin D.Step(3136); goto B3136 end;
  B3136:
    PC := 3137;
    D.Enter(13,D.Frame^);
    Exit;
  B3137:
    D.ReturnFrame();
    Exit;
  B3138:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3152); goto B3152 end end else begin D.Step(3147); goto B3147 end;
  B3147:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3152); goto B3152 end;
  B3152:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3154); goto B3154 end;
  B3154:
    PC := 3155;
    D.Enter(14,D.Frame^);
    Exit;
  B3155:
    D.ReturnFrame();
    Exit;
  B3156:
    D.Words[D.Global(2)] := 1;
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 3164;
    D.Invoke(D.Target(14),4);
    Exit;
  B3164:
    v1 := D.ExternalWord(D.Target(14),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3172); goto B3172 end else begin D.Step(3170); goto B3170 end;
  B3170:
    PC := 3171;
    D.Enter(12,D.Frame^);
    Exit;
  B3171:
    D.ReturnFrame();
    Exit;
  B3172:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v5)+9)] := 2147483520;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v8)+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+3)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+5)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v14)+10)] := 1;
    v15 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v15)+0)] := 2147483520;
    v16 := D.Words[D.Check(D.Frame^+10)];
    v17 := D.Words[D.Global(16)];
    D.Words[D.Check(Int64(v16)+8)] := v17;
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(D.Frame^+8)];
    v20 := v19 and (3);
    D.Words[D.Check(Int64(v18)+11)] := v20;
    v21 := D.Words[D.Check(D.Frame^+10)];
    v22 := D.Words[D.Global(15)];
    D.Words[D.Check(Int64(v21)+7)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Check(Int64(v23)+31);
    v25 := SarLongInt(v24,5 and 31);
    v26 := D.Words[D.Check(D.Frame^+4)];
    v27 := LongInt(Int64(v25) * (v26));
    D.Words[D.Check(D.Frame^+9)] := v27;
    v28 := D.Words[D.Check(D.Frame^+10)];
    v29 := LongInt(Int64(v28) + (9));
    v30 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v29);
    D.ResultWord(v30);
    PC := 3227;
    D.Invoke(D.Target(14),4);
    Exit;
  B3227:
    v1 := D.ExternalWord(D.Target(14),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3239); goto B3239 end else begin D.Step(3233); goto B3233 end;
  B3233:
    PC := 3234;
    D.Enter(12,D.Frame^);
    Exit;
  B3234:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 3238;
    D.Enter(37,D.Frame^);
    Exit;
  B3238:
    D.ReturnFrame();
    Exit;
  B3239:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3245;
    D.Invoke(D.Target(4),3);
    Exit;
  B3245:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3249;
    D.Enter(38,D.Frame^);
    Exit;
  B3249:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3254;
    D.Enter(39,D.Frame^);
    Exit;
  B3254:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B3255, B3267, B3268, B3269, B3277, B3282, B3284, B3285, B3286, B3291, B3296, B3302, B3307, B3312, B3318, B3343;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      3255: goto B3255;
      3267: goto B3267;
      3268: goto B3268;
      3269: goto B3269;
      3277: goto B3277;
      3282: goto B3282;
      3284: goto B3284;
      3285: goto B3285;
      3286: goto B3286;
      3291: goto B3291;
      3296: goto B3296;
      3302: goto B3302;
      3307: goto B3307;
      3312: goto B3312;
      3318: goto B3318;
      3343: goto B3343;
    else D.Trap('invalid continuation') end;
  B3255:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3269); goto B3269 end else begin D.Step(3267); goto B3267 end;
  B3267:
    PC := 3268;
    D.Enter(13,D.Frame^);
    Exit;
  B3268:
    D.ReturnFrame();
    Exit;
  B3269:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3282); goto B3282 end end else begin D.Step(3277); goto B3277 end;
  B3277:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3282); goto B3282 end;
  B3282:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3286); goto B3286 end else begin D.Step(3284); goto B3284 end;
  B3284:
    PC := 3285;
    D.Enter(14,D.Frame^);
    Exit;
  B3285:
    D.ReturnFrame();
    Exit;
  B3286:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3291); goto B3291 end;
  B3291:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3307); goto B3307 end else begin D.Step(3296); goto B3296 end;
  B3296:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3307); goto B3307 end else begin D.Step(3302); goto B3302 end;
  B3302:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3291); goto B3291 end;
  B3307:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3318); goto B3318 end else begin D.Step(3312); goto B3312 end;
  B3312:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  B3318:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(20)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := v2 and (v4);
    D.Words[D.Check(Int64(v1)+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(20)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := v7 and (v9);
    D.Words[D.Check(Int64(v6)+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Global(20)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    v15 := v12 and (v14);
    D.Words[D.Check(Int64(v11)+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 3343;
    D.Enter(39,D.Frame^);
    Exit;
  B3343:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B3344, B3357, B3359, B3367, B3372, B3374, B3376, B3381, B3386, B3392, B3397, B3402, B3404;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3344: goto B3344;
      3357: goto B3357;
      3359: goto B3359;
      3367: goto B3367;
      3372: goto B3372;
      3374: goto B3374;
      3376: goto B3376;
      3381: goto B3381;
      3386: goto B3386;
      3392: goto B3392;
      3397: goto B3397;
      3402: goto B3402;
      3404: goto B3404;
    else D.Trap('invalid continuation') end;
  B3344:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3359); goto B3359 end else begin D.Step(3357); goto B3357 end;
  B3357:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3372); goto B3372 end end else begin D.Step(3367); goto B3367 end;
  B3367:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3372); goto B3372 end;
  B3372:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3376); goto B3376 end else begin D.Step(3374); goto B3374 end;
  B3374:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3376:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3381); goto B3381 end;
  B3381:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3397); goto B3397 end else begin D.Step(3386); goto B3386 end;
  B3386:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3397); goto B3397 end else begin D.Step(3392); goto B3392 end;
  B3392:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(3381); goto B3381 end;
  B3397:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3404); goto B3404 end else begin D.Step(3402); goto B3402 end;
  B3402:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B3404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B3408, B3422, B3423, B3424, B3432, B3437, B3439, B3440, B3441, B3446, B3451, B3457, B3462, B3467, B3473, B3480, B3481, B3489;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3408: goto B3408;
      3422: goto B3422;
      3423: goto B3423;
      3424: goto B3424;
      3432: goto B3432;
      3437: goto B3437;
      3439: goto B3439;
      3440: goto B3440;
      3441: goto B3441;
      3446: goto B3446;
      3451: goto B3451;
      3457: goto B3457;
      3462: goto B3462;
      3467: goto B3467;
      3473: goto B3473;
      3480: goto B3480;
      3481: goto B3481;
      3489: goto B3489;
    else D.Trap('invalid continuation') end;
  B3408:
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
    if v5=0 then begin D.Step(3424); goto B3424 end else begin D.Step(3422); goto B3422 end;
  B3422:
    PC := 3423;
    D.Enter(13,D.Frame^);
    Exit;
  B3423:
    D.ReturnFrame();
    Exit;
  B3424:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3437); goto B3437 end end else begin D.Step(3432); goto B3432 end;
  B3432:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3437); goto B3437 end;
  B3437:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3441); goto B3441 end else begin D.Step(3439); goto B3439 end;
  B3439:
    PC := 3440;
    D.Enter(14,D.Frame^);
    Exit;
  B3440:
    D.ReturnFrame();
    Exit;
  B3441:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3446); goto B3446 end;
  B3446:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3462); goto B3462 end else begin D.Step(3451); goto B3451 end;
  B3451:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3462); goto B3462 end else begin D.Step(3457); goto B3457 end;
  B3457:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(3446); goto B3446 end;
  B3462:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3473); goto B3473 end else begin D.Step(3467); goto B3467 end;
  B3467:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  B3473:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3=0);
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.Step(3481); goto B3481 end else begin D.Step(3480); goto B3480 end;
  B3480:
    D.ReturnFrame();
    Exit;
  B3481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    D.Words[D.Check(Int64(v1)+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3489;
    D.Enter(39,D.Frame^);
    Exit;
  B3489:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B3490, B3511, B3512, B3513, B3522, B3527, B3529, B3530, B3531, B3536, B3541, B3548, B3553, B3558, B3564, B3569, B3572, B3574, B3575, B3612, B3652, B3659, B3663, B3670, B3679, B3683, B3690, B3711, B3718;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23: LongInt;
  begin
    case PC of
      3490: goto B3490;
      3511: goto B3511;
      3512: goto B3512;
      3513: goto B3513;
      3522: goto B3522;
      3527: goto B3527;
      3529: goto B3529;
      3530: goto B3530;
      3531: goto B3531;
      3536: goto B3536;
      3541: goto B3541;
      3548: goto B3548;
      3553: goto B3553;
      3558: goto B3558;
      3564: goto B3564;
      3569: goto B3569;
      3572: goto B3572;
      3574: goto B3574;
      3575: goto B3575;
      3612: goto B3612;
      3652: goto B3652;
      3659: goto B3659;
      3663: goto B3663;
      3670: goto B3670;
      3679: goto B3679;
      3683: goto B3683;
      3690: goto B3690;
      3711: goto B3711;
      3718: goto B3718;
    else D.Trap('invalid continuation') end;
  B3490:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Reserve(10);
    D.Words[D.Check(D.Frame^+10)] := v1;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+14)] := 2147483520;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^-2)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(3513); goto B3513 end else begin D.Step(3511); goto B3511 end;
  B3511:
    PC := 3512;
    D.Enter(13,D.Frame^);
    Exit;
  B3512:
    D.ReturnFrame();
    Exit;
  B3513:
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(Int64(v1)+12)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3527); goto B3527 end end else begin D.Step(3522); goto B3522 end;
  B3522:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(19)];
    v4 := Ord(v2 <> v3);
    D.ResultWord(v4);
    begin D.Step(3527); goto B3527 end;
  B3527:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3531); goto B3531 end else begin D.Step(3529); goto B3529 end;
  B3529:
    PC := 3530;
    D.Enter(14,D.Frame^);
    Exit;
  B3530:
    D.ReturnFrame();
    Exit;
  B3531:
    D.Words[D.Global(2)] := 1;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3536); goto B3536 end;
  B3536:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(3553); goto B3553 end else begin D.Step(3541); goto B3541 end;
  B3541:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^-1)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3553); goto B3553 end else begin D.Step(3548); goto B3548 end;
  B3548:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(3536); goto B3536 end;
  B3553:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3564); goto B3564 end else begin D.Step(3558); goto B3558 end;
  B3558:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 143;
    D.ReturnFrame();
    Exit;
  B3564:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(3572); goto B3572 end end else begin D.Step(3569); goto B3569 end;
  B3569:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(3572); goto B3572 end;
  B3572:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3575); goto B3575 end else begin D.Step(3574); goto B3574 end;
  B3574:
    D.ReturnFrame();
    Exit;
  B3575:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+14)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+14)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := D.Check(Int64(v10)+31);
    v12 := SarLongInt(v11,5 and 31);
    D.Words[D.Check(Int64(v8)+2)] := v12;
    v13 := D.Words[D.Check(D.Frame^+14)];
    v14 := D.Words[D.Check(D.Frame^+9)];
    v15 := D.Words[D.Check(Int64(v14)+5)];
    D.Words[D.Check(Int64(v13)+1)] := v15;
    v16 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v16)+5)] := 1;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(Int64(v17)+9)];
    v19 := D.Words[D.Check(D.Frame^+14)];
    v20 := D.Words[D.Check(Int64(v19)+2)];
    v21 := D.Words[D.Check(D.Frame^+14)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    v23 := LongInt(Int64(v20) * (v22));
    D.ResultWord(v18);
    D.ResultWord(v23);
    PC := 3612;
    D.Invoke(D.Target(4),3);
    Exit;
  B3612:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+8)] := 0;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v7)+1)] := 1;
    v8 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v8)+2)] := 1;
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v9)+9)] := 0;
    v10 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v10)+5)] := 0;
    v11 := D.Words[D.Check(D.Frame^+10)];
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := D.Words[D.Check(Int64(v12)+5)];
    D.Words[D.Check(Int64(v11)+7)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v14)+3)] := 0;
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    D.ResultWord(v18);
    D.ResultWord(v19);
    PC := 3652;
    D.Invoke(D.Target(10),24);
    Exit;
  B3652:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(3663); goto B3663 end else begin D.Step(3659); goto B3659 end;
  B3659:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(3670); goto B3670 end;
  B3663:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(D.Frame^+12)] := v5;
    begin D.Step(3670); goto B3670 end;
  B3670:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(3683); goto B3683 end else begin D.Step(3679); goto B3679 end;
  B3679:
    D.Words[D.Check(D.Frame^+13)] := 0;
    begin D.Step(3690); goto B3690 end;
  B3683:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := SarLongInt(v4,1 and 31);
    D.Words[D.Check(D.Frame^+13)] := v5;
    begin D.Step(3690); goto B3690 end;
  B3690:
    v1 := D.Reserve(4);
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 3711;
    D.Invoke(D.Target(10),29);
    Exit;
  B3711:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^-2)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3718;
    D.Enter(39,D.Frame^);
    Exit;
  B3718:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B3719, B3737;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      3719: goto B3719;
      3737: goto B3737;
    else D.Trap('invalid continuation') end;
  B3719:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v6) * (v8));
    v10 := LongInt(Int64(v5) + (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(4)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.ResultWord(v10);
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 3737;
    D.Invoke(D.Target(4),1);
    Exit;
  B3737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B3738, B3750, B3758, B3764, B3771, B3778, B3785, B3792, B3799, B3806, B3813, B3820, B3827, B3834, B3841, B3848, B3855, B3862, B3869, B3877, B3885, B3893, B3901;
  var v1, v2: LongInt;
  begin
    case PC of
      3738: goto B3738;
      3750: goto B3750;
      3758: goto B3758;
      3764: goto B3764;
      3771: goto B3771;
      3778: goto B3778;
      3785: goto B3785;
      3792: goto B3792;
      3799: goto B3799;
      3806: goto B3806;
      3813: goto B3813;
      3820: goto B3820;
      3827: goto B3827;
      3834: goto B3834;
      3841: goto B3841;
      3848: goto B3848;
      3855: goto B3855;
      3862: goto B3862;
      3869: goto B3869;
      3877: goto B3877;
      3885: goto B3885;
      3893: goto B3893;
      3901: goto B3901;
    else D.Trap('invalid continuation') end;
  B3738:
    v1 := D.Global(4);
    D.Store(v1);
    D.ResultWord(11);
    D.ResultWord(11);
    D.ResultWord(0);
    D.ResultWord(24);
    D.ResultWord(0);
    PC := 3750;
    D.Invoke(D.Target(7),1);
    Exit;
  B3750:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(7),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3764); goto B3764 end else begin D.Step(3758); goto B3758 end;
  B3758:
    v1 := D.ExternalWord(D.Target(7),4);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3764:
    v1 := D.Pool()+15;
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3771;
    D.Enter(41,D.Frame^);
    Exit;
  B3771:
    v1 := D.Pool()+26;
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3778;
    D.Enter(41,D.Frame^);
    Exit;
  B3778:
    v1 := D.Pool()+114;
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3785;
    D.Enter(41,D.Frame^);
    Exit;
  B3785:
    v1 := D.Pool()+137;
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3792;
    D.Enter(41,D.Frame^);
    Exit;
  B3792:
    v1 := D.Pool()+148;
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3799;
    D.Enter(41,D.Frame^);
    Exit;
  B3799:
    v1 := D.Pool()+159;
    D.ResultWord(6);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3806;
    D.Enter(41,D.Frame^);
    Exit;
  B3806:
    v1 := D.Pool()+170;
    D.ResultWord(7);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3813;
    D.Enter(41,D.Frame^);
    Exit;
  B3813:
    v1 := D.Pool()+181;
    D.ResultWord(8);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3820;
    D.Enter(41,D.Frame^);
    Exit;
  B3820:
    v1 := D.Pool()+192;
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3827;
    D.Enter(41,D.Frame^);
    Exit;
  B3827:
    v1 := D.Pool()+203;
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3834;
    D.Enter(41,D.Frame^);
    Exit;
  B3834:
    v1 := D.Pool()+214;
    D.ResultWord(11);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3841;
    D.Enter(41,D.Frame^);
    Exit;
  B3841:
    v1 := D.Pool()+81;
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3848;
    D.Enter(41,D.Frame^);
    Exit;
  B3848:
    v1 := D.Pool()+92;
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3855;
    D.Enter(41,D.Frame^);
    Exit;
  B3855:
    v1 := D.Pool()+103;
    D.ResultWord(14);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3862;
    D.Enter(41,D.Frame^);
    Exit;
  B3862:
    v1 := D.Pool()+48;
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3869;
    D.Enter(41,D.Frame^);
    Exit;
  B3869:
    v1 := D.Pool()+59;
    D.ResultWord(17);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3877;
    D.Enter(41,D.Frame^);
    Exit;
  B3877:
    v1 := D.Pool()+37;
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3885;
    D.Enter(41,D.Frame^);
    Exit;
  B3885:
    v1 := D.Pool()+125;
    D.ResultWord(18);
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 3893;
    D.Enter(41,D.Frame^);
    Exit;
  B3893:
    v1 := D.Pool()+70;
    D.ResultWord(19);
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3901;
    D.Enter(41,D.Frame^);
    Exit;
  B3901:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3902, B3930, B3936, B3942, B4015, B4018, B4026, B4031, B4040;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      3902: goto B3902;
      3930: goto B3930;
      3936: goto B3936;
      3942: goto B3942;
      4015: goto B4015;
      4018: goto B4018;
      4026: goto B4026;
      4031: goto B4031;
      4040: goto B4040;
    else D.Trap('invalid continuation') end;
  B3902:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(19)] := 5721431;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    v1 := D.Global(20);
    D.ResultWord(1145913892);
    D.ResultWord(v1);
    PC := 3930;
    D.Invoke(D.Target(9),8);
    Exit;
  B3930:
    v1 := D.ExternalWord(D.Target(9),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3942); goto B3942 end else begin D.Step(3936); goto B3936 end;
  B3936:
    v1 := D.ExternalWord(D.Target(9),3);
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3942:
    v1 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(21)];
    v3 := D.ExternalWord(D.Target(9),4);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Words[D.Check(Int64(v2)+2)] := v4;
    v5 := D.Words[D.Global(21)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Global(21)];
    v7 := D.ExternalWord(D.Target(9),4);
    v8 := D.Words[D.Check(Int64(v7)+3)];
    D.Words[D.Check(Int64(v6)+3)] := v8;
    v9 := D.Words[D.Global(22)];
    v10 := D.Words[D.Global(20)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v12)+8)] := 0;
    v13 := D.Words[D.Global(22)];
    v14 := D.Words[D.Check(Int64(v13)+1)];
    D.Words[D.Check(Int64(v13)+2)] := v14;
    v15 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v15)+0)] := 0;
    v16 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v16)+9)] := 0;
    v17 := D.Words[D.Global(22)];
    D.Words[D.Check(Int64(v17)+3)] := 0;
    v18 := D.Words[D.Global(22)];
    v19 := LongInt(Int64(v18) + (4));
    v20 := D.Words[D.Global(21)];
    D.ForwardWords(v19,v20,4);
    D.Words[D.Global(7)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(13)] := 0;
    PC := 4015;
    D.Enter(40,D.Frame^);
    Exit;
  B4015:
    PC := 4018;
    D.Invoke(D.Target(12),8);
    Exit;
  B4018:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 1);
    if v3=0 then begin D.Step(4031); goto B4031 end else begin D.Step(4026); goto B4026 end;
  B4026:
    D.Words[D.Global(23)] := 0;
    begin D.Step(4040); goto B4040 end;
  B4031:
    v1 := D.ExternalWord(D.Target(12),4);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    D.Words[D.Global(23)] := v4;
    begin D.Step(4040); goto B4040 end;
  B4040:
    D.Words[D.Global(14)] := 0;
    D.Words[D.Global(16)] := 7;
    D.Words[D.Global(15)] := 8;
    D.Words[D.Global(17)] := 15;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    168..168: Routine11;
    175..175: Routine12;
    182..182: Routine13;
    188..192: Routine14;
    194..213: Routine15;
    214..336: Routine1;
    343..393: Routine2;
    394..423: Routine4;
    429..458: Routine3;
    464..586: Routine17;
    589..656: Routine18;
    657..1029: Routine19;
    1030..1071: Routine20;
    1072..1270: Routine21;
    1271..1355: Routine22;
    1358..1440: Routine23;
    1443..1798: Routine16;
    1799..1853: Routine25;
    1856..2001: Routine24;
    2002..2044: Routine27;
    2047..2060: Routine28;
    2061..2095: Routine30;
    2098..2242: Routine29;
    2243..2273: Routine32;
    2276..2436: Routine31;
    2437..2447: Routine33;
    2448..2689: Routine26;
    2690..2740: Routine34;
    2741..2772: Routine35;
    2773..2857: Routine36;
    2858..2987: Routine5;
    2988..3016: Routine37;
    3017..3079: Routine38;
    3083..3122: Routine39;
    3123..3254: Routine6;
    3255..3343: Routine9;
    3344..3404: Routine7;
    3408..3489: Routine8;
    3490..3718: Routine10;
    3719..3737: Routine41;
    3738..3901: Routine40;
    3902..4040: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
