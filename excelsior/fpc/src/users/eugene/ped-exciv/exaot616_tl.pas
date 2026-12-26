unit ExAot616_tl;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ped-exciv/tl.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init616(var Image: TCodeModule);
procedure Run616(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init616(var Image: TCodeModule);
  const DataBytes: array[0..583] of Byte = (
    116,108,0,0,37,50,100,58,37,50,36,100,58,37,50,36,100,32,45,45,32,37,50,100,58,37,50,36,100,58,37,50,
    36,100,32,37,51,100,32,37,115,0,0,0,32,32,32,32,116,108,32,60,109,111,100,101,108,32,110,97,109,101,62,32,
    91,116,61,60,116,111,111,108,62,93,92,110,32,32,225,215,212,207,205,193,212,201,222,197,211,203,193,209,32,212,210,193,
    211,211,201,210,207,215,203,193,32,211,215,209,218,197,202,32,215,32,205,207,196,197,204,201,32,208,197,222,193,212,206,207,
    202,32,208,204,193,212,217,46,92,110,32,32,235,204,192,222,201,58,92,110,116,61,60,116,111,111,108,62,32,32,215,217,
    194,207,210,32,201,206,211,212,210,213,205,197,206,212,193,46,92,110,0,0,45,110,32,32,32,32,32,32,32,32,213,196,
    193,204,201,212,216,32,210,197,218,213,204,216,212,193,212,217,32,208,210,197,196,201,196,213,221,201,200,32,201,212,197,210,
    193,195,201,202,46,92,110,45,99,32,32,32,32,32,32,32,32,213,196,193,204,201,212,216,32,210,197,218,213,204,216,212,
    193,212,217,32,208,210,197,196,201,196,213,221,201,200,32,201,212,197,210,193,195,201,202,32,201,32,203,207,206,222,201,212,
    216,46,92,110,45,103,32,32,32,32,32,32,32,32,207,211,213,221,197,211,212,215,201,212,216,32,211,199,204,193,214,201,
    215,193,206,201,197,46,92,110,0,0,0,0,244,210,193,211,211,201,210,207,215,203,193,32,194,213,196,197,212,32,215,197,
    211,212,201,211,216,32,201,206,211,212,210,213,205,197,206,212,207,205,32,35,37,100,58,92,110,92,110,32,32,32,219,201,
    210,201,206,193,32,212,210,193,211,211,217,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,58,32,37,53,100,109,
    107,109,92,110,32,32,32,196,201,193,205,197,212,210,32,208,197,210,197,200,207,196,206,217,200,32,207,212,215,197,210,211,
    212,201,202,58,32,37,53,100,109,107,109,92,110,32,32,32,206,207,205,197,210,32,211,215,197,210,204,193,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,58,32,37,53,100,92,110,92,110,0,0,0,247,217,32,211,207,199,204,193,
    211,206,217,32,211,32,215,217,194,207,210,207,205,32,201,206,211,212,210,213,205,197,206,212,193,63,0,0,121,92,110,0,
    110,1,0,0,24,0,0,0,75,0,0,0,17,1,0,0,53,1,0,0,90,1,0,0,3,0,0,0,21,0,0,0,
    2,0,0,0,11,0,0,0);

  begin with Image do begin
    Name := 'tl'; Path := Name+'.pas';
    Pool := 136; Procs := 6; Code := Procs;
    Multi := 2; Extra := 32;
    Globals := 36; SetLength(Imports,23);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
    Imports[1].Target := 420;
    Imports[2].Target := 409;
    Imports[3].Target := 606;
    Imports[4].Target := 846;
    Imports[5].Target := 863;
    Imports[6].Target := 402;
    Imports[7].Target := 408;
    Imports[8].Target := 612;
    Imports[9].Target := 611;
    Imports[10].Target := 418;
    Imports[11].Target := 419;
    Imports[12].Target := 851;
    Imports[13].Target := 407;
    Imports[14].Target := 414;
    Imports[15].Target := 417;
    Imports[16].Target := 0;
    Imports[17].Target := 403;
    Imports[18].Target := 401;
    Imports[19].Target := 399;
    Imports[20].Target := 845;
    Imports[21].Target := 416;
    Imports[22].Target := 847;
  end end;

procedure Run616(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B24, B33, B34, B40, B44, B46, B50, B55, B56, B64, B71;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      24: goto B24;
      33: goto B33;
      34: goto B34;
      40: goto B40;
      44: goto B44;
      46: goto B46;
      50: goto B50;
      55: goto B55;
      56: goto B56;
      64: goto B64;
      71: goto B71;
    else D.Trap('invalid continuation') end;
  B24:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(34); goto B34 end else begin D.Step(33); goto B33 end;
  B33:
    D.ReturnFrame();
    Exit;
  B34:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(2)<32) and Odd(Cardinal(v2) shr (2 and 31)));
    if v3<>0 then begin D.ResultWord(1); begin D.Step(44); goto B44 end end else begin D.Step(40); goto B40 end;
  B40:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord((Cardinal(0)<32) and Odd(Cardinal(v2) shr (0 and 31)));
    D.ResultWord(v3);
    begin D.Step(44); goto B44 end;
  B44:
    v1 := D.Argument();
    if v1=0 then begin D.Step(50); goto B50 end else begin D.Step(46); goto B46 end;
  B46:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(56); goto B56 end;
  B50:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 55;
    D.Invoke(D.Target(12),12);
    Exit;
  B55:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(56); goto B56 end;
  B56:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v3 > 1);
    if v4=0 then begin D.Step(71); goto B71 end else begin D.Step(64); goto B64 end;
  B64:
    v1 := D.ExternalAddress(D.Target(14),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(71); goto B71 end;
  B71:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+8)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B75, B91, B92, B94, B95, B101, B102, B105, B186, B197, B201, B205, B210, B213, B217, B219, B223, B225, B229, B233, B236, B237, B247, B250, B252, B255, B264, B267;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25: LongInt;
  begin
    case PC of
      75: goto B75;
      91: goto B91;
      92: goto B92;
      94: goto B94;
      95: goto B95;
      101: goto B101;
      102: goto B102;
      105: goto B105;
      186: goto B186;
      197: goto B197;
      201: goto B201;
      205: goto B205;
      210: goto B210;
      213: goto B213;
      217: goto B217;
      219: goto B219;
      223: goto B223;
      225: goto B225;
      229: goto B229;
      233: goto B233;
      236: goto B236;
      237: goto B237;
      247: goto B247;
      250: goto B250;
      252: goto B252;
      255: goto B255;
      264: goto B264;
      267: goto B267;
    else D.Trap('invalid continuation') end;
  B75:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    if v6<>0 then begin D.ResultWord(1); begin D.Step(92); goto B92 end end else begin D.Step(91); goto B91 end;
  B91:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    begin D.Step(92); goto B92 end;
  B92:
    v1 := D.Argument();
    if v1=0 then begin D.Step(95); goto B95 end else begin D.Step(94); goto B94 end;
  B94:
    D.ReturnFrame();
    Exit;
  B95:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 <= 1);
    if v3=0 then begin D.Step(102); goto B102 end else begin D.Step(101); goto B101 end;
  B101:
    D.ReturnFrame();
    Exit;
  B102:
    PC := 105;
    D.Invoke(D.Target(18),2);
    Exit;
  B105:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Global(8)];
    D.Store(v4);
    v5 := D.Pool()+1;
    D.ResultWord(0);
    D.ResultWord(v5);
    D.ResultWord(37);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := KronosDivide(v7,3600,kdDiv);
    v9 := KronosDivide(v8,24,kdMod);
    D.Words[D.Check(Int64(v6)+0)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := KronosDivide(v10,60,kdDiv);
    v12 := KronosDivide(v11,60,kdMod);
    D.Words[D.Check(Int64(v6)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := KronosDivide(v13,60,kdMod);
    D.Words[D.Check(Int64(v6)+2)] := v14;
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := KronosDivide(v15,3600,kdDiv);
    v17 := KronosDivide(v16,24,kdMod);
    D.Words[D.Check(Int64(v6)+3)] := v17;
    v18 := D.Words[D.Check(D.Frame^+7)];
    v19 := KronosDivide(v18,60,kdDiv);
    v20 := KronosDivide(v19,60,kdMod);
    D.Words[D.Check(Int64(v6)+4)] := v20;
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := KronosDivide(v21,60,kdMod);
    D.Words[D.Check(Int64(v6)+5)] := v22;
    v23 := D.ExternalWord(D.Target(14),2);
    D.Words[D.Check(Int64(v6)+6)] := v23;
    v24 := D.Words[D.Check(D.Frame^+5)];
    v25 := LongInt(Int64(v24) + (11));
    D.Words[D.Check(Int64(v6)+7)] := v25;
    D.RestoreValues(v6);
    D.ResultWord(7);
    PC := 186;
    D.Invoke(D.Target(8),7);
    Exit;
  B186:
    D.Release(9);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := Ord(v3 >= 1800);
    if v4=0 then begin D.Step(237); goto B237 end else begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 201;
    D.Invoke(D.Target(6),1);
    Exit;
  B201:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(225); goto B225 end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(219); goto B219 end else begin D.Step(210); goto B210 end;
  B210:
    PC := 213;
    D.Invoke(D.Target(15),10);
    Exit;
  B213:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 217;
    D.Invoke(D.Target(5),3);
    Exit;
  B217:
    begin D.Step(233); goto B233 end;
  B219:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 223;
    D.Invoke(D.Target(6),4);
    Exit;
  B223:
    begin D.Step(233); goto B233 end;
  B225:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 229;
    D.Invoke(D.Target(5),3);
    Exit;
  B229:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 233;
    D.Invoke(D.Target(6),2);
    Exit;
  B233:
    PC := 236;
    D.Invoke(D.Target(18),2);
    Exit;
  B236:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(5)];
    v4 := D.Global(9);
    v5 := D.Global(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 247;
    D.Invoke(D.Target(14),1);
    Exit;
  B247:
    PC := 250;
    D.Invoke(D.Target(2),1);
    Exit;
  B250:
    v1 := D.Argument();
    if v1=0 then begin D.Step(255); goto B255 end else begin D.Step(252); goto B252 end;
  B252:
    D.Words[D.Global(7)] := 0;
    D.ReturnFrame();
    Exit;
  B255:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Check(D.Frame^+12);
    v3 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 264;
    D.Invoke(D.Target(2),2);
    Exit;
  B264:
    PC := 267;
    D.Invoke(D.Target(2),3);
    Exit;
  B267:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 227);
    D.Words[D.Global(7)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B273, B282, B283, B288, B294, B300, B303, B306, B308;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      273: goto B273;
      282: goto B282;
      283: goto B283;
      288: goto B288;
      294: goto B294;
      300: goto B300;
      303: goto B303;
      306: goto B306;
      308: goto B308;
    else D.Trap('invalid continuation') end;
  B273:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(283); goto B283 end else begin D.Step(282); goto B282 end;
  B282:
    D.ReturnFrame();
    Exit;
  B283:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 288;
    D.Invoke(D.Target(17),1);
    Exit;
  B288:
    v1 := D.ExternalWord(D.Target(17),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(308); goto B308 end else begin D.Step(294); goto B294 end;
  B294:
    v1 := D.ExternalWord(D.Target(17),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(303); goto B303 end else begin D.Step(300); goto B300 end;
  B300:
    PC := 303;
    D.Invoke(D.Target(17),4);
    Exit;
  B303:
    PC := 306;
    D.Invoke(D.Target(17),2);
    Exit;
  B306:
    begin D.Step(288); goto B288 end;
  B308:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B309, B318, B319, B324, B330, B336, B340, B343, B345;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      309: goto B309;
      318: goto B318;
      319: goto B319;
      324: goto B324;
      330: goto B330;
      336: goto B336;
      340: goto B340;
      343: goto B343;
      345: goto B345;
    else D.Trap('invalid continuation') end;
  B309:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(319); goto B319 end else begin D.Step(318); goto B318 end;
  B318:
    D.ReturnFrame();
    Exit;
  B319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 324;
    D.Invoke(D.Target(17),1);
    Exit;
  B324:
    v1 := D.ExternalWord(D.Target(17),10);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(345); goto B345 end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.ExternalWord(D.Target(17),9);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(340); goto B340 end else begin D.Step(336); goto B336 end;
  B336:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 340;
    D.Invoke(D.Target(12),2);
    Exit;
  B340:
    PC := 343;
    D.Invoke(D.Target(17),2);
    Exit;
  B343:
    begin D.Step(324); goto B324 end;
  B345:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B346, B355, B356, B359, B362, B365;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      346: goto B346;
      355: goto B355;
      356: goto B356;
      359: goto B359;
      362: goto B362;
      365: goto B365;
    else D.Trap('invalid continuation') end;
  B346:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    if v4=0 then begin D.Step(356); goto B356 end else begin D.Step(355); goto B355 end;
  B355:
    D.ReturnFrame();
    Exit;
  B356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 359;
    D.Enter(4,D.Frame^);
    Exit;
  B359:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 362;
    D.Enter(1,D.Frame^);
    Exit;
  B362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 365;
    D.Enter(2,D.Frame^);
    Exit;
  B365:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B366, B373, B376, B383, B385, B387, B395, B397, B405, B411, B417, B428, B439, B442, B503, B516, B519, B524, B527, B537, B541, B543, B551, B554, B560, B567, B586, B594, B600, B602, B607, B609, B619, B623, B626, B632, B634, B637, B642, B644, B657, B663, B669, B679, B683, B686, B690, B695, B697, B711, B716, B729, B754, B764, B768, B771, B774, B788, B794, B797, B802, B815, B827, B834, B838, B848, B853, B855, B859, B863, B866;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22: LongInt;
  begin
    case PC of
      366: goto B366;
      373: goto B373;
      376: goto B376;
      383: goto B383;
      385: goto B385;
      387: goto B387;
      395: goto B395;
      397: goto B397;
      405: goto B405;
      411: goto B411;
      417: goto B417;
      428: goto B428;
      439: goto B439;
      442: goto B442;
      503: goto B503;
      516: goto B516;
      519: goto B519;
      524: goto B524;
      527: goto B527;
      537: goto B537;
      541: goto B541;
      543: goto B543;
      551: goto B551;
      554: goto B554;
      560: goto B560;
      567: goto B567;
      586: goto B586;
      594: goto B594;
      600: goto B600;
      602: goto B602;
      607: goto B607;
      609: goto B609;
      619: goto B619;
      623: goto B623;
      626: goto B626;
      632: goto B632;
      634: goto B634;
      637: goto B637;
      642: goto B642;
      644: goto B644;
      657: goto B657;
      663: goto B663;
      669: goto B669;
      679: goto B679;
      683: goto B683;
      686: goto B686;
      690: goto B690;
      695: goto B695;
      697: goto B697;
      711: goto B711;
      716: goto B716;
      729: goto B729;
      754: goto B754;
      764: goto B764;
      768: goto B768;
      771: goto B771;
      774: goto B774;
      788: goto B788;
      794: goto B794;
      797: goto B797;
      802: goto B802;
      815: goto B815;
      827: goto B827;
      834: goto B834;
      838: goto B838;
      848: goto B848;
      853: goto B853;
      855: goto B855;
      859: goto B859;
      863: goto B863;
      866: goto B866;
    else D.Trap('invalid continuation') end;
  B366:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(8)] := 2147483520;
    PC := 373;
    D.Invoke(D.Target(10),11);
    Exit;
  B373:
    PC := 376;
    D.Invoke(D.Target(3),3);
    Exit;
  B376:
    v1 := D.Global(5);
    D.ResultWord(116);
    D.ResultWord(v1);
    PC := 383;
    D.Invoke(D.Target(3),5);
    Exit;
  B383:
    v1 := D.Argument();
    if v1=0 then begin D.Step(387); goto B387 end else begin D.Step(385); goto B385 end;
  B385:
    D.Words[D.Global(5)] := 4;
    begin D.Step(387); goto B387 end;
  B387:
    v1 := D.ExternalAddress(D.Target(14),3);
    D.ResultWord(118);
    D.ResultWord(v1);
    PC := 395;
    D.Invoke(D.Target(3),5);
    Exit;
  B395:
    v1 := D.Argument();
    if v1=0 then begin D.Step(405); goto B405 end else begin D.Step(397); goto B397 end;
  B397:
    D.Words[D.ExternalAddress(D.Target(14),3)] := 1000000;
    begin D.Step(405); goto B405 end;
  B405:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 411;
    D.Invoke(D.Target(3),1);
    Exit;
  B411:
    v1 := D.Words[D.Global(3)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(442); goto B442 end else begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Pool()+11;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(134);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 428;
    D.Invoke(D.Target(1),1);
    Exit;
  B428:
    v1 := D.Pool()+45;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(148);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 439;
    D.Invoke(D.Target(1),1);
    Exit;
  B439:
    D.Finished^ := True;
    Exit;
  B442:
    v1 := D.Pool()+83;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(5)];
    D.Store(v3);
    v4 := D.ExternalWord(D.Target(13),2);
    v5 := D.Words[D.Global(5)];
    if (v5<0) or (v5>31) then D.Trap('range');
    v6 := LongInt(Cardinal(v5) shl (3 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := LongInt(Int64(v8) * (625));
    v10 := KronosDivide(v9,12,kdDiv);
    D.Store(v10);
    v11 := D.ExternalWord(D.Target(13),2);
    v12 := D.Words[D.Global(5)];
    if (v12<0) or (v12>31) then D.Trap('range');
    v13 := LongInt(Cardinal(v12) shl (3 and 31));
    v14 := LongInt(Int64(v11) + (v13));
    v15 := D.Words[D.Check(Int64(v14)+1)];
    v16 := LongInt(Int64(v15) * (625));
    v17 := KronosDivide(v16,12,kdDiv);
    D.Store(v17);
    v18 := D.ExternalWord(D.Target(13),2);
    v19 := D.Words[D.Global(5)];
    if (v19<0) or (v19>31) then D.Trap('range');
    v20 := LongInt(Cardinal(v19) shl (3 and 31));
    v21 := LongInt(Int64(v18) + (v20));
    v22 := D.Words[D.Check(Int64(v21)+2)];
    D.Store(v22);
    D.ResultWord(v1);
    D.ResultWord(169);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 503;
    D.Invoke(D.Target(1),1);
    Exit;
  B503:
    D.Release(4);
    v1 := D.Pool()+126;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 516;
    D.Invoke(D.Target(1),1);
    Exit;
  B516:
    PC := 519;
    D.Invoke(D.Target(2),5);
    Exit;
  B519:
    v1 := D.Argument();
    v2 := Ord(v1 <> 121);
    if v2=0 then begin D.Step(527); goto B527 end else begin D.Step(524); goto B524 end;
  B524:
    D.Finished^ := True;
    Exit;
  B527:
    v1 := D.Pool()+135;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 537;
    D.Invoke(D.Target(1),1);
    Exit;
  B537:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 541;
    D.Invoke(D.Target(6),1);
    Exit;
  B541:
    v1 := D.Argument();
    if v1=0 then begin D.Step(554); goto B554 end else begin D.Step(543); goto B543 end;
  B543:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 551;
    D.Invoke(D.Target(1),5);
    Exit;
  B551:
    D.Finished^ := True;
    Exit;
  B554:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 560;
    D.Invoke(D.Target(5),1);
    Exit;
  B560:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Global(8);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 567;
    D.Invoke(D.Target(16),4);
    Exit;
  B567:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v3)+1)] := 2147483520;
    v4 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v4)+3)] := 2147483520;
    v5 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v5)+2)] := 2147483520;
    v6 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v6)+4)] := 2147483520;
    v7 := D.Words[D.Global(8)];
    D.ResultWord(v7);
    PC := 586;
    D.Invoke(D.Target(9),1);
    Exit;
  B586:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.Check(Int64(v2)+20)] := 0;
    PC := 594;
    D.Invoke(D.Target(18),2);
    Exit;
  B594:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(110);
    PC := 600;
    D.Invoke(D.Target(3),4);
    Exit;
  B600:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(607); goto B607 end end else begin D.Step(602); goto B602 end;
  B602:
    D.ResultWord(99);
    PC := 607;
    D.Invoke(D.Target(3),4);
    Exit;
  B607:
    v1 := D.Argument();
    if v1=0 then begin D.Step(637); goto B637 end else begin D.Step(609); goto B609 end;
  B609:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,3);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 619;
    D.Invoke(D.Target(4),5);
    Exit;
  B619:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 623;
    D.Invoke(D.Target(5),3);
    Exit;
  B623:
    PC := 626;
    D.Invoke(D.Target(18),2);
    Exit;
  B626:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(99);
    PC := 632;
    D.Invoke(D.Target(3),4);
    Exit;
  B632:
    v1 := D.Argument();
    if v1=0 then begin D.Step(637); goto B637 end else begin D.Step(634); goto B634 end;
  B634:
    D.Finished^ := True;
    Exit;
  B637:
    D.ResultWord(103);
    PC := 642;
    D.Invoke(D.Target(3),4);
    Exit;
  B642:
    v1 := D.Argument();
    if v1=0 then begin D.Step(690); goto B690 end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := SarLongInt(v6,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 657;
    D.Invoke(D.Target(8),2);
    Exit;
  B657:
    v1 := D.ExternalAddress(D.Target(11),2);
    D.ResultWord(v1);
    PC := 663;
    D.Invoke(D.Target(11),1);
    Exit;
  B663:
    v1 := D.ExternalAddress(D.Target(11),2);
    D.ResultWord(v1);
    PC := 669;
    D.Invoke(D.Target(11),1);
    Exit;
  B669:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(21,3);
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 679;
    D.Invoke(D.Target(4),5);
    Exit;
  B679:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 683;
    D.Invoke(D.Target(5),3);
    Exit;
  B683:
    PC := 686;
    D.Invoke(D.Target(18),2);
    Exit;
  B686:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.Finished^ := True;
    Exit;
  B690:
    D.ResultWord(111);
    PC := 695;
    D.Invoke(D.Target(3),4);
    Exit;
  B695:
    v1 := D.Argument();
    if v1=0 then begin D.Step(774); goto B774 end else begin D.Step(697); goto B697 end;
  B697:
    D.Words[D.ExternalAddress(D.Target(14),2)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 711;
    D.Invoke(D.Target(4),5);
    Exit;
  B711:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 716;
    D.Invoke(D.Target(20),9);
    Exit;
  B716:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := SarLongInt(v6,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 729;
    D.Invoke(D.Target(8),2);
    Exit;
  B729:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Global(10)] := v6;
    D.Words[D.Global(7)] := 0;
    v7 := D.Words[D.Global(8)];
    v8 := D.Words[D.Global(4)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := SarLongInt(v9,1 and 31);
    v11 := D.Words[D.Global(4)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    v13 := SarLongInt(v12,1 and 31);
    D.ResultWord(v7);
    D.ResultWord(12);
    D.ResultWord(v10);
    D.ResultWord(v13);
    PC := 754;
    D.Invoke(D.Target(8),2);
    Exit;
  B754:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,5);
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 764;
    D.Invoke(D.Target(4),5);
    Exit;
  B764:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 768;
    D.Invoke(D.Target(5),3);
    Exit;
  B768:
    PC := 771;
    D.Invoke(D.Target(20),10);
    Exit;
  B771:
    D.Finished^ := True;
    Exit;
  B774:
    D.Words[D.ExternalAddress(D.Target(14),2)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 788;
    D.Invoke(D.Target(4),5);
    Exit;
  B788:
    v1 := D.ExternalWord(D.Target(14),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(797); goto B797 end else begin D.Step(794); goto B794 end;
  B794:
    D.Finished^ := True;
    Exit;
  B797:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 802;
    D.Invoke(D.Target(20),9);
    Exit;
  B802:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := SarLongInt(v3,1 and 31);
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := SarLongInt(v6,1 and 31);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v4);
    D.ResultWord(v7);
    PC := 815;
    D.Invoke(D.Target(8),2);
    Exit;
  B815:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := SarLongInt(v2,1 and 31);
    D.Words[D.Global(9)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := SarLongInt(v5,1 and 31);
    D.Words[D.Global(10)] := v6;
    D.Words[D.Global(7)] := 0;
    begin D.Step(827); goto B827 end;
  B827:
    v1 := D.ExternalWord(D.Target(14),2);
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(859); goto B859 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(859); goto B859 end else begin D.Step(838); goto B838 end;
  B838:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Token(0,2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 848;
    D.Invoke(D.Target(4),5);
    Exit;
  B848:
    D.ResultWord(112);
    PC := 853;
    D.Invoke(D.Target(3),4);
    Exit;
  B853:
    v1 := D.Argument();
    if v1=0 then begin D.Step(827); goto B827 end else begin D.Step(855); goto B855 end;
  B855:
    D.Words[D.Global(7)] := 1;
    begin D.Step(827); goto B827 end;
  B859:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 863;
    D.Invoke(D.Target(5),3);
    Exit;
  B863:
    PC := 866;
    D.Invoke(D.Target(20),10);
    Exit;
  B866:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    24..71: Routine1;
    75..267: Routine2;
    273..308: Routine3;
    309..345: Routine4;
    346..365: Routine5;
    366..866: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
