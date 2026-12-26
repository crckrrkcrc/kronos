unit ExAot713_pcGenCmd;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from kr/pcGenCmd.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init713(var Image: TCodeModule);
procedure Run713(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init713(var Image: TCodeModule);
  const DataBytes: array[0..1331] of Byte = (
    112,99,71,101,110,67,109,100,0,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,0,0,0,0,1,0,0,0,255,255,255,255,0,0,0,0,255,255,255,255,0,0,0,0,255,255,255,255,
    0,0,0,0,255,255,255,255,0,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,254,255,255,255,255,255,255,255,
    255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,
    255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,1,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,1,0,0,0,
    1,0,0,0,1,0,0,0,1,0,0,0,253,255,255,255,253,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,
    255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,
    255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,254,255,255,255,254,255,255,255,254,255,255,255,254,255,255,255,254,255,255,255,
    254,255,255,255,254,255,255,255,254,255,255,255,254,255,255,255,254,255,255,255,254,255,255,255,254,255,255,255,254,255,255,255,
    254,255,255,255,254,255,255,255,254,255,255,255,0,0,0,0,0,0,0,0,1,0,0,0,255,255,255,255,255,255,255,255,
    254,255,255,255,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,
    255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,
    255,255,255,255,0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,255,
    0,0,0,0,0,0,0,0,255,255,255,255,255,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,0,
    1,0,0,0,255,255,255,255,254,255,255,255,253,255,255,255,0,0,0,0,255,255,255,255,0,0,0,0,0,0,0,0,
    255,255,255,255,0,0,0,0,0,0,0,0,253,255,255,255,0,0,0,0,1,0,0,0,0,0,0,0,1,0,0,0,
    1,0,0,0,254,255,255,255,255,255,255,255,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,0,0,0,0,0,0,0,0,254,255,255,255,254,255,255,255,254,255,255,255,255,255,255,255,255,255,255,255,
    255,255,255,255,254,255,255,255,254,255,255,255,255,255,255,255,1,0,0,0,254,255,255,255,1,0,0,0,254,255,255,255,
    252,255,255,255,251,255,255,255,0,0,0,0,0,0,0,0,1,0,0,0,1,0,0,0,255,255,255,255,255,255,255,255,
    254,255,255,255,255,255,255,255,0,0,0,0,254,255,255,255,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,255,255,255,255,0,0,0,0,151,6,0,0,235,6,0,0,9,7,0,0,139,7,0,0,159,7,0,0,
    108,8,0,0,14,8,0,0,60,8,0,0,179,7,0,0,230,7,0,0,6,8,0,0,115,8,0,0,115,116,111,114,
    101,49,58,32,105,108,108,101,103,97,108,32,109,111,100,101,32,37,100,0,146,8,0,0,223,8,0,0,253,8,0,0,
    115,9,0,0,33,10,0,0,33,10,0,0,208,9,0,0,247,9,0,0,135,9,0,0,177,9,0,0,203,9,0,0,
    83,10,0,0,18,11,0,0,135,10,0,0,18,11,0,0,56,11,0,0,56,11,0,0,18,11,0,0,18,11,0,0,
    215,10,0,0,251,10,0,0,14,11,0,0,60,11,0,0,136,0,0,0,169,0,0,0,199,0,0,0,221,0,0,0,
    96,1,0,0,19,2,0,0,72,2,0,0,105,2,0,0,125,2,0,0,200,2,0,0,236,2,0,0,3,3,0,0,
    82,3,0,0,110,3,0,0,164,3,0,0,231,3,0,0,25,4,0,0,64,4,0,0,103,4,0,0,192,4,0,0,
    3,5,0,0,51,5,0,0,102,5,0,0,175,5,0,0,222,5,0,0,41,6,0,0,72,6,0,0,177,1,0,0,
    237,1,0,0,121,6,0,0,116,8,0,0,54,10,0,0,139,1,0,0);

  begin with Image do begin
    Name := 'pcGenCmd'; Path := Name+'.pas';
    Pool := 299; Procs := 34; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 15; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 227;
    Imports[1].Target := 715;
    Imports[2].Target := 234;
    Imports[3].Target := 231;
    Imports[4].Target := 226;
    Imports[5].Target := 55;
    Imports[6].Target := 862;
  end end;

procedure Run713(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B136, B146, B161;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      136: goto B136;
      146: goto B146;
      161: goto B161;
    else D.Trap('invalid continuation') end;
  B136:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(3)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := Ord(v4 > v6);
    if v7=0 then begin D.Step(161); goto B161 end else begin D.Step(146); goto B146 end;
  B146:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(3)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) + (4000));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 161;
    D.Invoke(D.Target(3),10);
    Exit;
  B161:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Words[D.Global(4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B169, B175, B188;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      169: goto B169;
      175: goto B175;
      188: goto B188;
    else D.Trap('invalid continuation') end;
  B169:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(188); goto B188 end else begin D.Step(175); goto B175 end;
  B175:
    v1 := D.Global(2);
    v2 := D.Global(3);
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) + (4000));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 188;
    D.Invoke(D.Target(3),10);
    Exit;
  B188:
    v1 := D.Words[D.Global(2)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(3)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B199, B202, B218, B220;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      199: goto B199;
      202: goto B202;
      218: goto B218;
      220: goto B220;
    else D.Trap('invalid continuation') end;
  B199:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 202;
    D.Enter(2,D.Frame^);
    Exit;
  B202:
    v1 := D.Global(5);
    v2 := D.Pool()+3;
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    Inc(D.Words[D.Check(v1)],v4);
    v5 := D.Words[D.Global(5)];
    v6 := D.Words[D.Global(6)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(220); goto B220 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Global(5)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(220); goto B220 end;
  B220:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B221, B227, B233, B237, B238, B245, B248, B250, B251, B260, B263, B265, B269, B270, B275, B278, B279, B282, B284, B288, B293, B298, B299, B306, B308, B311, B314, B315, B325, B328, B331, B332, B335, B337, B341, B346, B351;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      221: goto B221;
      227: goto B227;
      233: goto B233;
      237: goto B237;
      238: goto B238;
      245: goto B245;
      248: goto B248;
      250: goto B250;
      251: goto B251;
      260: goto B260;
      263: goto B263;
      265: goto B265;
      269: goto B269;
      270: goto B270;
      275: goto B275;
      278: goto B278;
      279: goto B279;
      282: goto B282;
      284: goto B284;
      288: goto B288;
      293: goto B293;
      298: goto B298;
      299: goto B299;
      306: goto B306;
      308: goto B308;
      311: goto B311;
      314: goto B314;
      315: goto B315;
      325: goto B325;
      328: goto B328;
      331: goto B331;
      332: goto B332;
      335: goto B335;
      337: goto B337;
      341: goto B341;
      346: goto B346;
      351: goto B351;
    else D.Trap('invalid continuation') end;
  B221:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(299); goto B299 end else begin D.Step(227); goto B227 end;
  B227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(238); goto B238 end else begin D.Step(233); goto B233 end;
  B233:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(0) + (v1));
    D.ResultWord(v2);
    PC := 237;
    D.Enter(3,D.Frame^);
    Exit;
  B237:
    D.ReturnFrame();
    Exit;
  B238:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(251); goto B251 end else begin D.Step(245); goto B245 end;
  B245:
    D.ResultWord(16);
    PC := 248;
    D.Enter(3,D.Frame^);
    Exit;
  B248:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 250;
    D.Enter(2,D.Frame^);
    Exit;
  B250:
    D.ReturnFrame();
    Exit;
  B251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 65536);
    if v2=0 then begin D.Step(270); goto B270 end else begin D.Step(260); goto B260 end;
  B260:
    D.ResultWord(17);
    PC := 263;
    D.Enter(3,D.Frame^);
    Exit;
  B263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 265;
    D.Enter(2,D.Frame^);
    Exit;
  B265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 269;
    D.Enter(2,D.Frame^);
    Exit;
  B269:
    D.ReturnFrame();
    Exit;
  B270:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(279); goto B279 end else begin D.Step(275); goto B275 end;
  B275:
    D.ResultWord(19);
    PC := 278;
    D.Enter(3,D.Frame^);
    Exit;
  B278:
    D.ReturnFrame();
    Exit;
  B279:
    D.ResultWord(18);
    PC := 282;
    D.Enter(3,D.Frame^);
    Exit;
  B282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 284;
    D.Enter(2,D.Frame^);
    Exit;
  B284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 288;
    D.Enter(2,D.Frame^);
    Exit;
  B288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 293;
    D.Enter(2,D.Frame^);
    Exit;
  B293:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),24 and 31));
    D.ResultWord(v2);
    PC := 298;
    D.Enter(2,D.Frame^);
    Exit;
  B298:
    D.ReturnFrame();
    Exit;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(315); goto B315 end else begin D.Step(306); goto B306 end;
  B306:
    D.ResultWord(1);
    PC := 308;
    D.Enter(3,D.Frame^);
    Exit;
  B308:
    D.ResultWord(181);
    PC := 311;
    D.Enter(3,D.Frame^);
    Exit;
  B311:
    D.ResultWord(143);
    PC := 314;
    D.Enter(3,D.Frame^);
    Exit;
  B314:
    D.ReturnFrame();
    Exit;
  B315:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := Ord(v2 < 65536);
    if v3=0 then begin D.Step(332); goto B332 end else begin D.Step(325); goto B325 end;
  B325:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 328;
    D.Enter(4,D.Frame^);
    Exit;
  B328:
    D.ResultWord(167);
    PC := 331;
    D.Enter(3,D.Frame^);
    Exit;
  B331:
    D.ReturnFrame();
    Exit;
  B332:
    D.ResultWord(18);
    PC := 335;
    D.Enter(3,D.Frame^);
    Exit;
  B335:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 337;
    D.Enter(2,D.Frame^);
    Exit;
  B337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 341;
    D.Enter(2,D.Frame^);
    Exit;
  B341:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 346;
    D.Enter(2,D.Frame^);
    Exit;
  B346:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),24 and 31));
    D.ResultWord(v2);
    PC := 351;
    D.Enter(2,D.Frame^);
    Exit;
  B351:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B352, B357, B358, B364, B371, B374, B376, B377, B382, B384, B387, B388, B391, B394;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      352: goto B352;
      357: goto B357;
      358: goto B358;
      364: goto B364;
      371: goto B371;
      374: goto B374;
      376: goto B376;
      377: goto B377;
      382: goto B382;
      384: goto B384;
      387: goto B387;
      388: goto B388;
      391: goto B391;
      394: goto B394;
    else D.Trap('invalid continuation') end;
  B352:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(358); goto B358 end else begin D.Step(357); goto B357 end;
  B357:
    D.ReturnFrame();
    Exit;
  B358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 16);
    if v2=0 then begin D.Step(377); goto B377 end else begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(377); goto B377 end else begin D.Step(371); goto B371 end;
  B371:
    D.ResultWord(22);
    PC := 374;
    D.Enter(3,D.Frame^);
    Exit;
  B374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 376;
    D.Enter(2,D.Frame^);
    Exit;
  B376:
    D.ReturnFrame();
    Exit;
  B377:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(388); goto B388 end else begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 384;
    D.Enter(4,D.Frame^);
    Exit;
  B384:
    D.ResultWord(136);
    PC := 387;
    D.Enter(3,D.Frame^);
    Exit;
  B387:
    D.ReturnFrame();
    Exit;
  B388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 391;
    D.Enter(4,D.Frame^);
    Exit;
  B391:
    D.ResultWord(137);
    PC := 394;
    D.Enter(3,D.Frame^);
    Exit;
  B394:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B395, B402, B409, B411, B418, B420, B427, B429;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      395: goto B395;
      402: goto B402;
      409: goto B409;
      411: goto B411;
      418: goto B418;
      420: goto B420;
      427: goto B427;
      429: goto B429;
    else D.Trap('invalid continuation') end;
  B395:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    begin D.Step(402); goto B402 end;
  B402:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(411); goto B411 end else begin D.Step(409); goto B409 end;
  B409:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B411:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if Cardinal(v3)>31 then D.Trap('set element');
    v4 := LongInt(Cardinal(1) shl v3);
    v5 := Ord(v1 = v4);
    if v5=0 then begin D.Step(420); goto B420 end else begin D.Step(418); goto B418 end;
  B418:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B420:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 30);
    if v3=0 then begin D.Step(429); goto B429 end else begin D.Step(427); goto B427 end;
  B427:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B429:
    v1 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(402); goto B402 end;
  end;
  procedure Routine28;
  label B433, B440, B443, B445, B446, B451, B452, B458, B461, B462, B467, B470, B473, B474, B479, B481, B483, B486, B487, B489, B492;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      433: goto B433;
      440: goto B440;
      443: goto B443;
      445: goto B445;
      446: goto B446;
      451: goto B451;
      452: goto B452;
      458: goto B458;
      461: goto B461;
      462: goto B462;
      467: goto B467;
      470: goto B470;
      473: goto B473;
      474: goto B474;
      479: goto B479;
      481: goto B481;
      483: goto B483;
      486: goto B486;
      487: goto B487;
      489: goto B489;
      492: goto B492;
    else D.Trap('invalid continuation') end;
  B433:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(446); goto B446 end else begin D.Step(440); goto B440 end;
  B440:
    D.ResultWord(177);
    PC := 443;
    D.Enter(3,D.Frame^);
    Exit;
  B443:
    D.ResultWord(0);
    PC := 445;
    D.Enter(3,D.Frame^);
    Exit;
  B445:
    D.ReturnFrame();
    Exit;
  B446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(452); goto B452 end else begin D.Step(451); goto B451 end;
  B451:
    D.ReturnFrame();
    Exit;
  B452:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(462); goto B462 end else begin D.Step(458); goto B458 end;
  B458:
    D.ResultWord(167);
    PC := 461;
    D.Enter(3,D.Frame^);
    Exit;
  B461:
    D.ReturnFrame();
    Exit;
  B462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(474); goto B474 end else begin D.Step(467); goto B467 end;
  B467:
    D.ResultWord(181);
    PC := 470;
    D.Enter(3,D.Frame^);
    Exit;
  B470:
    D.ResultWord(136);
    PC := 473;
    D.Enter(3,D.Frame^);
    Exit;
  B473:
    D.ReturnFrame();
    Exit;
  B474:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 479;
    D.Enter(33,D.Frame^);
    Exit;
  B479:
    v1 := D.Argument();
    if v1=0 then begin D.Step(487); goto B487 end else begin D.Step(481); goto B481 end;
  B481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 483;
    D.Enter(4,D.Frame^);
    Exit;
  B483:
    D.ResultWord(140);
    PC := 486;
    D.Enter(3,D.Frame^);
    Exit;
  B486:
    D.ReturnFrame();
    Exit;
  B487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 489;
    D.Enter(4,D.Frame^);
    Exit;
  B489:
    D.ResultWord(138);
    PC := 492;
    D.Enter(3,D.Frame^);
    Exit;
  B492:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B493, B501, B502, B508, B511, B512, B517, B519, B521, B524, B525, B527, B530;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      493: goto B493;
      501: goto B501;
      502: goto B502;
      508: goto B508;
      511: goto B511;
      512: goto B512;
      517: goto B517;
      519: goto B519;
      521: goto B521;
      524: goto B524;
      525: goto B525;
      527: goto B527;
      530: goto B530;
    else D.Trap('invalid continuation') end;
  B493:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(502); goto B502 end else begin D.Step(501); goto B501 end;
  B501:
    D.ReturnFrame();
    Exit;
  B502:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(512); goto B512 end else begin D.Step(508); goto B508 end;
  B508:
    D.ResultWord(167);
    PC := 511;
    D.Enter(3,D.Frame^);
    Exit;
  B511:
    D.ReturnFrame();
    Exit;
  B512:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 517;
    D.Enter(33,D.Frame^);
    Exit;
  B517:
    v1 := D.Argument();
    if v1=0 then begin D.Step(525); goto B525 end else begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 521;
    D.Enter(4,D.Frame^);
    Exit;
  B521:
    D.ResultWord(141);
    PC := 524;
    D.Enter(3,D.Frame^);
    Exit;
  B524:
    D.ReturnFrame();
    Exit;
  B525:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 527;
    D.Enter(4,D.Frame^);
    Exit;
  B527:
    D.ResultWord(139);
    PC := 530;
    D.Enter(3,D.Frame^);
    Exit;
  B530:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B531, B537, B543, B548, B549, B554, B561, B564, B566, B567, B570, B572, B574, B577, B580, B583;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      531: goto B531;
      537: goto B537;
      543: goto B543;
      548: goto B548;
      549: goto B549;
      554: goto B554;
      561: goto B561;
      564: goto B564;
      566: goto B566;
      567: goto B567;
      570: goto B570;
      572: goto B572;
      574: goto B574;
      577: goto B577;
      580: goto B580;
      583: goto B583;
    else D.Trap('invalid continuation') end;
  B531:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 2);
    if v3=0 then begin D.Step(549); goto B549 end else begin D.Step(537); goto B537 end;
  B537:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(549); goto B549 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(80) + (v1));
    D.ResultWord(v2);
    PC := 548;
    D.Enter(3,D.Frame^);
    Exit;
  B548:
    D.ReturnFrame();
    Exit;
  B549:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(567); goto B567 end else begin D.Step(554); goto B554 end;
  B554:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(567); goto B567 end else begin D.Step(561); goto B561 end;
  B561:
    D.ResultWord(49);
    PC := 564;
    D.Enter(3,D.Frame^);
    Exit;
  B564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 566;
    D.Enter(2,D.Frame^);
    Exit;
  B566:
    D.ReturnFrame();
    Exit;
  B567:
    D.ResultWord(21);
    PC := 570;
    D.Enter(3,D.Frame^);
    Exit;
  B570:
    D.ResultWord(0);
    PC := 572;
    D.Enter(2,D.Frame^);
    Exit;
  B572:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 574;
    D.Enter(4,D.Frame^);
    Exit;
  B574:
    D.ResultWord(136);
    PC := 577;
    D.Enter(3,D.Frame^);
    Exit;
  B577:
    D.ResultWord(240);
    PC := 580;
    D.Enter(3,D.Frame^);
    Exit;
  B580:
    D.ResultWord(112);
    PC := 583;
    D.Enter(3,D.Frame^);
    Exit;
  B583:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B584, B590, B593, B595, B597, B598, B605, B608, B611, B616;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      584: goto B584;
      590: goto B590;
      593: goto B593;
      595: goto B595;
      597: goto B597;
      598: goto B598;
      605: goto B605;
      608: goto B608;
      611: goto B611;
      616: goto B616;
    else D.Trap('invalid continuation') end;
  B584:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(598); goto B598 end else begin D.Step(590); goto B590 end;
  B590:
    D.ResultWord(21);
    PC := 593;
    D.Enter(3,D.Frame^);
    Exit;
  B593:
    D.ResultWord(0);
    PC := 595;
    D.Enter(2,D.Frame^);
    Exit;
  B595:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 597;
    D.Enter(5,D.Frame^);
    Exit;
  B597:
    D.ReturnFrame();
    Exit;
  B598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 256);
    if v2=0 then begin D.Step(616); goto B616 end else begin D.Step(605); goto B605 end;
  B605:
    D.ResultWord(21);
    PC := 608;
    D.Enter(3,D.Frame^);
    Exit;
  B608:
    D.ResultWord(255);
    PC := 611;
    D.Enter(2,D.Frame^);
    Exit;
  B611:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (255));
    D.ResultWord(v2);
    PC := 616;
    D.Enter(5,D.Frame^);
    Exit;
  B616:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B617, B623, B630, B632, B633, B636;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      617: goto B617;
      623: goto B623;
      630: goto B630;
      632: goto B632;
      633: goto B633;
      636: goto B636;
    else D.Trap('invalid continuation') end;
  B617:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(633); goto B633 end else begin D.Step(623); goto B623 end;
  B623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(633); goto B633 end else begin D.Step(630); goto B630 end;
  B630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 632;
    D.Enter(6,D.Frame^);
    Exit;
  B632:
    D.ReturnFrame();
    Exit;
  B633:
    D.ResultWord(112);
    PC := 636;
    D.Enter(3,D.Frame^);
    Exit;
  B636:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B637, B643, B649, B654, B655, B660, B667, B670, B672, B673, B681, B686, B689, B694, B695, B698, B700, B702, B705, B708, B711;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      637: goto B637;
      643: goto B643;
      649: goto B649;
      654: goto B654;
      655: goto B655;
      660: goto B660;
      667: goto B667;
      670: goto B670;
      672: goto B672;
      673: goto B673;
      681: goto B681;
      686: goto B686;
      689: goto B689;
      694: goto B694;
      695: goto B695;
      698: goto B698;
      700: goto B700;
      702: goto B702;
      705: goto B705;
      708: goto B708;
      711: goto B711;
    else D.Trap('invalid continuation') end;
  B637:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 4);
    if v3=0 then begin D.Step(655); goto B655 end else begin D.Step(643); goto B643 end;
  B643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(655); goto B655 end else begin D.Step(649); goto B649 end;
  B649:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(48) + (v1));
    D.ResultWord(v2);
    PC := 654;
    D.Enter(3,D.Frame^);
    Exit;
  B654:
    D.ReturnFrame();
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(673); goto B673 end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(673); goto B673 end else begin D.Step(667); goto B667 end;
  B667:
    D.ResultWord(48);
    PC := 670;
    D.Enter(3,D.Frame^);
    Exit;
  B670:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 672;
    D.Enter(2,D.Frame^);
    Exit;
  B672:
    D.ReturnFrame();
    Exit;
  B673:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(256);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(695); goto B695 end else begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(695); goto B695 end else begin D.Step(686); goto B686 end;
  B686:
    D.ResultWord(243);
    PC := 689;
    D.Enter(3,D.Frame^);
    Exit;
  B689:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 694;
    D.Enter(2,D.Frame^);
    Exit;
  B694:
    D.ReturnFrame();
    Exit;
  B695:
    D.ResultWord(20);
    PC := 698;
    D.Enter(3,D.Frame^);
    Exit;
  B698:
    D.ResultWord(0);
    PC := 700;
    D.Enter(2,D.Frame^);
    Exit;
  B700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 702;
    D.Enter(4,D.Frame^);
    Exit;
  B702:
    D.ResultWord(136);
    PC := 705;
    D.Enter(3,D.Frame^);
    Exit;
  B705:
    D.ResultWord(240);
    PC := 708;
    D.Enter(3,D.Frame^);
    Exit;
  B708:
    D.ResultWord(112);
    PC := 711;
    D.Enter(3,D.Frame^);
    Exit;
  B711:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B712, B721, B724, B726, B728, B729, B736, B739, B742, B747;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      712: goto B712;
      721: goto B721;
      724: goto B724;
      726: goto B726;
      728: goto B728;
      729: goto B729;
      736: goto B736;
      739: goto B739;
      742: goto B742;
      747: goto B747;
    else D.Trap('invalid continuation') end;
  B712:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(256);
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(729); goto B729 end else begin D.Step(721); goto B721 end;
  B721:
    D.ResultWord(20);
    PC := 724;
    D.Enter(3,D.Frame^);
    Exit;
  B724:
    D.ResultWord(0);
    PC := 726;
    D.Enter(2,D.Frame^);
    Exit;
  B726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 728;
    D.Enter(5,D.Frame^);
    Exit;
  B728:
    D.ReturnFrame();
    Exit;
  B729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 256);
    if v2=0 then begin D.Step(747); goto B747 end else begin D.Step(736); goto B736 end;
  B736:
    D.ResultWord(20);
    PC := 739;
    D.Enter(3,D.Frame^);
    Exit;
  B739:
    D.ResultWord(255);
    PC := 742;
    D.Enter(2,D.Frame^);
    Exit;
  B742:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (255));
    D.ResultWord(v2);
    PC := 747;
    D.Enter(5,D.Frame^);
    Exit;
  B747:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B748, B757, B764, B766, B767, B770;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      748: goto B748;
      757: goto B757;
      764: goto B764;
      766: goto B766;
      767: goto B767;
      770: goto B770;
    else D.Trap('invalid continuation') end;
  B748:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := -(256);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(767); goto B767 end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(767); goto B767 end else begin D.Step(764); goto B764 end;
  B764:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 766;
    D.Enter(9,D.Frame^);
    Exit;
  B766:
    D.ReturnFrame();
    Exit;
  B767:
    D.ResultWord(112);
    PC := 770;
    D.Enter(3,D.Frame^);
    Exit;
  B770:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B771, B777, B783, B788, B789, B794, B801, B804, B806, B807, B812, B815, B819, B822, B825, B828, B829, B834, B837, B840, B843, B846, B849;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      771: goto B771;
      777: goto B777;
      783: goto B783;
      788: goto B788;
      789: goto B789;
      794: goto B794;
      801: goto B801;
      804: goto B804;
      806: goto B806;
      807: goto B807;
      812: goto B812;
      815: goto B815;
      819: goto B819;
      822: goto B822;
      825: goto B825;
      828: goto B828;
      829: goto B829;
      834: goto B834;
      837: goto B837;
      840: goto B840;
      843: goto B843;
      846: goto B846;
      849: goto B849;
    else D.Trap('invalid continuation') end;
  B771:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(789); goto B789 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(789); goto B789 end else begin D.Step(783); goto B783 end;
  B783:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(112) + (v1));
    D.ResultWord(v2);
    PC := 788;
    D.Enter(3,D.Frame^);
    Exit;
  B788:
    D.ReturnFrame();
    Exit;
  B789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(807); goto B807 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(807); goto B807 end else begin D.Step(801); goto B801 end;
  B801:
    D.ResultWord(51);
    PC := 804;
    D.Enter(3,D.Frame^);
    Exit;
  B804:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 806;
    D.Enter(2,D.Frame^);
    Exit;
  B806:
    D.ReturnFrame();
    Exit;
  B807:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(829); goto B829 end else begin D.Step(812); goto B812 end;
  B812:
    D.ResultWord(240);
    PC := 815;
    D.Enter(3,D.Frame^);
    Exit;
  B815:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (15));
    D.ResultWord(v2);
    PC := 819;
    D.Enter(4,D.Frame^);
    Exit;
  B819:
    D.ResultWord(136);
    PC := 822;
    D.Enter(3,D.Frame^);
    Exit;
  B822:
    D.ResultWord(240);
    PC := 825;
    D.Enter(3,D.Frame^);
    Exit;
  B825:
    D.ResultWord(127);
    PC := 828;
    D.Enter(3,D.Frame^);
    Exit;
  B828:
    D.ReturnFrame();
    Exit;
  B829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(849); goto B849 end else begin D.Step(834); goto B834 end;
  B834:
    D.ResultWord(240);
    PC := 837;
    D.Enter(3,D.Frame^);
    Exit;
  B837:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 840;
    D.Enter(4,D.Frame^);
    Exit;
  B840:
    D.ResultWord(137);
    PC := 843;
    D.Enter(3,D.Frame^);
    Exit;
  B843:
    D.ResultWord(240);
    PC := 846;
    D.Enter(3,D.Frame^);
    Exit;
  B846:
    D.ResultWord(112);
    PC := 849;
    D.Enter(3,D.Frame^);
    Exit;
  B849:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B850, B858, B862, B865, B866, B871, B874, B877;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      850: goto B850;
      858: goto B858;
      862: goto B862;
      865: goto B865;
      866: goto B866;
      871: goto B871;
      874: goto B874;
      877: goto B877;
    else D.Trap('invalid continuation') end;
  B850:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 256);
    if v3=0 then begin D.Step(866); goto B866 end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (15));
    D.ResultWord(v2);
    PC := 862;
    D.Enter(4,D.Frame^);
    Exit;
  B862:
    D.ResultWord(136);
    PC := 865;
    D.Enter(3,D.Frame^);
    Exit;
  B865:
    D.ReturnFrame();
    Exit;
  B866:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(877); goto B877 end else begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 874;
    D.Enter(4,D.Frame^);
    Exit;
  B874:
    D.ResultWord(137);
    PC := 877;
    D.Enter(3,D.Frame^);
    Exit;
  B877:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B878, B884, B890, B895, B896, B901, B908, B911, B913, B914, B919, B922, B923, B928, B931;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      878: goto B878;
      884: goto B884;
      890: goto B890;
      895: goto B895;
      896: goto B896;
      901: goto B901;
      908: goto B908;
      911: goto B911;
      913: goto B913;
      914: goto B914;
      919: goto B919;
      922: goto B922;
      923: goto B923;
      928: goto B928;
      931: goto B931;
    else D.Trap('invalid continuation') end;
  B878:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(896); goto B896 end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(896); goto B896 end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(112) + (v1));
    D.ResultWord(v2);
    PC := 895;
    D.Enter(3,D.Frame^);
    Exit;
  B895:
    D.ReturnFrame();
    Exit;
  B896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(914); goto B914 end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(914); goto B914 end else begin D.Step(908); goto B908 end;
  B908:
    D.ResultWord(51);
    PC := 911;
    D.Enter(3,D.Frame^);
    Exit;
  B911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 913;
    D.Enter(2,D.Frame^);
    Exit;
  B913:
    D.ReturnFrame();
    Exit;
  B914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(923); goto B923 end else begin D.Step(919); goto B919 end;
  B919:
    D.ResultWord(127);
    PC := 922;
    D.Enter(3,D.Frame^);
    Exit;
  B922:
    D.ReturnFrame();
    Exit;
  B923:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(931); goto B931 end else begin D.Step(928); goto B928 end;
  B928:
    D.ResultWord(112);
    PC := 931;
    D.Enter(3,D.Frame^);
    Exit;
  B931:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B932, B938, B944, B949, B950, B955, B962, B965, B967, B968, B973, B976, B979, B984, B987, B988, B991, B993, B995, B998;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      932: goto B932;
      938: goto B938;
      944: goto B944;
      949: goto B949;
      950: goto B950;
      955: goto B955;
      962: goto B962;
      965: goto B965;
      967: goto B967;
      968: goto B968;
      973: goto B973;
      976: goto B976;
      979: goto B979;
      984: goto B984;
      987: goto B987;
      988: goto B988;
      991: goto B991;
      993: goto B993;
      995: goto B995;
      998: goto B998;
    else D.Trap('invalid continuation') end;
  B932:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 2);
    if v3=0 then begin D.Step(950); goto B950 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(950); goto B950 end else begin D.Step(944); goto B944 end;
  B944:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(64) + (v1));
    D.ResultWord(v2);
    PC := 949;
    D.Enter(3,D.Frame^);
    Exit;
  B949:
    D.ReturnFrame();
    Exit;
  B950:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(968); goto B968 end else begin D.Step(962); goto B962 end;
  B962:
    D.ResultWord(33);
    PC := 965;
    D.Enter(3,D.Frame^);
    Exit;
  B965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 967;
    D.Enter(2,D.Frame^);
    Exit;
  B967:
    D.ReturnFrame();
    Exit;
  B968:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(988); goto B988 end else begin D.Step(973); goto B973 end;
  B973:
    D.ResultWord(21);
    PC := 976;
    D.Enter(3,D.Frame^);
    Exit;
  B976:
    D.ResultWord(255);
    PC := 979;
    D.Enter(2,D.Frame^);
    Exit;
  B979:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (255));
    D.ResultWord(v2);
    PC := 984;
    D.Enter(5,D.Frame^);
    Exit;
  B984:
    D.ResultWord(96);
    PC := 987;
    D.Enter(3,D.Frame^);
    Exit;
  B987:
    D.ReturnFrame();
    Exit;
  B988:
    D.ResultWord(21);
    PC := 991;
    D.Enter(3,D.Frame^);
    Exit;
  B991:
    D.ResultWord(0);
    PC := 993;
    D.Enter(2,D.Frame^);
    Exit;
  B993:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 995;
    D.Enter(5,D.Frame^);
    Exit;
  B995:
    D.ResultWord(96);
    PC := 998;
    D.Enter(3,D.Frame^);
    Exit;
  B998:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B999, B1008, B1015, B1020, B1027, B1030, B1032, B1034, B1035, B1040, B1043, B1046, B1048;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      999: goto B999;
      1008: goto B1008;
      1015: goto B1015;
      1020: goto B1020;
      1027: goto B1027;
      1030: goto B1030;
      1032: goto B1032;
      1034: goto B1034;
      1035: goto B1035;
      1040: goto B1040;
      1043: goto B1043;
      1046: goto B1046;
      1048: goto B1048;
    else D.Trap('invalid continuation') end;
  B999:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1008); goto B1008 end;
  B1008:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1015); goto B1015 end;
  B1015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1027); goto B1027 end;
  B1027:
    D.ResultWord(50);
    PC := 1030;
    D.Enter(3,D.Frame^);
    Exit;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1032;
    D.Enter(2,D.Frame^);
    Exit;
  B1032:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1034;
    D.Enter(2,D.Frame^);
    Exit;
  B1034:
    D.ReturnFrame();
    Exit;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1040;
    D.Enter(15,D.Frame^);
    Exit;
  B1040:
    D.ResultWord(96);
    PC := 1043;
    D.Enter(3,D.Frame^);
    Exit;
  B1043:
    D.ResultWord(240);
    PC := 1046;
    D.Enter(3,D.Frame^);
    Exit;
  B1046:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1048;
    D.Enter(12,D.Frame^);
    Exit;
  B1048:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1049, B1058, B1065, B1070, B1075, B1077, B1082, B1085, B1087;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1049: goto B1049;
      1058: goto B1058;
      1065: goto B1065;
      1070: goto B1070;
      1075: goto B1075;
      1077: goto B1077;
      1082: goto B1082;
      1085: goto B1085;
      1087: goto B1087;
    else D.Trap('invalid continuation') end;
  B1049:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 < 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1075); goto B1075 end end else begin D.Step(1058); goto B1058 end;
  B1058:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 >= 256);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1075); goto B1075 end end else begin D.Step(1065); goto B1065 end;
  B1065:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1075); goto B1075 end end else begin D.Step(1070); goto B1070 end;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 256);
    D.ResultWord(v2);
    begin D.Step(1075); goto B1075 end;
  B1075:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1077); goto B1077 end;
  B1077:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1082;
    D.Enter(15,D.Frame^);
    Exit;
  B1082:
    D.ResultWord(96);
    PC := 1085;
    D.Enter(3,D.Frame^);
    Exit;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1087;
    D.Enter(13,D.Frame^);
    Exit;
  B1087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1088, B1097, B1104, B1109, B1116, B1119, B1121, B1123, B1124, B1126;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1088: goto B1088;
      1097: goto B1097;
      1104: goto B1104;
      1109: goto B1109;
      1116: goto B1116;
      1119: goto B1119;
      1121: goto B1121;
      1123: goto B1123;
      1124: goto B1124;
      1126: goto B1126;
    else D.Trap('invalid continuation') end;
  B1088:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1109); goto B1109 end;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1124); goto B1124 end else begin D.Step(1116); goto B1116 end;
  B1116:
    D.ResultWord(50);
    PC := 1119;
    D.Enter(3,D.Frame^);
    Exit;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1121;
    D.Enter(2,D.Frame^);
    Exit;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1123;
    D.Enter(2,D.Frame^);
    Exit;
  B1123:
    D.ReturnFrame();
    Exit;
  B1124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1126;
    D.Enter(14,D.Frame^);
    Exit;
  B1126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1127, B1133, B1139, B1144, B1145, B1150, B1157, B1160, B1162, B1163, B1171, B1176, B1179, B1184, B1185, B1190, B1193, B1196, B1201, B1204, B1205, B1208, B1210, B1212, B1215;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1127: goto B1127;
      1133: goto B1133;
      1139: goto B1139;
      1144: goto B1144;
      1145: goto B1145;
      1150: goto B1150;
      1157: goto B1157;
      1160: goto B1160;
      1162: goto B1162;
      1163: goto B1163;
      1171: goto B1171;
      1176: goto B1176;
      1179: goto B1179;
      1184: goto B1184;
      1185: goto B1185;
      1190: goto B1190;
      1193: goto B1193;
      1196: goto B1196;
      1201: goto B1201;
      1204: goto B1204;
      1205: goto B1205;
      1208: goto B1208;
      1210: goto B1210;
      1212: goto B1212;
      1215: goto B1215;
    else D.Trap('invalid continuation') end;
  B1127:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 4);
    if v3=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1133); goto B1133 end;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(1145); goto B1145 end else begin D.Step(1139); goto B1139 end;
  B1139:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(32) + (v1));
    D.ResultWord(v2);
    PC := 1144;
    D.Enter(3,D.Frame^);
    Exit;
  B1144:
    D.ReturnFrame();
    Exit;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1150); goto B1150 end;
  B1150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1163); goto B1163 end else begin D.Step(1157); goto B1157 end;
  B1157:
    D.ResultWord(32);
    PC := 1160;
    D.Enter(3,D.Frame^);
    Exit;
  B1160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1162;
    D.Enter(2,D.Frame^);
    Exit;
  B1162:
    D.ReturnFrame();
    Exit;
  B1163:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(256);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1185); goto B1185 end else begin D.Step(1176); goto B1176 end;
  B1176:
    D.ResultWord(242);
    PC := 1179;
    D.Enter(3,D.Frame^);
    Exit;
  B1179:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1184;
    D.Enter(2,D.Frame^);
    Exit;
  B1184:
    D.ReturnFrame();
    Exit;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1205); goto B1205 end else begin D.Step(1190); goto B1190 end;
  B1190:
    D.ResultWord(20);
    PC := 1193;
    D.Enter(3,D.Frame^);
    Exit;
  B1193:
    D.ResultWord(255);
    PC := 1196;
    D.Enter(2,D.Frame^);
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (255));
    D.ResultWord(v2);
    PC := 1201;
    D.Enter(5,D.Frame^);
    Exit;
  B1201:
    D.ResultWord(96);
    PC := 1204;
    D.Enter(3,D.Frame^);
    Exit;
  B1204:
    D.ReturnFrame();
    Exit;
  B1205:
    D.ResultWord(20);
    PC := 1208;
    D.Enter(3,D.Frame^);
    Exit;
  B1208:
    D.ResultWord(0);
    PC := 1210;
    D.Enter(2,D.Frame^);
    Exit;
  B1210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1212;
    D.Enter(5,D.Frame^);
    Exit;
  B1212:
    D.ResultWord(96);
    PC := 1215;
    D.Enter(3,D.Frame^);
    Exit;
  B1215:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1216, B1222, B1228, B1233, B1234, B1239, B1246, B1249, B1251, B1252, B1257, B1261, B1264, B1267, B1268, B1273, B1276, B1279, B1282;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1216: goto B1216;
      1222: goto B1222;
      1228: goto B1228;
      1233: goto B1233;
      1234: goto B1234;
      1239: goto B1239;
      1246: goto B1246;
      1249: goto B1249;
      1251: goto B1251;
      1252: goto B1252;
      1257: goto B1257;
      1261: goto B1261;
      1264: goto B1264;
      1267: goto B1267;
      1268: goto B1268;
      1273: goto B1273;
      1276: goto B1276;
      1279: goto B1279;
      1282: goto B1282;
    else D.Trap('invalid continuation') end;
  B1216:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1234); goto B1234 end else begin D.Step(1222); goto B1222 end;
  B1222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 16);
    if v2=0 then begin D.Step(1234); goto B1234 end else begin D.Step(1228); goto B1228 end;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(96) + (v1));
    D.ResultWord(v2);
    PC := 1233;
    D.Enter(3,D.Frame^);
    Exit;
  B1233:
    D.ReturnFrame();
    Exit;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1252); goto B1252 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1252); goto B1252 end else begin D.Step(1246); goto B1246 end;
  B1246:
    D.ResultWord(35);
    PC := 1249;
    D.Enter(3,D.Frame^);
    Exit;
  B1249:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1251;
    D.Enter(2,D.Frame^);
    Exit;
  B1251:
    D.ReturnFrame();
    Exit;
  B1252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1268); goto B1268 end else begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (15));
    D.ResultWord(v2);
    PC := 1261;
    D.Enter(4,D.Frame^);
    Exit;
  B1261:
    D.ResultWord(136);
    PC := 1264;
    D.Enter(3,D.Frame^);
    Exit;
  B1264:
    D.ResultWord(111);
    PC := 1267;
    D.Enter(3,D.Frame^);
    Exit;
  B1267:
    D.ReturnFrame();
    Exit;
  B1268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1282); goto B1282 end else begin D.Step(1273); goto B1273 end;
  B1273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1276;
    D.Enter(4,D.Frame^);
    Exit;
  B1276:
    D.ResultWord(137);
    PC := 1279;
    D.Enter(3,D.Frame^);
    Exit;
  B1279:
    D.ResultWord(112);
    PC := 1282;
    D.Enter(3,D.Frame^);
    Exit;
  B1282:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1283, B1292, B1299, B1304, B1311, B1314, B1316, B1318, B1319, B1324, B1327, B1330;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1283: goto B1283;
      1292: goto B1292;
      1299: goto B1299;
      1304: goto B1304;
      1311: goto B1311;
      1314: goto B1314;
      1316: goto B1316;
      1318: goto B1318;
      1319: goto B1319;
      1324: goto B1324;
      1327: goto B1327;
      1330: goto B1330;
    else D.Trap('invalid continuation') end;
  B1283:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1292); goto B1292 end;
  B1292:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1299); goto B1299 end;
  B1299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1304); goto B1304 end;
  B1304:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1319); goto B1319 end else begin D.Step(1311); goto B1311 end;
  B1311:
    D.ResultWord(34);
    PC := 1314;
    D.Enter(3,D.Frame^);
    Exit;
  B1314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1316;
    D.Enter(2,D.Frame^);
    Exit;
  B1316:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1318;
    D.Enter(2,D.Frame^);
    Exit;
  B1318:
    D.ReturnFrame();
    Exit;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1324;
    D.Enter(15,D.Frame^);
    Exit;
  B1324:
    D.ResultWord(96);
    PC := 1327;
    D.Enter(3,D.Frame^);
    Exit;
  B1327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1330;
    D.Enter(20,D.Frame^);
    Exit;
  B1330:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1331, B1337, B1344, B1347, B1349, B1350, B1355, B1358, B1361, B1366, B1369, B1370, B1373, B1375, B1378, B1381;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1331: goto B1331;
      1337: goto B1337;
      1344: goto B1344;
      1347: goto B1347;
      1349: goto B1349;
      1350: goto B1350;
      1355: goto B1355;
      1358: goto B1358;
      1361: goto B1361;
      1366: goto B1366;
      1369: goto B1369;
      1370: goto B1370;
      1373: goto B1373;
      1375: goto B1375;
      1378: goto B1378;
      1381: goto B1381;
    else D.Trap('invalid continuation') end;
  B1331:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1337); goto B1337 end;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1350); goto B1350 end else begin D.Step(1344); goto B1344 end;
  B1344:
    D.ResultWord(21);
    PC := 1347;
    D.Enter(3,D.Frame^);
    Exit;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1349;
    D.Enter(2,D.Frame^);
    Exit;
  B1349:
    D.ReturnFrame();
    Exit;
  B1350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1355); goto B1355 end;
  B1355:
    D.ResultWord(21);
    PC := 1358;
    D.Enter(3,D.Frame^);
    Exit;
  B1358:
    D.ResultWord(255);
    PC := 1361;
    D.Enter(2,D.Frame^);
    Exit;
  B1361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (255));
    D.ResultWord(v2);
    PC := 1366;
    D.Enter(4,D.Frame^);
    Exit;
  B1366:
    D.ResultWord(136);
    PC := 1369;
    D.Enter(3,D.Frame^);
    Exit;
  B1369:
    D.ReturnFrame();
    Exit;
  B1370:
    D.ResultWord(21);
    PC := 1373;
    D.Enter(3,D.Frame^);
    Exit;
  B1373:
    D.ResultWord(0);
    PC := 1375;
    D.Enter(2,D.Frame^);
    Exit;
  B1375:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1378;
    D.Enter(4,D.Frame^);
    Exit;
  B1378:
    D.ResultWord(137);
    PC := 1381;
    D.Enter(3,D.Frame^);
    Exit;
  B1381:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1382, B1388, B1395, B1398, B1400, B1401, B1409, B1414, B1417, B1422, B1423, B1428, B1431, B1434, B1439, B1442, B1443, B1446, B1448, B1451, B1454;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1382: goto B1382;
      1388: goto B1388;
      1395: goto B1395;
      1398: goto B1398;
      1400: goto B1400;
      1401: goto B1401;
      1409: goto B1409;
      1414: goto B1414;
      1417: goto B1417;
      1422: goto B1422;
      1423: goto B1423;
      1428: goto B1428;
      1431: goto B1431;
      1434: goto B1434;
      1439: goto B1439;
      1442: goto B1442;
      1443: goto B1443;
      1446: goto B1446;
      1448: goto B1448;
      1451: goto B1451;
      1454: goto B1454;
    else D.Trap('invalid continuation') end;
  B1382:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1401); goto B1401 end else begin D.Step(1395); goto B1395 end;
  B1395:
    D.ResultWord(20);
    PC := 1398;
    D.Enter(3,D.Frame^);
    Exit;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1400;
    D.Enter(2,D.Frame^);
    Exit;
  B1400:
    D.ReturnFrame();
    Exit;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(256);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1409); goto B1409 end;
  B1409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1414); goto B1414 end;
  B1414:
    D.ResultWord(241);
    PC := 1417;
    D.Enter(3,D.Frame^);
    Exit;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1422;
    D.Enter(2,D.Frame^);
    Exit;
  B1422:
    D.ReturnFrame();
    Exit;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1443); goto B1443 end else begin D.Step(1428); goto B1428 end;
  B1428:
    D.ResultWord(20);
    PC := 1431;
    D.Enter(3,D.Frame^);
    Exit;
  B1431:
    D.ResultWord(255);
    PC := 1434;
    D.Enter(2,D.Frame^);
    Exit;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (255));
    D.ResultWord(v2);
    PC := 1439;
    D.Enter(4,D.Frame^);
    Exit;
  B1439:
    D.ResultWord(136);
    PC := 1442;
    D.Enter(3,D.Frame^);
    Exit;
  B1442:
    D.ReturnFrame();
    Exit;
  B1443:
    D.ResultWord(20);
    PC := 1446;
    D.Enter(3,D.Frame^);
    Exit;
  B1446:
    D.ResultWord(0);
    PC := 1448;
    D.Enter(2,D.Frame^);
    Exit;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1451;
    D.Enter(4,D.Frame^);
    Exit;
  B1451:
    D.ResultWord(137);
    PC := 1454;
    D.Enter(3,D.Frame^);
    Exit;
  B1454:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1455, B1464, B1471, B1476, B1483, B1486, B1488, B1490, B1491, B1496, B1499, B1501;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1455: goto B1455;
      1464: goto B1464;
      1471: goto B1471;
      1476: goto B1476;
      1483: goto B1483;
      1486: goto B1486;
      1488: goto B1488;
      1490: goto B1490;
      1491: goto B1491;
      1496: goto B1496;
      1499: goto B1499;
      1501: goto B1501;
    else D.Trap('invalid continuation') end;
  B1455:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1464); goto B1464 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1476); goto B1476 end;
  B1476:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1491); goto B1491 end else begin D.Step(1483); goto B1483 end;
  B1483:
    D.ResultWord(23);
    PC := 1486;
    D.Enter(3,D.Frame^);
    Exit;
  B1486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1488;
    D.Enter(2,D.Frame^);
    Exit;
  B1488:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1490;
    D.Enter(2,D.Frame^);
    Exit;
  B1490:
    D.ReturnFrame();
    Exit;
  B1491:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1496;
    D.Enter(15,D.Frame^);
    Exit;
  B1496:
    D.ResultWord(96);
    PC := 1499;
    D.Enter(3,D.Frame^);
    Exit;
  B1499:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1501;
    D.Enter(5,D.Frame^);
    Exit;
  B1501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1502, B1510, B1513, B1517, B1520, B1521, B1526, B1529, B1530, B1537, B1540, B1542, B1543, B1546, B1549, B1564, B1567, B1576;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1502: goto B1502;
      1510: goto B1510;
      1513: goto B1513;
      1517: goto B1517;
      1520: goto B1520;
      1521: goto B1521;
      1526: goto B1526;
      1529: goto B1529;
      1530: goto B1530;
      1537: goto B1537;
      1540: goto B1540;
      1542: goto B1542;
      1543: goto B1543;
      1546: goto B1546;
      1549: goto B1549;
      1564: goto B1564;
      1567: goto B1567;
      1576: goto B1576;
    else D.Trap('invalid continuation') end;
  B1502:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1513); goto B1513 end else begin D.Step(1510); goto B1510 end;
  B1510:
    D.Trap('TRAP 72');
    Exit;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1521); goto B1521 end else begin D.Step(1517); goto B1517 end;
  B1517:
    D.ResultWord(0);
    PC := 1520;
    D.Enter(23,D.Frame^);
    Exit;
  B1520:
    D.ReturnFrame();
    Exit;
  B1521:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1530); goto B1530 end else begin D.Step(1526); goto B1526 end;
  B1526:
    D.ResultWord(197);
    PC := 1529;
    D.Enter(3,D.Frame^);
    Exit;
  B1529:
    D.ReturnFrame();
    Exit;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1543); goto B1543 end else begin D.Step(1537); goto B1537 end;
  B1537:
    D.ResultWord(196);
    PC := 1540;
    D.Enter(3,D.Frame^);
    Exit;
  B1540:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1542;
    D.Enter(2,D.Frame^);
    Exit;
  B1542:
    D.ReturnFrame();
    Exit;
  B1543:
    D.ResultWord(196);
    PC := 1546;
    D.Enter(3,D.Frame^);
    Exit;
  B1546:
    D.ResultWord(255);
    PC := 1549;
    D.Enter(2,D.Frame^);
    Exit;
  B1549:
    D.Words[D.Check(D.Frame^+5)] := 256;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 256);
    if v3=0 then begin D.Step(1576); goto B1576 end else begin D.Step(1564); goto B1564 end;
  B1564:
    D.ResultWord(96);
    PC := 1567;
    D.Enter(3,D.Frame^);
    Exit;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1564); goto B1564 end else begin D.Step(1576); goto B1576 end;
  B1576:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1577, B1582, B1583, B1588, B1595, B1598, B1600, B1601, B1604, B1607;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1577: goto B1577;
      1582: goto B1582;
      1583: goto B1583;
      1588: goto B1588;
      1595: goto B1595;
      1598: goto B1598;
      1600: goto B1600;
      1601: goto B1601;
      1604: goto B1604;
      1607: goto B1607;
    else D.Trap('invalid continuation') end;
  B1577:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1583); goto B1583 end else begin D.Step(1582); goto B1582 end;
  B1582:
    D.ReturnFrame();
    Exit;
  B1583:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1588); goto B1588 end;
  B1588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 256);
    if v2=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1595); goto B1595 end;
  B1595:
    D.ResultWord(201);
    PC := 1598;
    D.Enter(3,D.Frame^);
    Exit;
  B1598:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1600;
    D.Enter(2,D.Frame^);
    Exit;
  B1600:
    D.ReturnFrame();
    Exit;
  B1601:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1604;
    D.Enter(4,D.Frame^);
    Exit;
  B1604:
    D.ResultWord(176);
    PC := 1607;
    D.Enter(3,D.Frame^);
    Exit;
  B1607:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B1608, B1614, B1621, B1624, B1626, B1630, B1631, B1636, B1638, B1640, B1641, B1644, B1647, B1650, B1656;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1608: goto B1608;
      1614: goto B1614;
      1621: goto B1621;
      1624: goto B1624;
      1626: goto B1626;
      1630: goto B1630;
      1631: goto B1631;
      1636: goto B1636;
      1638: goto B1638;
      1640: goto B1640;
      1641: goto B1641;
      1644: goto B1644;
      1647: goto B1647;
      1650: goto B1650;
      1656: goto B1656;
    else D.Trap('invalid continuation') end;
  B1608:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1631); goto B1631 end else begin D.Step(1614); goto B1614 end;
  B1614:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 65535);
    if v2=0 then begin D.Step(1631); goto B1631 end else begin D.Step(1621); goto B1621 end;
  B1621:
    D.ResultWord(194);
    PC := 1624;
    D.Enter(3,D.Frame^);
    Exit;
  B1624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1626;
    D.Enter(2,D.Frame^);
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 1630;
    D.Enter(2,D.Frame^);
    Exit;
  B1630:
    D.ReturnFrame();
    Exit;
  B1631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1641); goto B1641 end else begin D.Step(1636); goto B1636 end;
  B1636:
    D.ResultWord(1);
    PC := 1638;
    D.Enter(15,D.Frame^);
    Exit;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1640;
    D.Enter(5,D.Frame^);
    Exit;
  B1640:
    D.ReturnFrame();
    Exit;
  B1641:
    D.ResultWord(194);
    PC := 1644;
    D.Enter(3,D.Frame^);
    Exit;
  B1644:
    D.ResultWord(255);
    PC := 1647;
    D.Enter(2,D.Frame^);
    Exit;
  B1647:
    D.ResultWord(255);
    PC := 1650;
    D.Enter(2,D.Frame^);
    Exit;
  B1650:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (65535));
    D.ResultWord(v2);
    PC := 1656;
    D.Enter(5,D.Frame^);
    Exit;
  B1656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B1657, B1667, B1671, B1674, B1677, B1684, B1687, B1694, B1701, B1708, B1709, B1716, B1722, B1727, B1728, B1734, B1739, B1744, B1751, B1754, B1755, B1760, B1765, B1767, B1770, B1771, B1778, B1785, B1788, B1790, B1793, B1800, B1801, B1805, B1812, B1818, B1822, B1823, B1829, B1834, B1839, B1846, B1849, B1850, B1855, B1860, B1862, B1865, B1866, B1873, B1879, B1885, B1886, B1892, B1897, B1903, B1910, B1913, B1914, B1920, B1925, B1927, B1930, B1931, B1935, B1937, B1939, B1943, B1950, B1951, B1955, B1957, B1959, B1963, B1970, B1971, B1978, B1984, B1988, B1991, B1992, B1995, B2001, B2006, B2010, B2013, B2014, B2016, B2018, B2021, B2022, B2028, B2033, B2037, B2040, B2041;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1657: goto B1657;
      1667: goto B1667;
      1671: goto B1671;
      1674: goto B1674;
      1677: goto B1677;
      1684: goto B1684;
      1687: goto B1687;
      1694: goto B1694;
      1701: goto B1701;
      1708: goto B1708;
      1709: goto B1709;
      1716: goto B1716;
      1722: goto B1722;
      1727: goto B1727;
      1728: goto B1728;
      1734: goto B1734;
      1739: goto B1739;
      1744: goto B1744;
      1751: goto B1751;
      1754: goto B1754;
      1755: goto B1755;
      1760: goto B1760;
      1765: goto B1765;
      1767: goto B1767;
      1770: goto B1770;
      1771: goto B1771;
      1778: goto B1778;
      1785: goto B1785;
      1788: goto B1788;
      1790: goto B1790;
      1793: goto B1793;
      1800: goto B1800;
      1801: goto B1801;
      1805: goto B1805;
      1812: goto B1812;
      1818: goto B1818;
      1822: goto B1822;
      1823: goto B1823;
      1829: goto B1829;
      1834: goto B1834;
      1839: goto B1839;
      1846: goto B1846;
      1849: goto B1849;
      1850: goto B1850;
      1855: goto B1855;
      1860: goto B1860;
      1862: goto B1862;
      1865: goto B1865;
      1866: goto B1866;
      1873: goto B1873;
      1879: goto B1879;
      1885: goto B1885;
      1886: goto B1886;
      1892: goto B1892;
      1897: goto B1897;
      1903: goto B1903;
      1910: goto B1910;
      1913: goto B1913;
      1914: goto B1914;
      1920: goto B1920;
      1925: goto B1925;
      1927: goto B1927;
      1930: goto B1930;
      1931: goto B1931;
      1935: goto B1935;
      1937: goto B1937;
      1939: goto B1939;
      1943: goto B1943;
      1950: goto B1950;
      1951: goto B1951;
      1955: goto B1955;
      1957: goto B1957;
      1959: goto B1959;
      1963: goto B1963;
      1970: goto B1970;
      1971: goto B1971;
      1978: goto B1978;
      1984: goto B1984;
      1988: goto B1988;
      1991: goto B1991;
      1992: goto B1992;
      1995: goto B1995;
      2001: goto B2001;
      2006: goto B2006;
      2010: goto B2010;
      2013: goto B2013;
      2014: goto B2014;
      2016: goto B2016;
      2018: goto B2018;
      2021: goto B2021;
      2022: goto B2022;
      2028: goto B2028;
      2033: goto B2033;
      2037: goto B2037;
      2040: goto B2040;
      2041: goto B2041;
    else D.Trap('invalid continuation') end;
  B1657:
    D.SaveValues();
    v1 := D.Pool()+259;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1671); goto B1671 end end else begin D.Step(1667); goto B1667 end;
  B1667:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 32);
    D.ResultWord(v2);
    begin D.Step(1671); goto B1671 end;
  B1671:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1677); goto B1677 end else begin D.Step(1674); goto B1674 end;
  B1674:
    D.Trap('TRAP 72');
    Exit;
  B1677:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((v1>=0) and (v1<=11));
    D.ResultWord(v1);
    if v2=0 then begin PC := 2159; Exit end else begin D.Step(1684); goto B1684 end;
  B1684:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1687:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(6),7);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1709); goto B1709 end else begin D.Step(1694); goto B1694 end;
  B1694:
    v1 := D.ExternalWord(D.Target(6),7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 1701;
    D.Enter(25,D.Frame^);
    Exit;
  B1701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1708;
    D.Enter(30,D.Frame^);
    Exit;
  B1708:
    D.ReturnFrame();
    Exit;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1716); goto B1716 end;
  B1716:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1728); goto B1728 end else begin D.Step(1722); goto B1722 end;
  B1722:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 1727;
    D.Enter(19,D.Frame^);
    Exit;
  B1727:
    D.ReturnFrame();
    Exit;
  B1728:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1755); goto B1755 end else begin D.Step(1734); goto B1734 end;
  B1734:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(1755); goto B1755 end else begin D.Step(1739); goto B1739 end;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 1744;
    D.Enter(23,D.Frame^);
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 1751;
    D.Enter(4,D.Frame^);
    Exit;
  B1751:
    D.ResultWord(64);
    PC := 1754;
    D.Enter(3,D.Frame^);
    Exit;
  B1754:
    D.ReturnFrame();
    Exit;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 1760;
    D.Enter(23,D.Frame^);
    Exit;
  B1760:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    D.ResultWord(v2);
    PC := 1765;
    D.Enter(4,D.Frame^);
    Exit;
  B1765:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1767;
    D.Enter(4,D.Frame^);
    Exit;
  B1767:
    D.ResultWord(236);
    PC := 1770;
    D.Enter(3,D.Frame^);
    Exit;
  B1770:
    D.ReturnFrame();
    Exit;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(6),7);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1790); goto B1790 end else begin D.Step(1778); goto B1778 end;
  B1778:
    v1 := D.ExternalWord(D.Target(6),7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 1785;
    D.Enter(25,D.Frame^);
    Exit;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1788;
    D.Enter(20,D.Frame^);
    Exit;
  B1788:
    begin D.Step(1793); goto B1793 end;
  B1790:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1793;
    D.Enter(19,D.Frame^);
    Exit;
  B1793:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1800;
    D.Enter(30,D.Frame^);
    Exit;
  B1800:
    D.ReturnFrame();
    Exit;
  B1801:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1866); goto B1866 end else begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1823); goto B1823 end else begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1823); goto B1823 end else begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 1822;
    D.Enter(15,D.Frame^);
    Exit;
  B1822:
    D.ReturnFrame();
    Exit;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(1850); goto B1850 end else begin D.Step(1834); goto B1834 end;
  B1834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 1839;
    D.Enter(22,D.Frame^);
    Exit;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 1846;
    D.Enter(4,D.Frame^);
    Exit;
  B1846:
    D.ResultWord(64);
    PC := 1849;
    D.Enter(3,D.Frame^);
    Exit;
  B1849:
    D.ReturnFrame();
    Exit;
  B1850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 1855;
    D.Enter(22,D.Frame^);
    Exit;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    D.ResultWord(v2);
    PC := 1860;
    D.Enter(4,D.Frame^);
    Exit;
  B1860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1862;
    D.Enter(4,D.Frame^);
    Exit;
  B1862:
    D.ResultWord(236);
    PC := 1865;
    D.Enter(3,D.Frame^);
    Exit;
  B1865:
    D.ReturnFrame();
    Exit;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1886); goto B1886 end else begin D.Step(1873); goto B1873 end;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1886); goto B1886 end else begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1885;
    D.Enter(21,D.Frame^);
    Exit;
  B1885:
    D.ReturnFrame();
    Exit;
  B1886:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1914); goto B1914 end else begin D.Step(1892); goto B1892 end;
  B1892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(1914); goto B1914 end else begin D.Step(1897); goto B1897 end;
  B1897:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1903;
    D.Enter(24,D.Frame^);
    Exit;
  B1903:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 1910;
    D.Enter(4,D.Frame^);
    Exit;
  B1910:
    D.ResultWord(64);
    PC := 1913;
    D.Enter(3,D.Frame^);
    Exit;
  B1913:
    D.ReturnFrame();
    Exit;
  B1914:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 1920;
    D.Enter(24,D.Frame^);
    Exit;
  B1920:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    D.ResultWord(v2);
    PC := 1925;
    D.Enter(4,D.Frame^);
    Exit;
  B1925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1927;
    D.Enter(4,D.Frame^);
    Exit;
  B1927:
    D.ResultWord(236);
    PC := 1930;
    D.Enter(3,D.Frame^);
    Exit;
  B1930:
    D.ReturnFrame();
    Exit;
  B1931:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1935); goto B1935 end;
  B1935:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1937;
    D.Enter(15,D.Frame^);
    Exit;
  B1937:
    begin D.Step(1943); goto B1943 end;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1943;
    D.Enter(21,D.Frame^);
    Exit;
  B1943:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1950;
    D.Enter(30,D.Frame^);
    Exit;
  B1950:
    D.ReturnFrame();
    Exit;
  B1951:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1959); goto B1959 end else begin D.Step(1955); goto B1955 end;
  B1955:
    D.ResultWord(1);
    PC := 1957;
    D.Enter(15,D.Frame^);
    Exit;
  B1957:
    begin D.Step(1963); goto B1963 end;
  B1959:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1963;
    D.Enter(21,D.Frame^);
    Exit;
  B1963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1970;
    D.Enter(30,D.Frame^);
    Exit;
  B1970:
    D.ReturnFrame();
    Exit;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1992); goto B1992 end else begin D.Step(1978); goto B1978 end;
  B1978:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(1992); goto B1992 end else begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 1988;
    D.Enter(5,D.Frame^);
    Exit;
  B1988:
    D.ResultWord(65);
    PC := 1991;
    D.Enter(3,D.Frame^);
    Exit;
  B1991:
    D.ReturnFrame();
    Exit;
  B1992:
    D.ResultWord(136);
    PC := 1995;
    D.Enter(3,D.Frame^);
    Exit;
  B1995:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2001); goto B2001 end;
  B2001:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2014); goto B2014 end else begin D.Step(2006); goto B2006 end;
  B2006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 2010;
    D.Enter(4,D.Frame^);
    Exit;
  B2010:
    D.ResultWord(64);
    PC := 2013;
    D.Enter(3,D.Frame^);
    Exit;
  B2013:
    D.ReturnFrame();
    Exit;
  B2014:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2016;
    D.Enter(4,D.Frame^);
    Exit;
  B2016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2018;
    D.Enter(4,D.Frame^);
    Exit;
  B2018:
    D.ResultWord(236);
    PC := 2021;
    D.Enter(3,D.Frame^);
    Exit;
  B2021:
    D.ReturnFrame();
    Exit;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2041); goto B2041 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2041); goto B2041 end else begin D.Step(2033); goto B2033 end;
  B2033:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 2037;
    D.Enter(5,D.Frame^);
    Exit;
  B2037:
    D.ResultWord(64);
    PC := 2040;
    D.Enter(3,D.Frame^);
    Exit;
  B2040:
    D.ReturnFrame();
    Exit;
  B2041:
    D.ResultWord(3);
    PC := 2043;
    D.Enter(3,D.Frame^);
    Exit;
  end;
  procedure Routine30_1;
  label B2043, B2046, B2048, B2050, B2053, B2054, B2056, B2058, B2061, B2062, B2069, B2075, B2080, B2081, B2087, B2092, B2096, B2099, B2100, B2102, B2104, B2107, B2108, B2110, B2117, B2123, B2128, B2129, B2135, B2140, B2144, B2147, B2148, B2150, B2152, B2155, B2156, B2158, B2159, B2163;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2043: goto B2043;
      2046: goto B2046;
      2048: goto B2048;
      2050: goto B2050;
      2053: goto B2053;
      2054: goto B2054;
      2056: goto B2056;
      2058: goto B2058;
      2061: goto B2061;
      2062: goto B2062;
      2069: goto B2069;
      2075: goto B2075;
      2080: goto B2080;
      2081: goto B2081;
      2087: goto B2087;
      2092: goto B2092;
      2096: goto B2096;
      2099: goto B2099;
      2100: goto B2100;
      2102: goto B2102;
      2104: goto B2104;
      2107: goto B2107;
      2108: goto B2108;
      2110: goto B2110;
      2117: goto B2117;
      2123: goto B2123;
      2128: goto B2128;
      2129: goto B2129;
      2135: goto B2135;
      2140: goto B2140;
      2144: goto B2144;
      2147: goto B2147;
      2148: goto B2148;
      2150: goto B2150;
      2152: goto B2152;
      2155: goto B2155;
      2156: goto B2156;
      2158: goto B2158;
      2159: goto B2159;
      2163: goto B2163;
    else D.Trap('invalid continuation') end;
  B2043:
    D.ResultWord(140);
    PC := 2046;
    D.Enter(3,D.Frame^);
    Exit;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2048;
    D.Enter(5,D.Frame^);
    Exit;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2050;
    D.Enter(4,D.Frame^);
    Exit;
  B2050:
    D.ResultWord(236);
    PC := 2053;
    D.Enter(3,D.Frame^);
    Exit;
  B2053:
    D.ReturnFrame();
    Exit;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2056;
    D.Enter(5,D.Frame^);
    Exit;
  B2056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2058;
    D.Enter(4,D.Frame^);
    Exit;
  B2058:
    D.ResultWord(236);
    PC := 2061;
    D.Enter(3,D.Frame^);
    Exit;
  B2061:
    D.ReturnFrame();
    Exit;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2081); goto B2081 end else begin D.Step(2069); goto B2069 end;
  B2069:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2081); goto B2081 end else begin D.Step(2075); goto B2075 end;
  B2075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2080;
    D.Enter(20,D.Frame^);
    Exit;
  B2080:
    D.ReturnFrame();
    Exit;
  B2081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2100); goto B2100 end else begin D.Step(2092); goto B2092 end;
  B2092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 2096;
    D.Enter(4,D.Frame^);
    Exit;
  B2096:
    D.ResultWord(64);
    PC := 2099;
    D.Enter(3,D.Frame^);
    Exit;
  B2099:
    D.ReturnFrame();
    Exit;
  B2100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2102;
    D.Enter(4,D.Frame^);
    Exit;
  B2102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2104;
    D.Enter(4,D.Frame^);
    Exit;
  B2104:
    D.ResultWord(236);
    PC := 2107;
    D.Enter(3,D.Frame^);
    Exit;
  B2107:
    D.ReturnFrame();
    Exit;
  B2108:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2110;
    D.Enter(4,D.Frame^);
    Exit;
  B2110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2129); goto B2129 end else begin D.Step(2117); goto B2117 end;
  B2117:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2129); goto B2129 end else begin D.Step(2123); goto B2123 end;
  B2123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2128;
    D.Enter(20,D.Frame^);
    Exit;
  B2128:
    D.ReturnFrame();
    Exit;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2135); goto B2135 end;
  B2135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2148); goto B2148 end else begin D.Step(2140); goto B2140 end;
  B2140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 2144;
    D.Enter(4,D.Frame^);
    Exit;
  B2144:
    D.ResultWord(64);
    PC := 2147;
    D.Enter(3,D.Frame^);
    Exit;
  B2147:
    D.ReturnFrame();
    Exit;
  B2148:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2150;
    D.Enter(4,D.Frame^);
    Exit;
  B2150:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2152;
    D.Enter(4,D.Frame^);
    Exit;
  B2152:
    D.ResultWord(236);
    PC := 2155;
    D.Enter(3,D.Frame^);
    Exit;
  B2155:
    D.ReturnFrame();
    Exit;
  B2156:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2158;
    D.Enter(4,D.Frame^);
    Exit;
  B2158:
    D.ReturnFrame();
    Exit;
  B2159:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2163:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B2164, B2174, B2178, B2181, B2184, B2191, B2194, B2201, B2208, B2215, B2216, B2223, B2229, B2233, B2234, B2240, B2245, B2250, B2257, B2258, B2263, B2268, B2270, B2271, B2278, B2285, B2288, B2290, B2293, B2300, B2301, B2305, B2312, B2318, B2322, B2323, B2329, B2334, B2339, B2346, B2347, B2352, B2357, B2359, B2360, B2367, B2373, B2379, B2380, B2386, B2391, B2397, B2404, B2405, B2411, B2416, B2418, B2419, B2423, B2425, B2427, B2431, B2438, B2439, B2446, B2452, B2456, B2457, B2460, B2466, B2471, B2475, B2476, B2478, B2480, B2481, B2487, B2492, B2496, B2497, B2499, B2502, B2504, B2506, B2507, B2509, B2511, B2512, B2519, B2525, B2529, B2530, B2536, B2541, B2545, B2546;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2164: goto B2164;
      2174: goto B2174;
      2178: goto B2178;
      2181: goto B2181;
      2184: goto B2184;
      2191: goto B2191;
      2194: goto B2194;
      2201: goto B2201;
      2208: goto B2208;
      2215: goto B2215;
      2216: goto B2216;
      2223: goto B2223;
      2229: goto B2229;
      2233: goto B2233;
      2234: goto B2234;
      2240: goto B2240;
      2245: goto B2245;
      2250: goto B2250;
      2257: goto B2257;
      2258: goto B2258;
      2263: goto B2263;
      2268: goto B2268;
      2270: goto B2270;
      2271: goto B2271;
      2278: goto B2278;
      2285: goto B2285;
      2288: goto B2288;
      2290: goto B2290;
      2293: goto B2293;
      2300: goto B2300;
      2301: goto B2301;
      2305: goto B2305;
      2312: goto B2312;
      2318: goto B2318;
      2322: goto B2322;
      2323: goto B2323;
      2329: goto B2329;
      2334: goto B2334;
      2339: goto B2339;
      2346: goto B2346;
      2347: goto B2347;
      2352: goto B2352;
      2357: goto B2357;
      2359: goto B2359;
      2360: goto B2360;
      2367: goto B2367;
      2373: goto B2373;
      2379: goto B2379;
      2380: goto B2380;
      2386: goto B2386;
      2391: goto B2391;
      2397: goto B2397;
      2404: goto B2404;
      2405: goto B2405;
      2411: goto B2411;
      2416: goto B2416;
      2418: goto B2418;
      2419: goto B2419;
      2423: goto B2423;
      2425: goto B2425;
      2427: goto B2427;
      2431: goto B2431;
      2438: goto B2438;
      2439: goto B2439;
      2446: goto B2446;
      2452: goto B2452;
      2456: goto B2456;
      2457: goto B2457;
      2460: goto B2460;
      2466: goto B2466;
      2471: goto B2471;
      2475: goto B2475;
      2476: goto B2476;
      2478: goto B2478;
      2480: goto B2480;
      2481: goto B2481;
      2487: goto B2487;
      2492: goto B2492;
      2496: goto B2496;
      2497: goto B2497;
      2499: goto B2499;
      2502: goto B2502;
      2504: goto B2504;
      2506: goto B2506;
      2507: goto B2507;
      2509: goto B2509;
      2511: goto B2511;
      2512: goto B2512;
      2519: goto B2519;
      2525: goto B2525;
      2529: goto B2529;
      2530: goto B2530;
      2536: goto B2536;
      2541: goto B2541;
      2545: goto B2545;
      2546: goto B2546;
    else D.Trap('invalid continuation') end;
  B2164:
    D.SaveValues();
    v1 := D.Pool()+277;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2178); goto B2178 end end else begin D.Step(2174); goto B2174 end;
  B2174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 32);
    D.ResultWord(v2);
    begin D.Step(2178); goto B2178 end;
  B2178:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2184); goto B2184 end else begin D.Step(2181); goto B2181 end;
  B2181:
    D.Trap('TRAP 72');
    Exit;
  B2184:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((v1>=0) and (v1<=10));
    D.ResultWord(v1);
    if v2=0 then begin PC := 2592; Exit end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(6),7);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2216); goto B2216 end else begin D.Step(2201); goto B2201 end;
  B2201:
    v1 := D.ExternalWord(D.Target(6),7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 2208;
    D.Enter(25,D.Frame^);
    Exit;
  B2208:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2215;
    D.Enter(31,D.Frame^);
    Exit;
  B2215:
    D.ReturnFrame();
    Exit;
  B2216:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2234); goto B2234 end else begin D.Step(2223); goto B2223 end;
  B2223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2234); goto B2234 end else begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2233;
    D.Enter(10,D.Frame^);
    Exit;
  B2233:
    D.ReturnFrame();
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2240); goto B2240 end;
  B2240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2245); goto B2245 end;
  B2245:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2250;
    D.Enter(23,D.Frame^);
    Exit;
  B2250:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 2257;
    D.Enter(4,D.Frame^);
    Exit;
  B2257:
    D.ReturnFrame();
    Exit;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2263;
    D.Enter(23,D.Frame^);
    Exit;
  B2263:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    D.ResultWord(v2);
    PC := 2268;
    D.Enter(4,D.Frame^);
    Exit;
  B2268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2270;
    D.Enter(4,D.Frame^);
    Exit;
  B2270:
    D.ReturnFrame();
    Exit;
  B2271:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(6),7);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2290); goto B2290 end else begin D.Step(2278); goto B2278 end;
  B2278:
    v1 := D.ExternalWord(D.Target(6),7);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v3);
    PC := 2285;
    D.Enter(25,D.Frame^);
    Exit;
  B2285:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2288;
    D.Enter(20,D.Frame^);
    Exit;
  B2288:
    begin D.Step(2293); goto B2293 end;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2293;
    D.Enter(19,D.Frame^);
    Exit;
  B2293:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2300;
    D.Enter(31,D.Frame^);
    Exit;
  B2300:
    D.ReturnFrame();
    Exit;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2360); goto B2360 end else begin D.Step(2305); goto B2305 end;
  B2305:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2323); goto B2323 end else begin D.Step(2312); goto B2312 end;
  B2312:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2323); goto B2323 end else begin D.Step(2318); goto B2318 end;
  B2318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2322;
    D.Enter(7,D.Frame^);
    Exit;
  B2322:
    D.ReturnFrame();
    Exit;
  B2323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2347); goto B2347 end else begin D.Step(2329); goto B2329 end;
  B2329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2347); goto B2347 end else begin D.Step(2334); goto B2334 end;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2339;
    D.Enter(22,D.Frame^);
    Exit;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 2346;
    D.Enter(4,D.Frame^);
    Exit;
  B2346:
    D.ReturnFrame();
    Exit;
  B2347:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2352;
    D.Enter(22,D.Frame^);
    Exit;
  B2352:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    D.ResultWord(v2);
    PC := 2357;
    D.Enter(4,D.Frame^);
    Exit;
  B2357:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2359;
    D.Enter(4,D.Frame^);
    Exit;
  B2359:
    D.ReturnFrame();
    Exit;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2380); goto B2380 end else begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2380); goto B2380 end else begin D.Step(2373); goto B2373 end;
  B2373:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2379;
    D.Enter(17,D.Frame^);
    Exit;
  B2379:
    D.ReturnFrame();
    Exit;
  B2380:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2405); goto B2405 end else begin D.Step(2386); goto B2386 end;
  B2386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2405); goto B2405 end else begin D.Step(2391); goto B2391 end;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2397;
    D.Enter(24,D.Frame^);
    Exit;
  B2397:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := SarLongInt(v2,3 and 31);
    D.ResultWord(v3);
    PC := 2404;
    D.Enter(4,D.Frame^);
    Exit;
  B2404:
    D.ReturnFrame();
    Exit;
  B2405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2411;
    D.Enter(24,D.Frame^);
    Exit;
  B2411:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    D.ResultWord(v2);
    PC := 2416;
    D.Enter(4,D.Frame^);
    Exit;
  B2416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2418;
    D.Enter(4,D.Frame^);
    Exit;
  B2418:
    D.ReturnFrame();
    Exit;
  B2419:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2427); goto B2427 end else begin D.Step(2423); goto B2423 end;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2425;
    D.Enter(15,D.Frame^);
    Exit;
  B2425:
    begin D.Step(2431); goto B2431 end;
  B2427:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2431;
    D.Enter(21,D.Frame^);
    Exit;
  B2431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2438;
    D.Enter(31,D.Frame^);
    Exit;
  B2438:
    D.ReturnFrame();
    Exit;
  B2439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2457); goto B2457 end else begin D.Step(2446); goto B2446 end;
  B2446:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2457); goto B2457 end else begin D.Step(2452); goto B2452 end;
  B2452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2456;
    D.Enter(5,D.Frame^);
    Exit;
  B2456:
    D.ReturnFrame();
    Exit;
  B2457:
    D.ResultWord(136);
    PC := 2460;
    D.Enter(3,D.Frame^);
    Exit;
  B2460:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2476); goto B2476 end else begin D.Step(2466); goto B2466 end;
  B2466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2476); goto B2476 end else begin D.Step(2471); goto B2471 end;
  B2471:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 2475;
    D.Enter(4,D.Frame^);
    Exit;
  B2475:
    D.ReturnFrame();
    Exit;
  B2476:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2478;
    D.Enter(4,D.Frame^);
    Exit;
  B2478:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2480;
    D.Enter(4,D.Frame^);
    Exit;
  B2480:
    D.ReturnFrame();
    Exit;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2497); goto B2497 end else begin D.Step(2487); goto B2487 end;
  B2487:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2497); goto B2497 end else begin D.Step(2492); goto B2492 end;
  B2492:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 2496;
    D.Enter(5,D.Frame^);
    Exit;
  B2496:
    D.ReturnFrame();
    Exit;
  B2497:
    D.ResultWord(3);
    PC := 2499;
    D.Enter(3,D.Frame^);
    Exit;
  B2499:
    D.ResultWord(140);
    PC := 2502;
    D.Enter(3,D.Frame^);
    Exit;
  B2502:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2504;
    D.Enter(5,D.Frame^);
    Exit;
  B2504:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2506;
    D.Enter(4,D.Frame^);
    Exit;
  B2506:
    D.ReturnFrame();
    Exit;
  B2507:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2509;
    D.Enter(5,D.Frame^);
    Exit;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2511;
    D.Enter(4,D.Frame^);
    Exit;
  B2511:
    D.ReturnFrame();
    Exit;
  B2512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2519); goto B2519 end;
  B2519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2530); goto B2530 end else begin D.Step(2525); goto B2525 end;
  B2525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2529;
    D.Enter(13,D.Frame^);
    Exit;
  B2529:
    D.ReturnFrame();
    Exit;
  B2530:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2546); goto B2546 end else begin D.Step(2536); goto B2536 end;
  B2536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2546); goto B2546 end else begin D.Step(2541); goto B2541 end;
  B2541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 2545;
    D.Enter(4,D.Frame^);
    Exit;
  B2545:
    D.ReturnFrame();
    Exit;
  B2546:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2548;
    D.Enter(4,D.Frame^);
    Exit;
  end;
  procedure Routine31_1;
  label B2548, B2550, B2551, B2553, B2560, B2566, B2570, B2571, B2577, B2582, B2586, B2587, B2589, B2591, B2592, B2593, B2611;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2548: goto B2548;
      2550: goto B2550;
      2551: goto B2551;
      2553: goto B2553;
      2560: goto B2560;
      2566: goto B2566;
      2570: goto B2570;
      2571: goto B2571;
      2577: goto B2577;
      2582: goto B2582;
      2586: goto B2586;
      2587: goto B2587;
      2589: goto B2589;
      2591: goto B2591;
      2592: goto B2592;
      2593: goto B2593;
      2611: goto B2611;
    else D.Trap('invalid continuation') end;
  B2548:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2550;
    D.Enter(4,D.Frame^);
    Exit;
  B2550:
    D.ReturnFrame();
    Exit;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2553;
    D.Enter(4,D.Frame^);
    Exit;
  B2553:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2571); goto B2571 end else begin D.Step(2560); goto B2560 end;
  B2560:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2571); goto B2571 end else begin D.Step(2566); goto B2566 end;
  B2566:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2570;
    D.Enter(13,D.Frame^);
    Exit;
  B2570:
    D.ReturnFrame();
    Exit;
  B2571:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2587); goto B2587 end else begin D.Step(2577); goto B2577 end;
  B2577:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2587); goto B2587 end else begin D.Step(2582); goto B2582 end;
  B2582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,3 and 31);
    D.ResultWord(v2);
    PC := 2586;
    D.Enter(4,D.Frame^);
    Exit;
  B2586:
    D.ReturnFrame();
    Exit;
  B2587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2589;
    D.Enter(4,D.Frame^);
    Exit;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2591;
    D.Enter(4,D.Frame^);
    Exit;
  B2591:
    D.ReturnFrame();
    Exit;
  B2592:
    v1 := D.Argument();
    begin D.Step(2593); goto B2593 end;
  B2593:
    v1 := D.Pool()+271;
    v2 := D.Reserve(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.SaveValues();
    D.Store(v2);
    v3 := D.Take();
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    D.RestoreValues(v3);
    D.ResultWord(0);
    PC := 2611;
    D.Invoke(D.Target(6),1);
    Exit;
  B2611:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B2614, B2624, B2628, B2631, B2634, B2640, B2643, B2650, B2657, B2658, B2665, B2671, B2675, B2676, B2682, B2687, B2690, B2691, B2694, B2695, B2699, B2706, B2712, B2716, B2717, B2723, B2728, B2731, B2732, B2735, B2736, B2743, B2749, B2755, B2756, B2762, B2767, B2770, B2771, B2774, B2775, B2782, B2788, B2791, B2792, B2798, B2803, B2806, B2807, B2810, B2811, B2817, B2822, B2825, B2826, B2829, B2830, B2833, B2834, B2841, B2847, B2851, B2852, B2858, B2863, B2866, B2867, B2870, B2871, B2872, B2875;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2614: goto B2614;
      2624: goto B2624;
      2628: goto B2628;
      2631: goto B2631;
      2634: goto B2634;
      2640: goto B2640;
      2643: goto B2643;
      2650: goto B2650;
      2657: goto B2657;
      2658: goto B2658;
      2665: goto B2665;
      2671: goto B2671;
      2675: goto B2675;
      2676: goto B2676;
      2682: goto B2682;
      2687: goto B2687;
      2690: goto B2690;
      2691: goto B2691;
      2694: goto B2694;
      2695: goto B2695;
      2699: goto B2699;
      2706: goto B2706;
      2712: goto B2712;
      2716: goto B2716;
      2717: goto B2717;
      2723: goto B2723;
      2728: goto B2728;
      2731: goto B2731;
      2732: goto B2732;
      2735: goto B2735;
      2736: goto B2736;
      2743: goto B2743;
      2749: goto B2749;
      2755: goto B2755;
      2756: goto B2756;
      2762: goto B2762;
      2767: goto B2767;
      2770: goto B2770;
      2771: goto B2771;
      2774: goto B2774;
      2775: goto B2775;
      2782: goto B2782;
      2788: goto B2788;
      2791: goto B2791;
      2792: goto B2792;
      2798: goto B2798;
      2803: goto B2803;
      2806: goto B2806;
      2807: goto B2807;
      2810: goto B2810;
      2811: goto B2811;
      2817: goto B2817;
      2822: goto B2822;
      2825: goto B2825;
      2826: goto B2826;
      2829: goto B2829;
      2830: goto B2830;
      2833: goto B2833;
      2834: goto B2834;
      2841: goto B2841;
      2847: goto B2847;
      2851: goto B2851;
      2852: goto B2852;
      2858: goto B2858;
      2863: goto B2863;
      2866: goto B2866;
      2867: goto B2867;
      2870: goto B2870;
      2871: goto B2871;
      2872: goto B2872;
      2875: goto B2875;
    else D.Trap('invalid continuation') end;
  B2614:
    D.SaveValues();
    v1 := D.Pool()+288;
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2628); goto B2628 end end else begin D.Step(2624); goto B2624 end;
  B2624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <= 32);
    D.ResultWord(v2);
    begin D.Step(2628); goto B2628 end;
  B2628:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2634); goto B2634 end else begin D.Step(2631); goto B2631 end;
  B2631:
    D.Trap('TRAP 72');
    Exit;
  B2634:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((v1>=0) and (v1<=10));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2871); goto B2871 end else begin D.Step(2640); goto B2640 end;
  B2640:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(6),7);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2658); goto B2658 end else begin D.Step(2650); goto B2650 end;
  B2650:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(6);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2657;
    D.Enter(32,D.Frame^);
    Exit;
  B2657:
    D.ReturnFrame();
    Exit;
  B2658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2665); goto B2665 end;
  B2665:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2671); goto B2671 end;
  B2671:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2675;
    D.Enter(11,D.Frame^);
    Exit;
  B2675:
    D.ReturnFrame();
    Exit;
  B2676:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2682); goto B2682 end;
  B2682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2691); goto B2691 end else begin D.Step(2687); goto B2687 end;
  B2687:
    D.ResultWord(80);
    PC := 2690;
    D.Enter(3,D.Frame^);
    Exit;
  B2690:
    D.ReturnFrame();
    Exit;
  B2691:
    D.ResultWord(237);
    PC := 2694;
    D.Enter(3,D.Frame^);
    Exit;
  B2694:
    D.ReturnFrame();
    Exit;
  B2695:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2736); goto B2736 end else begin D.Step(2699); goto B2699 end;
  B2699:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2717); goto B2717 end else begin D.Step(2706); goto B2706 end;
  B2706:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2717); goto B2717 end else begin D.Step(2712); goto B2712 end;
  B2712:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2716;
    D.Enter(8,D.Frame^);
    Exit;
  B2716:
    D.ReturnFrame();
    Exit;
  B2717:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2732); goto B2732 end else begin D.Step(2723); goto B2723 end;
  B2723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2732); goto B2732 end else begin D.Step(2728); goto B2728 end;
  B2728:
    D.ResultWord(80);
    PC := 2731;
    D.Enter(3,D.Frame^);
    Exit;
  B2731:
    D.ReturnFrame();
    Exit;
  B2732:
    D.ResultWord(237);
    PC := 2735;
    D.Enter(3,D.Frame^);
    Exit;
  B2735:
    D.ReturnFrame();
    Exit;
  B2736:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2756); goto B2756 end else begin D.Step(2743); goto B2743 end;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2756); goto B2756 end else begin D.Step(2749); goto B2749 end;
  B2749:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,5 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2755;
    D.Enter(18,D.Frame^);
    Exit;
  B2755:
    D.ReturnFrame();
    Exit;
  B2756:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2771); goto B2771 end else begin D.Step(2762); goto B2762 end;
  B2762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2771); goto B2771 end else begin D.Step(2767); goto B2767 end;
  B2767:
    D.ResultWord(80);
    PC := 2770;
    D.Enter(3,D.Frame^);
    Exit;
  B2770:
    D.ReturnFrame();
    Exit;
  B2771:
    D.ResultWord(237);
    PC := 2774;
    D.Enter(3,D.Frame^);
    Exit;
  B2774:
    D.ReturnFrame();
    Exit;
  B2775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2792); goto B2792 end else begin D.Step(2782); goto B2782 end;
  B2782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2792); goto B2792 end else begin D.Step(2788); goto B2788 end;
  B2788:
    D.ResultWord(81);
    PC := 2791;
    D.Enter(3,D.Frame^);
    Exit;
  B2791:
    D.ReturnFrame();
    Exit;
  B2792:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2807); goto B2807 end else begin D.Step(2798); goto B2798 end;
  B2798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2807); goto B2807 end else begin D.Step(2803); goto B2803 end;
  B2803:
    D.ResultWord(80);
    PC := 2806;
    D.Enter(3,D.Frame^);
    Exit;
  B2806:
    D.ReturnFrame();
    Exit;
  B2807:
    D.ResultWord(237);
    PC := 2810;
    D.Enter(3,D.Frame^);
    Exit;
  B2810:
    D.ReturnFrame();
    Exit;
  B2811:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2817); goto B2817 end;
  B2817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2826); goto B2826 end else begin D.Step(2822); goto B2822 end;
  B2822:
    D.ResultWord(80);
    PC := 2825;
    D.Enter(3,D.Frame^);
    Exit;
  B2825:
    D.ReturnFrame();
    Exit;
  B2826:
    D.ResultWord(237);
    PC := 2829;
    D.Enter(3,D.Frame^);
    Exit;
  B2829:
    D.ReturnFrame();
    Exit;
  B2830:
    D.ResultWord(237);
    PC := 2833;
    D.Enter(3,D.Frame^);
    Exit;
  B2833:
    D.ReturnFrame();
    Exit;
  B2834:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (31);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2852); goto B2852 end else begin D.Step(2841); goto B2841 end;
  B2841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(2852); goto B2852 end else begin D.Step(2847); goto B2847 end;
  B2847:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := SarLongInt(v1,5 and 31);
    D.ResultWord(v2);
    PC := 2851;
    D.Enter(14,D.Frame^);
    Exit;
  B2851:
    D.ReturnFrame();
    Exit;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (7);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2867); goto B2867 end else begin D.Step(2858); goto B2858 end;
  B2858:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(2867); goto B2867 end else begin D.Step(2863); goto B2863 end;
  B2863:
    D.ResultWord(80);
    PC := 2866;
    D.Enter(3,D.Frame^);
    Exit;
  B2866:
    D.ReturnFrame();
    Exit;
  B2867:
    D.ResultWord(237);
    PC := 2870;
    D.Enter(3,D.Frame^);
    Exit;
  B2870:
    D.ReturnFrame();
    Exit;
  B2871:
    v1 := D.Argument();
    begin D.Step(2872); goto B2872 end;
  B2872:
    D.Trap('TRAP 69');
    Exit;
  B2875:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2876;
  var v1: LongInt;
  begin
    case PC of
      2876: goto B2876;
    else D.Trap('invalid continuation') end;
  B2876:
    D.Words[D.Global(2)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(3)] := v1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    136..161: Routine1;
    169..188: Routine2;
    199..220: Routine3;
    221..351: Routine4;
    352..394: Routine5;
    395..429: Routine33;
    433..492: Routine28;
    493..530: Routine29;
    531..583: Routine6;
    584..616: Routine7;
    617..636: Routine8;
    637..711: Routine9;
    712..747: Routine10;
    748..770: Routine11;
    771..849: Routine12;
    850..877: Routine13;
    878..931: Routine14;
    932..998: Routine15;
    999..1048: Routine16;
    1049..1087: Routine17;
    1088..1126: Routine18;
    1127..1215: Routine19;
    1216..1282: Routine20;
    1283..1330: Routine21;
    1331..1381: Routine22;
    1382..1454: Routine23;
    1455..1501: Routine24;
    1502..1576: Routine25;
    1577..1607: Routine26;
    1608..1656: Routine27;
    1657..2041: Routine30;
    2043..2163: Routine30_1;
    2164..2546: Routine31;
    2548..2611: Routine31_1;
    2614..2875: Routine32;
    2876..2876: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
