unit ExAot496_fcProc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcProc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init496(var Image: TCodeModule);
procedure Run496(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init496(var Image: TCodeModule);
  const DataBytes: array[0..1167] of Byte = (
    102,99,80,114,111,99,0,0,73,78,84,0,73,70,73,88,0,0,0,0,73,68,73,78,84,0,0,0,82,69,65,76,
    0,0,0,0,70,76,79,65,84,0,0,0,83,78,71,76,0,0,0,0,68,66,76,69,0,0,0,0,67,77,80,76,
    88,0,0,0,73,67,72,65,82,0,0,0,67,72,65,82,0,0,0,0,65,73,78,84,0,0,0,0,68,73,78,84,
    0,0,0,0,65,78,73,78,84,0,0,0,68,78,73,78,84,0,0,0,78,73,78,84,0,0,0,0,73,68,78,73,
    78,84,0,0,73,65,66,83,0,0,0,0,65,66,83,0,68,65,66,83,0,0,0,0,67,65,66,83,0,0,0,0,
    77,79,68,0,65,77,79,68,0,0,0,0,68,77,79,68,0,0,0,0,73,83,73,71,78,0,0,0,83,73,71,78,
    0,0,0,0,68,83,73,71,78,0,0,0,73,68,73,77,0,0,0,0,68,73,77,0,68,68,73,77,0,0,0,0,
    68,80,82,79,68,0,0,0,77,65,88,0,77,65,88,48,0,0,0,0,65,77,65,88,49,0,0,0,68,77,65,88,
    49,0,0,0,65,77,65,88,48,0,0,0,77,65,88,49,0,0,0,0,77,73,78,0,77,73,78,48,0,0,0,0,
    65,77,73,78,49,0,0,0,68,77,73,78,49,0,0,0,65,77,73,78,48,0,0,0,77,73,78,49,0,0,0,0,
    76,69,78,0,73,78,68,69,88,0,0,0,76,71,69,0,76,71,84,0,76,76,69,0,76,76,84,0,65,73,77,65,
    71,0,0,0,67,79,78,74,71,0,0,0,83,81,82,84,0,0,0,0,68,83,81,82,84,0,0,0,67,83,81,82,
    84,0,0,0,69,88,80,0,68,69,88,80,0,0,0,0,67,69,88,80,0,0,0,0,76,79,71,0,65,76,79,71,
    0,0,0,0,68,76,79,71,0,0,0,0,67,76,79,71,0,0,0,0,76,79,71,49,48,0,0,0,65,76,79,71,
    49,48,0,0,68,76,79,71,49,48,0,0,83,73,78,0,68,83,73,78,0,0,0,0,67,83,73,78,0,0,0,0,
    67,79,83,0,68,67,79,83,0,0,0,0,67,67,79,83,0,0,0,0,84,65,78,0,68,84,65,78,0,0,0,0,
    65,83,73,78,0,0,0,0,68,65,83,73,78,0,0,0,65,67,79,83,0,0,0,0,68,65,67,79,83,0,0,0,
    65,84,65,78,0,0,0,0,68,65,84,65,78,0,0,0,65,84,65,78,50,0,0,0,68,65,84,65,78,50,0,0,
    83,73,78,72,0,0,0,0,68,83,73,78,72,0,0,0,67,79,83,72,0,0,0,0,68,67,79,83,72,0,0,0,
    84,65,78,72,0,0,0,0,68,84,65,78,72,0,0,0,81,4,0,0,88,4,0,0,109,4,0,0,130,4,0,0,
    137,4,0,0,156,4,0,0,177,4,0,0,42,5,0,0,102,5,0,0,217,5,0,0,35,6,0,0,76,6,0,0,
    194,6,0,0,0,7,0,0,84,7,0,0,142,7,0,0,183,7,0,0,135,8,0,0,175,8,0,0,230,9,0,0,
    251,9,0,0,16,10,0,0,35,10,0,0,97,10,0,0,118,10,0,0,137,10,0,0,199,10,0,0,220,10,0,0,
    126,11,0,0,192,11,0,0,211,11,0,0,232,11,0,0,253,11,0,0,16,12,0,0,37,12,0,0,99,12,0,0,
    118,12,0,0,139,12,0,0,160,12,0,0,179,12,0,0,189,13,0,0,196,13,0,0,203,13,0,0,210,13,0,0,
    80,14,0,0,97,14,0,0,212,14,0,0,249,14,0,0,15,15,0,0,38,15,0,0,75,15,0,0,97,15,0,0,
    120,15,0,0,157,15,0,0,179,15,0,0,201,15,0,0,224,15,0,0,6,16,0,0,29,16,0,0,52,16,0,0,
    90,16,0,0,113,16,0,0,136,16,0,0,175,16,0,0,196,16,0,0,217,16,0,0,252,16,0,0,17,17,0,0,
    52,17,0,0,73,17,0,0,108,17,0,0,129,17,0,0,164,17,0,0,69,18,0,0,116,18,0,0,8,19,0,0,
    52,19,0,0,79,19,0,0,123,19,0,0,150,19,0,0,194,19,0,0,228,20,0,0,246,20,0,0,8,21,0,0,
    25,21,0,0,82,21,0,0,186,21,0,0,19,22,0,0,19,22,0,0,36,22,0,0,82,21,0,0,42,22,0,0,
    54,22,0,0,3,25,0,0,66,23,0,0,240,23,0,0,64,1,0,0,132,0,0,0,172,0,0,0,223,0,0,0,
    240,0,0,0,45,1,0,0,64,1,0,0,89,1,0,0,98,3,0,0,133,3,0,0,220,3,0,0,34,4,0,0,
    41,4,0,0,186,4,0,0,5,5,0,0,237,8,0,0,51,11,0,0,53,13,0,0,85,13,0,0,24,14,0,0,
    108,14,0,0,243,17,0,0,203,18,0,0,23,20,0,0,165,20,0,0,192,20,0,0,59,21,0,0,87,22,0,0,
    170,22,0,0,176,22,0,0,13,0,0,0,128,0,0,0,12,0,0,0,4,0,0,0,10,0,0,0,175,0,0,0,
    3,0,0,0,53,0,0,0,2,0,0,0,212,0,0,0);

  begin with Image do begin
    Name := 'fcProc'; Path := Name+'.pas';
    Pool := 249; Procs := 33; Code := Procs;
    Multi := 5; Extra := 572;
    Globals := 26; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 707;
    Imports[1].Target := 492;
    Imports[2].Target := 719;
    Imports[3].Target := 709;
    Imports[4].Target := 720;
    Imports[5].Target := 710;
    Imports[6].Target := 718;
    Imports[7].Target := 708;
    Imports[8].Target := 498;
    Imports[9].Target := 495;
  end end;

procedure Run496(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B132, B143, B146, B163;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      132: goto B132;
      143: goto B143;
      146: goto B146;
      163: goto B163;
    else D.Trap('invalid continuation') end;
  B132:
    v1 := D.Argument();
    D.Store(v1);
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(7)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(7)];
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    D.Words[D.Global(9)] := v4;
    begin D.Step(143); goto B143 end;
  B143:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(163); goto B163 end else begin D.Step(146); goto B146 end;
  B146:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(7)];
    v4 := LongInt(RolDWord(Cardinal(v2),v3 and 31));
    v5 := v1 xor (v4);
    D.Words[D.Global(6)] := v5;
    v6 := D.Global(7);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Global(7)];
    if (v8<0) or (v8>15) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.Words[D.Global(9)] := v9;
    begin D.Step(143); goto B143 end;
  B163:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(6)];
    v3 := KronosDivide(v2,211,kdMod);
    D.Words[D.Global(6)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B172, B177, B179, B189, B192, B205, B207;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      172: goto B172;
      177: goto B177;
      179: goto B179;
      189: goto B189;
      192: goto B192;
      205: goto B205;
      207: goto B207;
    else D.Trap('invalid continuation') end;
  B172:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 177;
    D.Enter(4,D.Frame^);
    Exit;
  B177:
    D.Words[D.Check(D.Frame^+5)] := 13;
    begin D.Step(179); goto B179 end;
  B179:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>211) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(192); goto B192 end else begin D.Step(189); goto B189 end;
  B189:
    D.ResultWord(211);
    D.ReturnFrame();
    Exit;
  B192:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    if (v2<0) or (v2>211) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(4)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(207); goto B207 end else begin D.Step(205); goto B205 end;
  B205:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B207:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := KronosDivide(v3,211,kdMod);
    D.Words[D.Global(6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := KronosDivide(v7,211,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(179); goto B179 end;
  end;
  procedure Routine6;
  label B223;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      223: goto B223;
    else D.Trap('invalid continuation') end;
  B223:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Global(11)];
    if (v5<0) or (v5>174) then D.Trap('range');
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v3)+0)] := v6;
    v7 := D.Words[D.Global(11)];
    v8 := LongInt(Int64(v7) + (2));
    D.Words[D.Global(11)] := v8;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B240, B245, B253, B260, B265, B273, B283, B285;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      240: goto B240;
      245: goto B245;
      253: goto B253;
      260: goto B260;
      265: goto B265;
      273: goto B273;
      283: goto B283;
      285: goto B285;
    else D.Trap('invalid continuation') end;
  B240:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 245;
    D.Enter(4,D.Frame^);
    Exit;
  B245:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Global(7)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 13;
    begin D.Step(253); goto B253 end;
  B253:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(273); goto B273 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 265;
    D.Enter(6,D.Frame^);
    Exit;
  B265:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(7)];
    D.ForwardWords(v3,v4,v5);
    v6 := D.Words[D.Global(6)];
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  B273:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(4)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(4)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(285); goto B285 end else begin D.Step(283); goto B283 end;
  B283:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B285:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := KronosDivide(v3,211,kdMod);
    D.Words[D.Global(6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(6)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := KronosDivide(v7,211,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(253); goto B253 end;
  end;
  procedure Routine8;
  label B301, B311;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      301: goto B301;
      311: goto B311;
    else D.Trap('invalid continuation') end;
  B301:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    PC := 311;
    D.Enter(7,D.Frame^);
    Exit;
  B311:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(3)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>211) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B320, B325, B332, B336, B343;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      320: goto B320;
      325: goto B325;
      332: goto B332;
      336: goto B336;
      343: goto B343;
    else D.Trap('invalid continuation') end;
  B320:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 325;
    D.Enter(5,D.Frame^);
    Exit;
  B325:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 211);
    if v2=0 then begin D.Step(336); goto B336 end else begin D.Step(332); goto B332 end;
  B332:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(343); goto B343 end;
  B336:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>211) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(343); goto B343 end;
  B343:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B345, B354, B370, B375, B380, B385, B390, B395, B400, B405, B410, B415, B420, B425, B430, B435, B440, B445, B451, B457, B463, B469, B475, B481, B487, B493, B499, B505, B511, B517, B523, B529, B535, B541, B547, B553, B559, B565, B571, B577, B583, B589, B595, B601, B607, B613, B619, B625, B631, B637, B643, B649, B655, B661, B667, B673, B679, B685, B691, B697, B703, B709, B715, B721, B727, B733, B739, B745, B751, B757, B763, B769, B775, B781, B787, B793, B799, B805, B811, B817, B823, B829, B835, B841, B847, B853, B859, B865;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      345: goto B345;
      354: goto B354;
      370: goto B370;
      375: goto B375;
      380: goto B380;
      385: goto B385;
      390: goto B390;
      395: goto B395;
      400: goto B400;
      405: goto B405;
      410: goto B410;
      415: goto B415;
      420: goto B420;
      425: goto B425;
      430: goto B430;
      435: goto B435;
      440: goto B440;
      445: goto B445;
      451: goto B451;
      457: goto B457;
      463: goto B463;
      469: goto B469;
      475: goto B475;
      481: goto B481;
      487: goto B487;
      493: goto B493;
      499: goto B499;
      505: goto B505;
      511: goto B511;
      517: goto B517;
      523: goto B523;
      529: goto B529;
      535: goto B535;
      541: goto B541;
      547: goto B547;
      553: goto B553;
      559: goto B559;
      565: goto B565;
      571: goto B571;
      577: goto B577;
      583: goto B583;
      589: goto B589;
      595: goto B595;
      601: goto B601;
      607: goto B607;
      613: goto B613;
      619: goto B619;
      625: goto B625;
      631: goto B631;
      637: goto B637;
      643: goto B643;
      649: goto B649;
      655: goto B655;
      661: goto B661;
      667: goto B667;
      673: goto B673;
      679: goto B679;
      685: goto B685;
      691: goto B691;
      697: goto B697;
      703: goto B703;
      709: goto B709;
      715: goto B715;
      721: goto B721;
      727: goto B727;
      733: goto B733;
      739: goto B739;
      745: goto B745;
      751: goto B751;
      757: goto B757;
      763: goto B763;
      769: goto B769;
      775: goto B775;
      781: goto B781;
      787: goto B787;
      793: goto B793;
      799: goto B799;
      805: goto B805;
      811: goto B811;
      817: goto B817;
      823: goto B823;
      829: goto B829;
      835: goto B835;
      841: goto B841;
      847: goto B847;
      853: goto B853;
      859: goto B859;
      865: goto B865;
    else D.Trap('invalid continuation') end;
  B345:
    D.Reserve(2);
    D.Words[D.Global(11)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 211;
    begin D.Step(354); goto B354 end;
  B354:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>211) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(354); goto B354 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 375;
    D.Enter(8,D.Frame^);
    Exit;
  B375:
    v1 := D.Pool()+3;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 380;
    D.Enter(8,D.Frame^);
    Exit;
  B380:
    v1 := D.Pool()+5;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 385;
    D.Enter(8,D.Frame^);
    Exit;
  B385:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 390;
    D.Enter(8,D.Frame^);
    Exit;
  B390:
    v1 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 395;
    D.Enter(8,D.Frame^);
    Exit;
  B395:
    v1 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 400;
    D.Enter(8,D.Frame^);
    Exit;
  B400:
    v1 := D.Pool()+13;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 405;
    D.Enter(8,D.Frame^);
    Exit;
  B405:
    v1 := D.Pool()+15;
    D.ResultWord(v1);
    D.ResultWord(8);
    PC := 410;
    D.Enter(8,D.Frame^);
    Exit;
  B410:
    v1 := D.Pool()+17;
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 415;
    D.Enter(8,D.Frame^);
    Exit;
  B415:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 420;
    D.Enter(8,D.Frame^);
    Exit;
  B420:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 425;
    D.Enter(8,D.Frame^);
    Exit;
  B425:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(12);
    PC := 430;
    D.Enter(8,D.Frame^);
    Exit;
  B430:
    v1 := D.Pool()+25;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 435;
    D.Enter(8,D.Frame^);
    Exit;
  B435:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 440;
    D.Enter(8,D.Frame^);
    Exit;
  B440:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 445;
    D.Enter(8,D.Frame^);
    Exit;
  B445:
    v1 := D.Pool()+31;
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 451;
    D.Enter(8,D.Frame^);
    Exit;
  B451:
    v1 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 457;
    D.Enter(8,D.Frame^);
    Exit;
  B457:
    v1 := D.Pool()+35;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 463;
    D.Enter(8,D.Frame^);
    Exit;
  B463:
    v1 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 469;
    D.Enter(8,D.Frame^);
    Exit;
  B469:
    v1 := D.Pool()+38;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 475;
    D.Enter(8,D.Frame^);
    Exit;
  B475:
    v1 := D.Pool()+40;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 481;
    D.Enter(8,D.Frame^);
    Exit;
  B481:
    v1 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 487;
    D.Enter(8,D.Frame^);
    Exit;
  B487:
    v1 := D.Pool()+43;
    D.ResultWord(v1);
    D.ResultWord(23);
    PC := 493;
    D.Enter(8,D.Frame^);
    Exit;
  B493:
    v1 := D.Pool()+45;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 499;
    D.Enter(8,D.Frame^);
    Exit;
  B499:
    v1 := D.Pool()+47;
    D.ResultWord(v1);
    D.ResultWord(25);
    PC := 505;
    D.Enter(8,D.Frame^);
    Exit;
  B505:
    v1 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 511;
    D.Enter(8,D.Frame^);
    Exit;
  B511:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 517;
    D.Enter(8,D.Frame^);
    Exit;
  B517:
    v1 := D.Pool()+53;
    D.ResultWord(v1);
    D.ResultWord(28);
    PC := 523;
    D.Enter(8,D.Frame^);
    Exit;
  B523:
    v1 := D.Pool()+54;
    D.ResultWord(v1);
    D.ResultWord(29);
    PC := 529;
    D.Enter(8,D.Frame^);
    Exit;
  B529:
    v1 := D.Pool()+56;
    D.ResultWord(v1);
    D.ResultWord(30);
    PC := 535;
    D.Enter(8,D.Frame^);
    Exit;
  B535:
    v1 := D.Pool()+58;
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 541;
    D.Enter(8,D.Frame^);
    Exit;
  B541:
    v1 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(32);
    PC := 547;
    D.Enter(8,D.Frame^);
    Exit;
  B547:
    v1 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(33);
    PC := 553;
    D.Enter(8,D.Frame^);
    Exit;
  B553:
    v1 := D.Pool()+63;
    D.ResultWord(v1);
    D.ResultWord(34);
    PC := 559;
    D.Enter(8,D.Frame^);
    Exit;
  B559:
    v1 := D.Pool()+65;
    D.ResultWord(v1);
    D.ResultWord(35);
    PC := 565;
    D.Enter(8,D.Frame^);
    Exit;
  B565:
    v1 := D.Pool()+67;
    D.ResultWord(v1);
    D.ResultWord(36);
    PC := 571;
    D.Enter(8,D.Frame^);
    Exit;
  B571:
    v1 := D.Pool()+69;
    D.ResultWord(v1);
    D.ResultWord(37);
    PC := 577;
    D.Enter(8,D.Frame^);
    Exit;
  B577:
    v1 := D.Pool()+70;
    D.ResultWord(v1);
    D.ResultWord(38);
    PC := 583;
    D.Enter(8,D.Frame^);
    Exit;
  B583:
    v1 := D.Pool()+72;
    D.ResultWord(v1);
    D.ResultWord(39);
    PC := 589;
    D.Enter(8,D.Frame^);
    Exit;
  B589:
    v1 := D.Pool()+74;
    D.ResultWord(v1);
    D.ResultWord(40);
    PC := 595;
    D.Enter(8,D.Frame^);
    Exit;
  B595:
    v1 := D.Pool()+76;
    D.ResultWord(v1);
    D.ResultWord(41);
    PC := 601;
    D.Enter(8,D.Frame^);
    Exit;
  B601:
    v1 := D.Pool()+78;
    D.ResultWord(v1);
    D.ResultWord(42);
    PC := 607;
    D.Enter(8,D.Frame^);
    Exit;
  B607:
    v1 := D.Pool()+80;
    D.ResultWord(v1);
    D.ResultWord(43);
    PC := 613;
    D.Enter(8,D.Frame^);
    Exit;
  B613:
    v1 := D.Pool()+81;
    D.ResultWord(v1);
    D.ResultWord(44);
    PC := 619;
    D.Enter(8,D.Frame^);
    Exit;
  B619:
    v1 := D.Pool()+83;
    D.ResultWord(v1);
    D.ResultWord(45);
    PC := 625;
    D.Enter(8,D.Frame^);
    Exit;
  B625:
    v1 := D.Pool()+84;
    D.ResultWord(v1);
    D.ResultWord(46);
    PC := 631;
    D.Enter(8,D.Frame^);
    Exit;
  B631:
    v1 := D.Pool()+85;
    D.ResultWord(v1);
    D.ResultWord(47);
    PC := 637;
    D.Enter(8,D.Frame^);
    Exit;
  B637:
    v1 := D.Pool()+86;
    D.ResultWord(v1);
    D.ResultWord(48);
    PC := 643;
    D.Enter(8,D.Frame^);
    Exit;
  B643:
    v1 := D.Pool()+87;
    D.ResultWord(v1);
    D.ResultWord(49);
    PC := 649;
    D.Enter(8,D.Frame^);
    Exit;
  B649:
    v1 := D.Pool()+89;
    D.ResultWord(v1);
    D.ResultWord(50);
    PC := 655;
    D.Enter(8,D.Frame^);
    Exit;
  B655:
    v1 := D.Pool()+91;
    D.ResultWord(v1);
    D.ResultWord(51);
    PC := 661;
    D.Enter(8,D.Frame^);
    Exit;
  B661:
    v1 := D.Pool()+93;
    D.ResultWord(v1);
    D.ResultWord(52);
    PC := 667;
    D.Enter(8,D.Frame^);
    Exit;
  B667:
    v1 := D.Pool()+95;
    D.ResultWord(v1);
    D.ResultWord(53);
    PC := 673;
    D.Enter(8,D.Frame^);
    Exit;
  B673:
    v1 := D.Pool()+97;
    D.ResultWord(v1);
    D.ResultWord(54);
    PC := 679;
    D.Enter(8,D.Frame^);
    Exit;
  B679:
    v1 := D.Pool()+98;
    D.ResultWord(v1);
    D.ResultWord(55);
    PC := 685;
    D.Enter(8,D.Frame^);
    Exit;
  B685:
    v1 := D.Pool()+100;
    D.ResultWord(v1);
    D.ResultWord(56);
    PC := 691;
    D.Enter(8,D.Frame^);
    Exit;
  B691:
    v1 := D.Pool()+102;
    D.ResultWord(v1);
    D.ResultWord(57);
    PC := 697;
    D.Enter(8,D.Frame^);
    Exit;
  B697:
    v1 := D.Pool()+103;
    D.ResultWord(v1);
    D.ResultWord(58);
    PC := 703;
    D.Enter(8,D.Frame^);
    Exit;
  B703:
    v1 := D.Pool()+105;
    D.ResultWord(v1);
    D.ResultWord(59);
    PC := 709;
    D.Enter(8,D.Frame^);
    Exit;
  B709:
    v1 := D.Pool()+107;
    D.ResultWord(v1);
    D.ResultWord(60);
    PC := 715;
    D.Enter(8,D.Frame^);
    Exit;
  B715:
    v1 := D.Pool()+109;
    D.ResultWord(v1);
    D.ResultWord(61);
    PC := 721;
    D.Enter(8,D.Frame^);
    Exit;
  B721:
    v1 := D.Pool()+111;
    D.ResultWord(v1);
    D.ResultWord(62);
    PC := 727;
    D.Enter(8,D.Frame^);
    Exit;
  B727:
    v1 := D.Pool()+113;
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 733;
    D.Enter(8,D.Frame^);
    Exit;
  B733:
    v1 := D.Pool()+115;
    D.ResultWord(v1);
    D.ResultWord(64);
    PC := 739;
    D.Enter(8,D.Frame^);
    Exit;
  B739:
    v1 := D.Pool()+116;
    D.ResultWord(v1);
    D.ResultWord(65);
    PC := 745;
    D.Enter(8,D.Frame^);
    Exit;
  B745:
    v1 := D.Pool()+118;
    D.ResultWord(v1);
    D.ResultWord(66);
    PC := 751;
    D.Enter(8,D.Frame^);
    Exit;
  B751:
    v1 := D.Pool()+120;
    D.ResultWord(v1);
    D.ResultWord(67);
    PC := 757;
    D.Enter(8,D.Frame^);
    Exit;
  B757:
    v1 := D.Pool()+121;
    D.ResultWord(v1);
    D.ResultWord(68);
    PC := 763;
    D.Enter(8,D.Frame^);
    Exit;
  B763:
    v1 := D.Pool()+123;
    D.ResultWord(v1);
    D.ResultWord(69);
    PC := 769;
    D.Enter(8,D.Frame^);
    Exit;
  B769:
    v1 := D.Pool()+125;
    D.ResultWord(v1);
    D.ResultWord(70);
    PC := 775;
    D.Enter(8,D.Frame^);
    Exit;
  B775:
    v1 := D.Pool()+126;
    D.ResultWord(v1);
    D.ResultWord(71);
    PC := 781;
    D.Enter(8,D.Frame^);
    Exit;
  B781:
    v1 := D.Pool()+128;
    D.ResultWord(v1);
    D.ResultWord(72);
    PC := 787;
    D.Enter(8,D.Frame^);
    Exit;
  B787:
    v1 := D.Pool()+130;
    D.ResultWord(v1);
    D.ResultWord(73);
    PC := 793;
    D.Enter(8,D.Frame^);
    Exit;
  B793:
    v1 := D.Pool()+132;
    D.ResultWord(v1);
    D.ResultWord(74);
    PC := 799;
    D.Enter(8,D.Frame^);
    Exit;
  B799:
    v1 := D.Pool()+134;
    D.ResultWord(v1);
    D.ResultWord(75);
    PC := 805;
    D.Enter(8,D.Frame^);
    Exit;
  B805:
    v1 := D.Pool()+136;
    D.ResultWord(v1);
    D.ResultWord(76);
    PC := 811;
    D.Enter(8,D.Frame^);
    Exit;
  B811:
    v1 := D.Pool()+138;
    D.ResultWord(v1);
    D.ResultWord(77);
    PC := 817;
    D.Enter(8,D.Frame^);
    Exit;
  B817:
    v1 := D.Pool()+140;
    D.ResultWord(v1);
    D.ResultWord(78);
    PC := 823;
    D.Enter(8,D.Frame^);
    Exit;
  B823:
    v1 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(79);
    PC := 829;
    D.Enter(8,D.Frame^);
    Exit;
  B829:
    v1 := D.Pool()+144;
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 835;
    D.Enter(8,D.Frame^);
    Exit;
  B835:
    v1 := D.Pool()+146;
    D.ResultWord(v1);
    D.ResultWord(81);
    PC := 841;
    D.Enter(8,D.Frame^);
    Exit;
  B841:
    v1 := D.Pool()+148;
    D.ResultWord(v1);
    D.ResultWord(82);
    PC := 847;
    D.Enter(8,D.Frame^);
    Exit;
  B847:
    v1 := D.Pool()+150;
    D.ResultWord(v1);
    D.ResultWord(83);
    PC := 853;
    D.Enter(8,D.Frame^);
    Exit;
  B853:
    v1 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(84);
    PC := 859;
    D.Enter(8,D.Frame^);
    Exit;
  B859:
    v1 := D.Pool()+154;
    D.ResultWord(v1);
    D.ResultWord(85);
    PC := 865;
    D.Enter(8,D.Frame^);
    Exit;
  B865:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B866, B876, B882, B883, B889, B895, B900;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      866: goto B866;
      876: goto B876;
      882: goto B882;
      883: goto B883;
      889: goto B889;
      895: goto B895;
      900: goto B900;
    else D.Trap('invalid continuation') end;
  B866:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(883); goto B883 end else begin D.Step(876); goto B876 end;
  B876:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 882;
    D.Invoke(D.Target(6),16);
    Exit;
  B882:
    D.ReturnFrame();
    Exit;
  B883:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 889;
    D.Invoke(D.Target(8),2);
    Exit;
  B889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 895;
    D.Invoke(D.Target(6),16);
    Exit;
  B895:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 900;
    D.Invoke(D.Target(8),3);
    Exit;
  B900:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B901, B908, B914, B920, B928, B934, B936, B943, B949, B955, B963, B968, B974, B977, B979, B984;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      901: goto B901;
      908: goto B908;
      914: goto B914;
      920: goto B920;
      928: goto B928;
      934: goto B934;
      936: goto B936;
      943: goto B943;
      949: goto B949;
      955: goto B955;
      963: goto B963;
      968: goto B968;
      974: goto B974;
      977: goto B977;
      979: goto B979;
      984: goto B984;
    else D.Trap('invalid continuation') end;
  B901:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(984); goto B984 end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(936); goto B936 end else begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(928); goto B928 end else begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(984); goto B984 end;
  B928:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 934;
    D.Invoke(D.Target(6),10);
    Exit;
  B934:
    begin D.Step(984); goto B984 end;
  B936:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(984); goto B984 end else begin D.Step(943); goto B943 end;
  B943:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(979); goto B979 end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(963); goto B963 end else begin D.Step(955); goto B955 end;
  B955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Trunc(RealValue(v2));
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(984); goto B984 end;
  B963:
    D.ResultWord(177);
    PC := 968;
    D.Invoke(D.Target(6),9);
    Exit;
  B968:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 974;
    D.Invoke(D.Target(6),10);
    Exit;
  B974:
    PC := 977;
    D.Invoke(D.Target(6),6);
    Exit;
  B977:
    begin D.Step(984); goto B984 end;
  B979:
    D.ResultWord(63);
    PC := 984;
    D.Invoke(D.Target(4),9);
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B988, B994, B1000, B1008, B1014, B1016, B1023, B1030, B1036, B1042, B1047, B1049, B1054;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      988: goto B988;
      994: goto B994;
      1000: goto B1000;
      1008: goto B1008;
      1014: goto B1014;
      1016: goto B1016;
      1023: goto B1023;
      1030: goto B1030;
      1036: goto B1036;
      1042: goto B1042;
      1047: goto B1047;
      1049: goto B1049;
      1054: goto B1054;
    else D.Trap('invalid continuation') end;
  B988:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1016); goto B1016 end else begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1008); goto B1008 end else begin D.Step(1000); goto B1000 end;
  B1000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := RealBits(v2);
    D.Words[D.Check(Int64(v1)+3)] := v3;
    begin D.Step(1054); goto B1054 end;
  B1008:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1014;
    D.Invoke(D.Target(6),10);
    Exit;
  B1014:
    begin D.Step(1054); goto B1054 end;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1054); goto B1054 end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1054); goto B1054 end else begin D.Step(1030); goto B1030 end;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1049); goto B1049 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(1054); goto B1054 end else begin D.Step(1042); goto B1042 end;
  B1042:
    D.ResultWord(177);
    PC := 1047;
    D.Invoke(D.Target(6),9);
    Exit;
  B1047:
    begin D.Step(1054); goto B1054 end;
  B1049:
    D.ResultWord(63);
    PC := 1054;
    D.Invoke(D.Target(4),9);
    Exit;
  B1054:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1058, B1061;
  var v1, v2: LongInt;
  begin
    case PC of
      1058: goto B1058;
      1061: goto B1061;
    else D.Trap('invalid continuation') end;
  B1058:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1061;
    D.Enter(13,D.Frame^);
    Exit;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1065, B1079, B1082, B1094, B1102, B1105, B1107, B1112, B1118, B1123, B1126, B1128, B1133, B1139, B1144, B1147, B1149, B1154, B1156, B1161, B1165, B1170, B1173, B1175, B1180, B1186, B1191, B1194, B1196, B1201, B1203, B1208;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1065: goto B1065;
      1079: goto B1079;
      1082: goto B1082;
      1094: goto B1094;
      1102: goto B1102;
      1105: goto B1105;
      1107: goto B1107;
      1112: goto B1112;
      1118: goto B1118;
      1123: goto B1123;
      1126: goto B1126;
      1128: goto B1128;
      1133: goto B1133;
      1139: goto B1139;
      1144: goto B1144;
      1147: goto B1147;
      1149: goto B1149;
      1154: goto B1154;
      1156: goto B1156;
      1161: goto B1161;
      1165: goto B1165;
      1170: goto B1170;
      1173: goto B1173;
      1175: goto B1175;
      1180: goto B1180;
      1186: goto B1186;
      1191: goto B1191;
      1194: goto B1194;
      1196: goto B1196;
      1201: goto B1201;
      1203: goto B1203;
      1208: goto B1208;
    else D.Trap('invalid continuation') end;
  B1065:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+156;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    PC := 1079;
    D.Invoke(D.Target(4),1);
    Exit;
  B1079:
    PC := 1082;
    D.Invoke(D.Target(6),13);
    Exit;
  B1082:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v5);
    PC := 1094;
    D.Invoke(D.Target(3),1);
    Exit;
  B1094:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1208); goto B1208 end else begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1105:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1107;
    D.Enter(12,D.Frame^);
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B1112:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1118); goto B1118 end;
  B1118:
    D.ResultWord(63);
    PC := 1123;
    D.Invoke(D.Target(4),9);
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1126); goto B1126 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1128;
    D.Enter(12,D.Frame^);
    Exit;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B1133:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(1147); goto B1147 end else begin D.Step(1139); goto B1139 end;
  B1139:
    D.ResultWord(63);
    PC := 1144;
    D.Invoke(D.Target(4),9);
    Exit;
  B1144:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1147); goto B1147 end;
  B1147:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1149;
    D.Enter(12,D.Frame^);
    Exit;
  B1149:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1156;
    D.Enter(13,D.Frame^);
    Exit;
  B1156:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1173); goto B1173 end else begin D.Step(1165); goto B1165 end;
  B1165:
    D.ResultWord(63);
    PC := 1170;
    D.Invoke(D.Target(4),9);
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1175;
    D.Enter(13,D.Frame^);
    Exit;
  B1175:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B1180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1186); goto B1186 end;
  B1186:
    D.ResultWord(63);
    PC := 1191;
    D.Invoke(D.Target(4),9);
    Exit;
  B1191:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1194); goto B1194 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1196;
    D.Enter(13,D.Frame^);
    Exit;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B1201:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1203;
    D.Enter(14,D.Frame^);
    Exit;
  B1203:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,5);
    D.ReturnFrame();
    Exit;
  B1208:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1210, B1223, B1235, B1237, B1243, B1247, B1255, B1258, B1267, B1269, B1275, B1279, B1280, B1284;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1210: goto B1210;
      1223: goto B1223;
      1235: goto B1235;
      1237: goto B1237;
      1243: goto B1243;
      1247: goto B1247;
      1255: goto B1255;
      1258: goto B1258;
      1267: goto B1267;
      1269: goto B1269;
      1275: goto B1275;
      1279: goto B1279;
      1280: goto B1280;
      1284: goto B1284;
    else D.Trap('invalid continuation') end;
  B1210:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := v4;
    PC := 1223;
    D.Invoke(D.Target(4),1);
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v2)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 1235;
    D.Invoke(D.Target(3),5);
    Exit;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1237;
    D.Enter(13,D.Frame^);
    Exit;
  B1237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1247); goto B1247 end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1247;
    D.Invoke(D.Target(7),14);
    Exit;
  B1247:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1280); goto B1280 end else begin D.Step(1255); goto B1255 end;
  B1255:
    PC := 1258;
    D.Invoke(D.Target(4),1);
    Exit;
  B1258:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 1267;
    D.Invoke(D.Target(3),5);
    Exit;
  B1267:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1269;
    D.Enter(13,D.Frame^);
    Exit;
  B1269:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1275); goto B1275 end;
  B1275:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1279;
    D.Invoke(D.Target(7),14);
    Exit;
  B1279:
    D.ReturnFrame();
    Exit;
  B1280:
    D.ResultWord(0);
    PC := 1284;
    D.Invoke(D.Target(6),40);
    Exit;
  B1284:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1285, B1299, B1302, B1319, B1322, B1326, B1332, B1336, B1343, B1349, B1354, B1357, B1363, B1369, B1374, B1381, B1382, B1387, B1398, B1402, B1407, B1413, B1417, B1423, B1428, B1432, B1437, B1440, B1445, B1449, B1455, B1459, B1463, B1468, B1474, B1478, B1483, B1486, B1489, B1492, B1496, B1497, B1501, B1507, B1513, B1517, B1523, B1529, B1533, B1539, B1545, B1549, B1555, B1561, B1565, B1570, B1571, B1575, B1581, B1586, B1592, B1596, B1602, B1608, B1612, B1615, B1622, B1626, B1632, B1638, B1642, B1647, B1653, B1658, B1664, B1670, B1674, B1679, B1685, B1690, B1695, B1698, B1704, B1708, B1709, B1713, B1714, B1720, B1724, B1725, B1729, B1730, B1733, B1740, B1744, B1750;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1285: goto B1285;
      1299: goto B1299;
      1302: goto B1302;
      1319: goto B1319;
      1322: goto B1322;
      1326: goto B1326;
      1332: goto B1332;
      1336: goto B1336;
      1343: goto B1343;
      1349: goto B1349;
      1354: goto B1354;
      1357: goto B1357;
      1363: goto B1363;
      1369: goto B1369;
      1374: goto B1374;
      1381: goto B1381;
      1382: goto B1382;
      1387: goto B1387;
      1398: goto B1398;
      1402: goto B1402;
      1407: goto B1407;
      1413: goto B1413;
      1417: goto B1417;
      1423: goto B1423;
      1428: goto B1428;
      1432: goto B1432;
      1437: goto B1437;
      1440: goto B1440;
      1445: goto B1445;
      1449: goto B1449;
      1455: goto B1455;
      1459: goto B1459;
      1463: goto B1463;
      1468: goto B1468;
      1474: goto B1474;
      1478: goto B1478;
      1483: goto B1483;
      1486: goto B1486;
      1489: goto B1489;
      1492: goto B1492;
      1496: goto B1496;
      1497: goto B1497;
      1501: goto B1501;
      1507: goto B1507;
      1513: goto B1513;
      1517: goto B1517;
      1523: goto B1523;
      1529: goto B1529;
      1533: goto B1533;
      1539: goto B1539;
      1545: goto B1545;
      1549: goto B1549;
      1555: goto B1555;
      1561: goto B1561;
      1565: goto B1565;
      1570: goto B1570;
      1571: goto B1571;
      1575: goto B1575;
      1581: goto B1581;
      1586: goto B1586;
      1592: goto B1592;
      1596: goto B1596;
      1602: goto B1602;
      1608: goto B1608;
      1612: goto B1612;
      1615: goto B1615;
      1622: goto B1622;
      1626: goto B1626;
      1632: goto B1632;
      1638: goto B1638;
      1642: goto B1642;
      1647: goto B1647;
      1653: goto B1653;
      1658: goto B1658;
      1664: goto B1664;
      1670: goto B1670;
      1674: goto B1674;
      1679: goto B1679;
      1685: goto B1685;
      1690: goto B1690;
      1695: goto B1695;
      1698: goto B1698;
      1704: goto B1704;
      1708: goto B1708;
      1709: goto B1709;
      1713: goto B1713;
      1714: goto B1714;
      1720: goto B1720;
      1724: goto B1724;
      1725: goto B1725;
      1729: goto B1729;
      1730: goto B1730;
      1733: goto B1733;
      1740: goto B1740;
      1744: goto B1744;
      1750: goto B1750;
    else D.Trap('invalid continuation') end;
  B1285:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+163;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    PC := 1299;
    D.Invoke(D.Target(4),1);
    Exit;
  B1299:
    PC := 1302;
    D.Invoke(D.Target(6),13);
    Exit;
  B1302:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) - (9));
    v7 := Ord((v6>=0) and (v6<=11));
    D.ResultWord(v6);
    if v7=0 then begin PC := 2283; Exit end else begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1322:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1326;
    D.Invoke(D.Target(3),4);
    Exit;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1336); goto B1336 end else begin D.Step(1332); goto B1332 end;
  B1332:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1336;
    D.Invoke(D.Target(7),14);
    Exit;
  B1336:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.ResultWord(0);
    PC := 1343;
    D.Invoke(D.Target(6),36);
    Exit;
  B1343:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1349;
    D.Invoke(D.Target(6),33);
    Exit;
  B1349:
    D.ResultWord(64);
    PC := 1354;
    D.Invoke(D.Target(6),9);
    Exit;
  B1354:
    PC := 1357;
    D.Invoke(D.Target(6),6);
    Exit;
  B1357:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1374); goto B1374 end else begin D.Step(1363); goto B1363 end;
  B1363:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1369;
    D.Invoke(D.Target(6),33);
    Exit;
  B1369:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 1374;
    D.Invoke(D.Target(6),39);
    Exit;
  B1374:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    PC := 1381;
    D.Invoke(D.Target(8),5);
    Exit;
  B1381:
    D.ReturnFrame();
    Exit;
  B1382:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 1387;
    D.Invoke(D.Target(8),4);
    Exit;
  B1387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := 5;
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 1398;
    D.Invoke(D.Target(6),38);
    Exit;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1402;
    D.Invoke(D.Target(6),32);
    Exit;
  B1402:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 1407;
    D.Invoke(D.Target(6),38);
    Exit;
  B1407:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1413;
    D.Invoke(D.Target(6),32);
    Exit;
  B1413:
    D.ResultWord(1);
    PC := 1417;
    D.Invoke(D.Target(6),40);
    Exit;
  B1417:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1423;
    D.Invoke(D.Target(6),32);
    Exit;
  B1423:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 1428;
    D.Invoke(D.Target(6),38);
    Exit;
  B1428:
    D.ResultWord(1);
    PC := 1432;
    D.Invoke(D.Target(6),40);
    Exit;
  B1432:
    D.ResultWord(136);
    PC := 1437;
    D.Invoke(D.Target(6),9);
    Exit;
  B1437:
    PC := 1440;
    D.Invoke(D.Target(6),6);
    Exit;
  B1440:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 1445;
    D.Invoke(D.Target(6),39);
    Exit;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1449;
    D.Invoke(D.Target(6),33);
    Exit;
  B1449:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1455;
    D.Invoke(D.Target(6),33);
    Exit;
  B1455:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1459;
    D.Invoke(D.Target(3),1);
    Exit;
  B1459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1468); goto B1468 end else begin D.Step(1463); goto B1463 end;
  B1463:
    D.ResultWord(63);
    PC := 1468;
    D.Invoke(D.Target(4),9);
    Exit;
  B1468:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1478); goto B1478 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1478;
    D.Invoke(D.Target(7),14);
    Exit;
  B1478:
    D.ResultWord(80);
    PC := 1483;
    D.Invoke(D.Target(6),9);
    Exit;
  B1483:
    PC := 1486;
    D.Invoke(D.Target(6),6);
    Exit;
  B1486:
    PC := 1489;
    D.Invoke(D.Target(6),6);
    Exit;
  B1489:
    PC := 1492;
    D.Invoke(D.Target(6),6);
    Exit;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 1496;
    D.Invoke(D.Target(6),34);
    Exit;
  B1496:
    D.ReturnFrame();
    Exit;
  B1497:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1501;
    D.Invoke(D.Target(3),1);
    Exit;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1507); goto B1507 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1517); goto B1517 end else begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1517;
    D.Invoke(D.Target(7),14);
    Exit;
  B1517:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 1523;
    D.Invoke(D.Target(6),10);
    Exit;
  B1523:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1529;
    D.Invoke(D.Target(6),10);
    Exit;
  B1529:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1565); goto B1565 end else begin D.Step(1539); goto B1539 end;
  B1539:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1549); goto B1549 end else begin D.Step(1545); goto B1545 end;
  B1545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1549;
    D.Invoke(D.Target(7),14);
    Exit;
  B1549:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 1555;
    D.Invoke(D.Target(6),10);
    Exit;
  B1555:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1561;
    D.Invoke(D.Target(6),10);
    Exit;
  B1561:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B1565:
    D.ResultWord(63);
    PC := 1570;
    D.Invoke(D.Target(4),9);
    Exit;
  B1570:
    D.ReturnFrame();
    Exit;
  B1571:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1575;
    D.Invoke(D.Target(3),1);
    Exit;
  B1575:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(1586); goto B1586 end else begin D.Step(1581); goto B1581 end;
  B1581:
    D.ResultWord(63);
    PC := 1586;
    D.Invoke(D.Target(4),9);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1596); goto B1596 end else begin D.Step(1592); goto B1592 end;
  B1592:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1596;
    D.Invoke(D.Target(7),14);
    Exit;
  B1596:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 1602;
    D.Invoke(D.Target(6),10);
    Exit;
  B1602:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1608;
    D.Invoke(D.Target(6),10);
    Exit;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1622); goto B1622 end else begin D.Step(1615); goto B1615 end;
  B1615:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1622;
    D.Invoke(D.Target(6),15);
    Exit;
  B1622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1626;
    D.Invoke(D.Target(3),1);
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1658); goto B1658 end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1642); goto B1642 end else begin D.Step(1638); goto B1638 end;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1642;
    D.Invoke(D.Target(7),14);
    Exit;
  B1642:
    D.ResultWord(2);
    D.ResultWord(11);
    PC := 1647;
    D.Invoke(D.Target(6),41);
    Exit;
  B1647:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1653;
    D.Invoke(D.Target(6),10);
    Exit;
  B1653:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1695); goto B1695 end;
  B1658:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1690); goto B1690 end else begin D.Step(1664); goto B1664 end;
  B1664:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1674); goto B1674 end else begin D.Step(1670); goto B1670 end;
  B1670:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1674;
    D.Invoke(D.Target(7),14);
    Exit;
  B1674:
    D.ResultWord(2);
    D.ResultWord(11);
    PC := 1679;
    D.Invoke(D.Target(6),41);
    Exit;
  B1679:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1685;
    D.Invoke(D.Target(6),10);
    Exit;
  B1685:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1695); goto B1695 end;
  B1690:
    D.ResultWord(63);
    PC := 1695;
    D.Invoke(D.Target(4),9);
    Exit;
  B1695:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1714); goto B1714 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1709); goto B1709 end else begin D.Step(1704); goto B1704 end;
  B1704:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1708;
    D.Enter(11,D.Frame^);
    Exit;
  B1708:
    D.ReturnFrame();
    Exit;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1713;
    D.Enter(11,D.Frame^);
    Exit;
  B1713:
    D.ReturnFrame();
    Exit;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1725); goto B1725 end else begin D.Step(1720); goto B1720 end;
  B1720:
    D.ResultWord(1);
    PC := 1724;
    D.Invoke(D.Target(6),14);
    Exit;
  B1724:
    D.ReturnFrame();
    Exit;
  B1725:
    D.ResultWord(1);
    PC := 1729;
    D.Invoke(D.Target(6),14);
    Exit;
  B1729:
    D.ReturnFrame();
    Exit;
  B1730:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1740); goto B1740 end else begin D.Step(1733); goto B1733 end;
  B1733:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1740;
    D.Invoke(D.Target(6),15);
    Exit;
  B1740:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1744;
    D.Invoke(D.Target(3),1);
    Exit;
  B1744:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin PC := 1755; Exit end else begin D.Step(1750); goto B1750 end;
  B1750:
    D.ResultWord(63);
    PC := 1755;
    D.Invoke(D.Target(4),9);
    Exit;
  end;
  procedure Routine17_1;
  label B1755, B1761, B1765, B1770, B1776, B1782, B1786, B1787, B1791, B1792, B1795, B1802, B1806, B1812, B1818, B1822, B1827, B1832, B1838, B1844, B1848, B1853, B1858, B1863, B1866, B1870, B1871, B1875, B1876, B1879, B1886, B1890, B1896, B1902, B1906, B1911, B1916, B1921, B1924, B1928, B1929, B1933, B1934, B1938, B1942, B1947, B1950, B1956, B1966, B1971, B1975, B1979, B1984, B1990, B2000, B2005, B2009, B2015, B2021, B2031, B2036, B2040, B2046, B2052, B2062, B2067, B2071, B2077, B2080, B2086, B2093, B2097, B2099, B2105, B2111, B2115, B2118, B2121, B2128, B2132, B2138, B2143, B2145, B2151, B2155, B2161, B2167, B2171, B2172, B2176, B2177, B2182, B2183, B2187, B2193, B2198;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1755: goto B1755;
      1761: goto B1761;
      1765: goto B1765;
      1770: goto B1770;
      1776: goto B1776;
      1782: goto B1782;
      1786: goto B1786;
      1787: goto B1787;
      1791: goto B1791;
      1792: goto B1792;
      1795: goto B1795;
      1802: goto B1802;
      1806: goto B1806;
      1812: goto B1812;
      1818: goto B1818;
      1822: goto B1822;
      1827: goto B1827;
      1832: goto B1832;
      1838: goto B1838;
      1844: goto B1844;
      1848: goto B1848;
      1853: goto B1853;
      1858: goto B1858;
      1863: goto B1863;
      1866: goto B1866;
      1870: goto B1870;
      1871: goto B1871;
      1875: goto B1875;
      1876: goto B1876;
      1879: goto B1879;
      1886: goto B1886;
      1890: goto B1890;
      1896: goto B1896;
      1902: goto B1902;
      1906: goto B1906;
      1911: goto B1911;
      1916: goto B1916;
      1921: goto B1921;
      1924: goto B1924;
      1928: goto B1928;
      1929: goto B1929;
      1933: goto B1933;
      1934: goto B1934;
      1938: goto B1938;
      1942: goto B1942;
      1947: goto B1947;
      1950: goto B1950;
      1956: goto B1956;
      1966: goto B1966;
      1971: goto B1971;
      1975: goto B1975;
      1979: goto B1979;
      1984: goto B1984;
      1990: goto B1990;
      2000: goto B2000;
      2005: goto B2005;
      2009: goto B2009;
      2015: goto B2015;
      2021: goto B2021;
      2031: goto B2031;
      2036: goto B2036;
      2040: goto B2040;
      2046: goto B2046;
      2052: goto B2052;
      2062: goto B2062;
      2067: goto B2067;
      2071: goto B2071;
      2077: goto B2077;
      2080: goto B2080;
      2086: goto B2086;
      2093: goto B2093;
      2097: goto B2097;
      2099: goto B2099;
      2105: goto B2105;
      2111: goto B2111;
      2115: goto B2115;
      2118: goto B2118;
      2121: goto B2121;
      2128: goto B2128;
      2132: goto B2132;
      2138: goto B2138;
      2143: goto B2143;
      2145: goto B2145;
      2151: goto B2151;
      2155: goto B2155;
      2161: goto B2161;
      2167: goto B2167;
      2171: goto B2171;
      2172: goto B2172;
      2176: goto B2176;
      2177: goto B2177;
      2182: goto B2182;
      2183: goto B2183;
      2187: goto B2187;
      2193: goto B2193;
      2198: goto B2198;
    else D.Trap('invalid continuation') end;
  B1755:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1765); goto B1765 end else begin D.Step(1761); goto B1761 end;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1765;
    D.Invoke(D.Target(7),14);
    Exit;
  B1765:
    D.ResultWord(2);
    D.ResultWord(11);
    PC := 1770;
    D.Invoke(D.Target(6),41);
    Exit;
  B1770:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 1776;
    D.Invoke(D.Target(6),10);
    Exit;
  B1776:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=0 then begin D.Step(1787); goto B1787 end else begin D.Step(1782); goto B1782 end;
  B1782:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1786;
    D.Enter(11,D.Frame^);
    Exit;
  B1786:
    D.ReturnFrame();
    Exit;
  B1787:
    D.ResultWord(1);
    PC := 1791;
    D.Invoke(D.Target(6),14);
    Exit;
  B1791:
    D.ReturnFrame();
    Exit;
  B1792:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1802); goto B1802 end else begin D.Step(1795); goto B1795 end;
  B1795:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1802;
    D.Invoke(D.Target(6),15);
    Exit;
  B1802:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1806;
    D.Invoke(D.Target(3),1);
    Exit;
  B1806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1832); goto B1832 end else begin D.Step(1812); goto B1812 end;
  B1812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1822); goto B1822 end else begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1822;
    D.Invoke(D.Target(7),14);
    Exit;
  B1822:
    D.ResultWord(2);
    D.ResultWord(11);
    PC := 1827;
    D.Invoke(D.Target(6),41);
    Exit;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1863); goto B1863 end;
  B1832:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1858); goto B1858 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1848;
    D.Invoke(D.Target(7),14);
    Exit;
  B1848:
    D.ResultWord(2);
    D.ResultWord(11);
    PC := 1853;
    D.Invoke(D.Target(6),41);
    Exit;
  B1853:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1863); goto B1863 end;
  B1858:
    D.ResultWord(63);
    PC := 1863;
    D.Invoke(D.Target(4),9);
    Exit;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1871); goto B1871 end else begin D.Step(1866); goto B1866 end;
  B1866:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1870;
    D.Enter(11,D.Frame^);
    Exit;
  B1870:
    D.ReturnFrame();
    Exit;
  B1871:
    D.ResultWord(1);
    PC := 1875;
    D.Invoke(D.Target(6),14);
    Exit;
  B1875:
    D.ReturnFrame();
    Exit;
  B1876:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1886); goto B1886 end else begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1886;
    D.Invoke(D.Target(6),15);
    Exit;
  B1886:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1890;
    D.Invoke(D.Target(3),1);
    Exit;
  B1890:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1916); goto B1916 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1906); goto B1906 end else begin D.Step(1902); goto B1902 end;
  B1902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1906;
    D.Invoke(D.Target(7),14);
    Exit;
  B1906:
    D.ResultWord(2);
    D.ResultWord(11);
    PC := 1911;
    D.Invoke(D.Target(6),41);
    Exit;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1921); goto B1921 end;
  B1916:
    D.ResultWord(63);
    PC := 1921;
    D.Invoke(D.Target(4),9);
    Exit;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(1929); goto B1929 end else begin D.Step(1924); goto B1924 end;
  B1924:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1928;
    D.Enter(11,D.Frame^);
    Exit;
  B1928:
    D.ReturnFrame();
    Exit;
  B1929:
    D.ResultWord(1);
    PC := 1933;
    D.Invoke(D.Target(6),14);
    Exit;
  B1933:
    D.ReturnFrame();
    Exit;
  B1934:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1938;
    D.Invoke(D.Target(3),1);
    Exit;
  B1938:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1950); goto B1950 end else begin D.Step(1942); goto B1942 end;
  B1942:
    D.ResultWord(63);
    PC := 1947;
    D.Invoke(D.Target(4),9);
    Exit;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(1950); goto B1950 end;
  B1950:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1966); goto B1966 end else begin D.Step(1956); goto B1956 end;
  B1956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Abs(v4);
    D.Words[D.Check(Int64(v2)+3)] := v5;
    begin D.Step(1971); goto B1971 end;
  B1966:
    D.ResultWord(166);
    PC := 1971;
    D.Invoke(D.Target(6),9);
    Exit;
  B1971:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1975:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1979;
    D.Invoke(D.Target(3),1);
    Exit;
  B1979:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2009); goto B2009 end else begin D.Step(1984); goto B1984 end;
  B1984:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2000); goto B2000 end else begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Abs(v4);
    D.Words[D.Check(Int64(v2)+3)] := v5;
    begin D.Step(2005); goto B2005 end;
  B2000:
    D.ResultWord(166);
    PC := 2005;
    D.Invoke(D.Target(6),9);
    Exit;
  B2005:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2009:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2040); goto B2040 end else begin D.Step(2015); goto B2015 end;
  B2015:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2031); goto B2031 end else begin D.Step(2021); goto B2021 end;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := RealBits(Abs(RealValue(v4)));
    D.Words[D.Check(Int64(v2)+3)] := v5;
    begin D.Step(2036); goto B2036 end;
  B2031:
    D.ResultWord(157);
    PC := 2036;
    D.Invoke(D.Target(6),9);
    Exit;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2040:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2071); goto B2071 end else begin D.Step(2046); goto B2046 end;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2052); goto B2052 end;
  B2052:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := RealBits(Abs(RealValue(v4)));
    D.Words[D.Check(Int64(v2)+3)] := v5;
    begin D.Step(2067); goto B2067 end;
  B2062:
    D.ResultWord(157);
    PC := 2067;
    D.Invoke(D.Target(6),9);
    Exit;
  B2067:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B2071:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(2177); goto B2177 end else begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2145); goto B2145 end else begin D.Step(2080); goto B2080 end;
  B2080:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2099); goto B2099 end else begin D.Step(2086); goto B2086 end;
  B2086:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2093;
    D.Invoke(D.Target(6),15);
    Exit;
  B2093:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2097;
    D.Invoke(D.Target(7),14);
    Exit;
  B2097:
    begin D.Step(2155); goto B2155 end;
  B2099:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2105;
    D.Invoke(D.Target(8),2);
    Exit;
  B2105:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2111;
    D.Invoke(D.Target(6),32);
    Exit;
  B2111:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2115;
    D.Invoke(D.Target(6),32);
    Exit;
  B2115:
    PC := 2118;
    D.Invoke(D.Target(6),6);
    Exit;
  B2118:
    PC := 2121;
    D.Invoke(D.Target(6),6);
    Exit;
  B2121:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2128;
    D.Invoke(D.Target(6),15);
    Exit;
  B2128:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2132;
    D.Invoke(D.Target(6),33);
    Exit;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 2138;
    D.Invoke(D.Target(6),33);
    Exit;
  B2138:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2143;
    D.Invoke(D.Target(8),3);
    Exit;
  B2143:
    begin D.Step(2155); goto B2155 end;
  B2145:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2155); goto B2155 end else begin D.Step(2151); goto B2151 end;
  B2151:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2155;
    D.Invoke(D.Target(7),14);
    Exit;
  B2155:
    D.ResultWord(2);
    D.ResultWord(26);
    PC := 2161;
    D.Invoke(D.Target(6),41);
    Exit;
  B2161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=0 then begin D.Step(2172); goto B2172 end else begin D.Step(2167); goto B2167 end;
  B2167:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2171;
    D.Enter(11,D.Frame^);
    Exit;
  B2171:
    D.ReturnFrame();
    Exit;
  B2172:
    D.ResultWord(1);
    PC := 2176;
    D.Invoke(D.Target(6),14);
    Exit;
  B2176:
    D.ReturnFrame();
    Exit;
  B2177:
    D.ResultWord(63);
    PC := 2182;
    D.Invoke(D.Target(4),9);
    Exit;
  B2182:
    D.ReturnFrame();
    Exit;
  B2183:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2187;
    D.Invoke(D.Target(3),1);
    Exit;
  B2187:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2198); goto B2198 end else begin D.Step(2193); goto B2193 end;
  B2193:
    D.ResultWord(63);
    PC := 2198;
    D.Invoke(D.Target(4),9);
    Exit;
  B2198:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin PC := 2214; Exit end else begin PC := 2204; Exit end;
  end;
  procedure Routine17_2;
  label B2204, B2214, B2219, B2223, B2226, B2233, B2237, B2243, B2248, B2251, B2257, B2261, B2267, B2273, B2277, B2278, B2282, B2283;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2204: goto B2204;
      2214: goto B2214;
      2219: goto B2219;
      2223: goto B2223;
      2226: goto B2226;
      2233: goto B2233;
      2237: goto B2237;
      2243: goto B2243;
      2248: goto B2248;
      2251: goto B2251;
      2257: goto B2257;
      2261: goto B2261;
      2267: goto B2267;
      2273: goto B2273;
      2277: goto B2277;
      2278: goto B2278;
      2282: goto B2282;
      2283: goto B2283;
    else D.Trap('invalid continuation') end;
  B2204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := RealBits(Abs(RealValue(v4)));
    D.Words[D.Check(Int64(v2)+3)] := v5;
    begin D.Step(2219); goto B2219 end;
  B2214:
    D.ResultWord(157);
    PC := 2219;
    D.Invoke(D.Target(6),9);
    Exit;
  B2219:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B2223:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2233); goto B2233 end else begin D.Step(2226); goto B2226 end;
  B2226:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2233;
    D.Invoke(D.Target(6),15);
    Exit;
  B2233:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2237;
    D.Invoke(D.Target(3),1);
    Exit;
  B2237:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(2251); goto B2251 end else begin D.Step(2243); goto B2243 end;
  B2243:
    D.ResultWord(63);
    PC := 2248;
    D.Invoke(D.Target(4),9);
    Exit;
  B2248:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(2251); goto B2251 end;
  B2251:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2261); goto B2261 end else begin D.Step(2257); goto B2257 end;
  B2257:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2261;
    D.Invoke(D.Target(7),14);
    Exit;
  B2261:
    D.ResultWord(2);
    D.ResultWord(26);
    PC := 2267;
    D.Invoke(D.Target(6),41);
    Exit;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    if v2=0 then begin D.Step(2278); goto B2278 end else begin D.Step(2273); goto B2273 end;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2277;
    D.Enter(11,D.Frame^);
    Exit;
  B2277:
    D.ReturnFrame();
    Exit;
  B2278:
    D.ResultWord(1);
    PC := 2282;
    D.Invoke(D.Target(6),14);
    Exit;
  B2282:
    D.ReturnFrame();
    Exit;
  B2283:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2285, B2299, B2302, B2316, B2320, B2328, B2333, B2339, B2343, B2346, B2356, B2363, B2367, B2372, B2378, B2382, B2387, B2390, B2391, B2394, B2400, B2407, B2411, B2414, B2421, B2425, B2430, B2436, B2449, B2455, B2468, B2473, B2476, B2479, B2486, B2490, B2498, B2503, B2509, B2513, B2516, B2531, B2534, B2540, B2545, B2555, B2561, B2566, B2576, B2580, B2585, B2595, B2600, B2610, B2616, B2626, B2632, B2642, B2647, B2657, B2663, B2668, B2678, B2682, B2687, B2697, B2702, B2712, B2718, B2728, B2734, B2744, B2749, B2759, B2765, B2770, B2780, B2786, B2791, B2801, B2802, B2806, B2812, B2816, B2822, B2827, B2832, B2835, B2841, B2845, B2846, B2850, B2851, B2857, B2861, B2862;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2285: goto B2285;
      2299: goto B2299;
      2302: goto B2302;
      2316: goto B2316;
      2320: goto B2320;
      2328: goto B2328;
      2333: goto B2333;
      2339: goto B2339;
      2343: goto B2343;
      2346: goto B2346;
      2356: goto B2356;
      2363: goto B2363;
      2367: goto B2367;
      2372: goto B2372;
      2378: goto B2378;
      2382: goto B2382;
      2387: goto B2387;
      2390: goto B2390;
      2391: goto B2391;
      2394: goto B2394;
      2400: goto B2400;
      2407: goto B2407;
      2411: goto B2411;
      2414: goto B2414;
      2421: goto B2421;
      2425: goto B2425;
      2430: goto B2430;
      2436: goto B2436;
      2449: goto B2449;
      2455: goto B2455;
      2468: goto B2468;
      2473: goto B2473;
      2476: goto B2476;
      2479: goto B2479;
      2486: goto B2486;
      2490: goto B2490;
      2498: goto B2498;
      2503: goto B2503;
      2509: goto B2509;
      2513: goto B2513;
      2516: goto B2516;
      2531: goto B2531;
      2534: goto B2534;
      2540: goto B2540;
      2545: goto B2545;
      2555: goto B2555;
      2561: goto B2561;
      2566: goto B2566;
      2576: goto B2576;
      2580: goto B2580;
      2585: goto B2585;
      2595: goto B2595;
      2600: goto B2600;
      2610: goto B2610;
      2616: goto B2616;
      2626: goto B2626;
      2632: goto B2632;
      2642: goto B2642;
      2647: goto B2647;
      2657: goto B2657;
      2663: goto B2663;
      2668: goto B2668;
      2678: goto B2678;
      2682: goto B2682;
      2687: goto B2687;
      2697: goto B2697;
      2702: goto B2702;
      2712: goto B2712;
      2718: goto B2718;
      2728: goto B2728;
      2734: goto B2734;
      2744: goto B2744;
      2749: goto B2749;
      2759: goto B2759;
      2765: goto B2765;
      2770: goto B2770;
      2780: goto B2780;
      2786: goto B2786;
      2791: goto B2791;
      2801: goto B2801;
      2802: goto B2802;
      2806: goto B2806;
      2812: goto B2812;
      2816: goto B2816;
      2822: goto B2822;
      2827: goto B2827;
      2832: goto B2832;
      2835: goto B2835;
      2841: goto B2841;
      2845: goto B2845;
      2846: goto B2846;
      2850: goto B2850;
      2851: goto B2851;
      2857: goto B2857;
      2861: goto B2861;
      2862: goto B2862;
    else D.Trap('invalid continuation') end;
  B2285:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+175;
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    PC := 2299;
    D.Invoke(D.Target(4),1);
    Exit;
  B2299:
    PC := 2302;
    D.Invoke(D.Target(6),13);
    Exit;
  B2302:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 = 21);
    if v6=0 then begin D.Step(2476); goto B2476 end else begin D.Step(2316); goto B2316 end;
  B2316:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2320;
    D.Invoke(D.Target(3),5);
    Exit;
  B2320:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(2333); goto B2333 end else begin D.Step(2328); goto B2328 end;
  B2328:
    D.ResultWord(46);
    PC := 2333;
    D.Invoke(D.Target(4),10);
    Exit;
  B2333:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2343); goto B2343 end else begin D.Step(2339); goto B2339 end;
  B2339:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2343;
    D.Invoke(D.Target(7),14);
    Exit;
  B2343:
    PC := 2346;
    D.Invoke(D.Target(4),1);
    Exit;
  B2346:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(2391); goto B2391 end else begin D.Step(2356); goto B2356 end;
  B2356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    PC := 2363;
    D.Invoke(D.Target(3),5);
    Exit;
  B2363:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2372); goto B2372 end else begin D.Step(2367); goto B2367 end;
  B2367:
    D.ResultWord(63);
    PC := 2372;
    D.Invoke(D.Target(4),9);
    Exit;
  B2372:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2382); goto B2382 end else begin D.Step(2378); goto B2378 end;
  B2378:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2382;
    D.Invoke(D.Target(7),14);
    Exit;
  B2382:
    D.ResultWord(175);
    PC := 2387;
    D.Invoke(D.Target(6),9);
    Exit;
  B2387:
    PC := 2390;
    D.Invoke(D.Target(6),6);
    Exit;
  B2390:
    D.ReturnFrame();
    Exit;
  B2391:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2394); goto B2394 end;
  B2394:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2400;
    D.Invoke(D.Target(8),2);
    Exit;
  B2400:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2425); goto B2425 end else begin D.Step(2407); goto B2407 end;
  B2407:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2411;
    D.Invoke(D.Target(6),32);
    Exit;
  B2411:
    PC := 2414;
    D.Invoke(D.Target(6),6);
    Exit;
  B2414:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2421;
    D.Invoke(D.Target(6),15);
    Exit;
  B2421:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2425;
    D.Invoke(D.Target(6),33);
    Exit;
  B2425:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 2430;
    D.Invoke(D.Target(8),3);
    Exit;
  B2430:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2449); goto B2449 end else begin D.Step(2436); goto B2436 end;
  B2436:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 50;
    begin D.Step(2802); goto B2802 end;
  B2449:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2468); goto B2468 end else begin D.Step(2455); goto B2455 end;
  B2455:
    D.Words[D.Check(D.Frame^+11)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>7) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.Words[D.Check(D.Frame^+12)] := 50;
    begin D.Step(2802); goto B2802 end;
  B2468:
    D.ResultWord(63);
    PC := 2473;
    D.Invoke(D.Target(4),9);
    Exit;
  B2473:
    begin D.Step(2802); goto B2802 end;
  B2476:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2486); goto B2486 end else begin D.Step(2479); goto B2479 end;
  B2479:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2486;
    D.Invoke(D.Target(6),15);
    Exit;
  B2486:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2490;
    D.Invoke(D.Target(3),5);
    Exit;
  B2490:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(2503); goto B2503 end else begin D.Step(2498); goto B2498 end;
  B2498:
    D.ResultWord(46);
    PC := 2503;
    D.Invoke(D.Target(4),10);
    Exit;
  B2503:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2513); goto B2513 end else begin D.Step(2509); goto B2509 end;
  B2509:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2513;
    D.Invoke(D.Target(7),14);
    Exit;
  B2513:
    PC := 2516;
    D.Invoke(D.Target(4),1);
    Exit;
  B2516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (22));
    v5 := Ord((v4>=0) and (v4<=8));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(2801); goto B2801 end else begin D.Step(2531); goto B2531 end;
  B2531:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2534:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(2545); goto B2545 end else begin D.Step(2540); goto B2540 end;
  B2540:
    D.ResultWord(63);
    PC := 2545;
    D.Invoke(D.Target(4),9);
    Exit;
  B2545:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 50;
    begin D.Step(2802); goto B2802 end;
  B2555:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2566); goto B2566 end else begin D.Step(2561); goto B2561 end;
  B2561:
    D.ResultWord(63);
    PC := 2566;
    D.Invoke(D.Target(4),9);
    Exit;
  B2566:
    D.Words[D.Check(D.Frame^+11)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+12)] := 50;
    begin D.Step(2802); goto B2802 end;
  B2576:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2585); goto B2585 end else begin D.Step(2580); goto B2580 end;
  B2580:
    D.ResultWord(63);
    PC := 2585;
    D.Invoke(D.Target(4),9);
    Exit;
  B2585:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 51;
    begin D.Step(2802); goto B2802 end;
  B2595:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2610); goto B2610 end else begin D.Step(2600); goto B2600 end;
  B2600:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 51;
    begin D.Step(2802); goto B2802 end;
  B2610:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2626); goto B2626 end else begin D.Step(2616); goto B2616 end;
  B2616:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 52;
    begin D.Step(2802); goto B2802 end;
  B2626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2642); goto B2642 end else begin D.Step(2632); goto B2632 end;
  B2632:
    D.Words[D.Check(D.Frame^+11)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+12)] := 52;
    begin D.Step(2802); goto B2802 end;
  B2642:
    D.ResultWord(63);
    PC := 2647;
    D.Invoke(D.Target(4),9);
    Exit;
  B2647:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 51;
    begin D.Step(2802); goto B2802 end;
  B2657:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2663); goto B2663 end;
  B2663:
    D.ResultWord(63);
    PC := 2668;
    D.Invoke(D.Target(4),9);
    Exit;
  B2668:
    D.Words[D.Check(D.Frame^+11)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+12)] := 52;
    begin D.Step(2802); goto B2802 end;
  B2678:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(2687); goto B2687 end else begin D.Step(2682); goto B2682 end;
  B2682:
    D.ResultWord(63);
    PC := 2687;
    D.Invoke(D.Target(4),9);
    Exit;
  B2687:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 49;
    begin D.Step(2802); goto B2802 end;
  B2697:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2712); goto B2712 end else begin D.Step(2702); goto B2702 end;
  B2702:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 49;
    begin D.Step(2802); goto B2802 end;
  B2712:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2728); goto B2728 end else begin D.Step(2718); goto B2718 end;
  B2718:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 48;
    begin D.Step(2802); goto B2802 end;
  B2728:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2744); goto B2744 end else begin D.Step(2734); goto B2734 end;
  B2734:
    D.Words[D.Check(D.Frame^+11)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+12)] := 48;
    begin D.Step(2802); goto B2802 end;
  B2744:
    D.ResultWord(63);
    PC := 2749;
    D.Invoke(D.Target(4),9);
    Exit;
  B2749:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 49;
    begin D.Step(2802); goto B2802 end;
  B2759:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(2770); goto B2770 end else begin D.Step(2765); goto B2765 end;
  B2765:
    D.ResultWord(63);
    PC := 2770;
    D.Invoke(D.Target(4),9);
    Exit;
  B2770:
    D.Words[D.Check(D.Frame^+11)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+12)] := 48;
    begin D.Step(2802); goto B2802 end;
  B2780:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(2791); goto B2791 end else begin D.Step(2786); goto B2786 end;
  B2786:
    D.ResultWord(63);
    PC := 2791;
    D.Invoke(D.Target(4),9);
    Exit;
  B2791:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+12)] := 99;
    begin D.Step(2802); goto B2802 end;
  B2801:
    v1 := D.Argument();
    begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2806;
    D.Invoke(D.Target(3),5);
    Exit;
  B2806:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2816); goto B2816 end else begin D.Step(2812); goto B2812 end;
  B2812:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2816;
    D.Invoke(D.Target(7),14);
    Exit;
  B2816:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(2827); goto B2827 end else begin D.Step(2822); goto B2822 end;
  B2822:
    D.ResultWord(63);
    PC := 2827;
    D.Invoke(D.Target(4),9);
    Exit;
  B2827:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2832;
    D.Invoke(D.Target(6),41);
    Exit;
  B2832:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2851); goto B2851 end else begin D.Step(2835); goto B2835 end;
  B2835:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2846); goto B2846 end else begin D.Step(2841); goto B2841 end;
  B2841:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2845;
    D.Enter(11,D.Frame^);
    Exit;
  B2845:
    D.ReturnFrame();
    Exit;
  B2846:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2850;
    D.Enter(11,D.Frame^);
    Exit;
  B2850:
    D.ReturnFrame();
    Exit;
  B2851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2862); goto B2862 end else begin D.Step(2857); goto B2857 end;
  B2857:
    D.ResultWord(1);
    PC := 2861;
    D.Invoke(D.Target(6),14);
    Exit;
  B2861:
    D.ReturnFrame();
    Exit;
  B2862:
    D.ResultWord(1);
    PC := 2866;
    D.Invoke(D.Target(6),14);
    Exit;
  end;
  procedure Routine18_1;
  label B2866;
  begin
    case PC of
      2866: goto B2866;
    else D.Trap('invalid continuation') end;
  B2866:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2867, B2881, B2884, B2890, B2897, B2906, B2914, B2919, B2925, B2929, B2939, B2942, B2947, B2958, B2964, B2975, B2981, B2992, B2997, B3008, B3012, B3017, B3027, B3033, B3038, B3048, B3054, B3059, B3069, B3073, B3078, B3088, B3094, B3099, B3109, B3114, B3124, B3130, B3140, B3146, B3156, B3161, B3171, B3175, B3180, B3190, B3196, B3201, B3211, B3217, B3222, B3232, B3236, B3241, B3251, B3257, B3262, B3272, B3273, B3281, B3284, B3293, B3299, B3303, B3309, B3314, B3319, B3321, B3327, B3332, B3338, B3340, B3346, B3349, B3355, B3359, B3360, B3364, B3365, B3371, B3375, B3376, B3380;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2867: goto B2867;
      2881: goto B2881;
      2884: goto B2884;
      2890: goto B2890;
      2897: goto B2897;
      2906: goto B2906;
      2914: goto B2914;
      2919: goto B2919;
      2925: goto B2925;
      2929: goto B2929;
      2939: goto B2939;
      2942: goto B2942;
      2947: goto B2947;
      2958: goto B2958;
      2964: goto B2964;
      2975: goto B2975;
      2981: goto B2981;
      2992: goto B2992;
      2997: goto B2997;
      3008: goto B3008;
      3012: goto B3012;
      3017: goto B3017;
      3027: goto B3027;
      3033: goto B3033;
      3038: goto B3038;
      3048: goto B3048;
      3054: goto B3054;
      3059: goto B3059;
      3069: goto B3069;
      3073: goto B3073;
      3078: goto B3078;
      3088: goto B3088;
      3094: goto B3094;
      3099: goto B3099;
      3109: goto B3109;
      3114: goto B3114;
      3124: goto B3124;
      3130: goto B3130;
      3140: goto B3140;
      3146: goto B3146;
      3156: goto B3156;
      3161: goto B3161;
      3171: goto B3171;
      3175: goto B3175;
      3180: goto B3180;
      3190: goto B3190;
      3196: goto B3196;
      3201: goto B3201;
      3211: goto B3211;
      3217: goto B3217;
      3222: goto B3222;
      3232: goto B3232;
      3236: goto B3236;
      3241: goto B3241;
      3251: goto B3251;
      3257: goto B3257;
      3262: goto B3262;
      3272: goto B3272;
      3273: goto B3273;
      3281: goto B3281;
      3284: goto B3284;
      3293: goto B3293;
      3299: goto B3299;
      3303: goto B3303;
      3309: goto B3309;
      3314: goto B3314;
      3319: goto B3319;
      3321: goto B3321;
      3327: goto B3327;
      3332: goto B3332;
      3338: goto B3338;
      3340: goto B3340;
      3346: goto B3346;
      3349: goto B3349;
      3355: goto B3355;
      3359: goto B3359;
      3360: goto B3360;
      3364: goto B3364;
      3365: goto B3365;
      3371: goto B3371;
      3375: goto B3375;
      3376: goto B3376;
      3380: goto B3380;
    else D.Trap('invalid continuation') end;
  B2867:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+184;
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    PC := 2881;
    D.Invoke(D.Target(4),1);
    Exit;
  B2881:
    PC := 2884;
    D.Invoke(D.Target(6),13);
    Exit;
  B2884:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=0 then begin D.Step(2897); goto B2897 end else begin D.Step(2890); goto B2890 end;
  B2890:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2897;
    D.Invoke(D.Target(6),15);
    Exit;
  B2897:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 2906;
    D.Invoke(D.Target(3),5);
    Exit;
  B2906:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(2919); goto B2919 end else begin D.Step(2914); goto B2914 end;
  B2914:
    D.ResultWord(46);
    PC := 2919;
    D.Invoke(D.Target(4),10);
    Exit;
  B2919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2929); goto B2929 end else begin D.Step(2925); goto B2925 end;
  B2925:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2929;
    D.Invoke(D.Target(7),14);
    Exit;
  B2929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (31));
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3272); goto B3272 end else begin D.Step(2939); goto B2939 end;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2942:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2958); goto B2958 end else begin D.Step(2947); goto B2947 end;
  B2947:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 43;
    begin D.Step(3273); goto B3273 end;
  B2958:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2975); goto B2975 end else begin D.Step(2964); goto B2964 end;
  B2964:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 44;
    begin D.Step(3273); goto B3273 end;
  B2975:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2992); goto B2992 end else begin D.Step(2981); goto B2981 end;
  B2981:
    D.Words[D.Check(D.Frame^+10)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+11)] := 44;
    begin D.Step(3273); goto B3273 end;
  B2992:
    D.ResultWord(63);
    PC := 2997;
    D.Invoke(D.Target(4),9);
    Exit;
  B2997:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 43;
    begin D.Step(3273); goto B3273 end;
  B3008:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(3017); goto B3017 end else begin D.Step(3012); goto B3012 end;
  B3012:
    D.ResultWord(63);
    PC := 3017;
    D.Invoke(D.Target(4),9);
    Exit;
  B3017:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 43;
    begin D.Step(3273); goto B3273 end;
  B3027:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(3038); goto B3038 end else begin D.Step(3033); goto B3033 end;
  B3033:
    D.ResultWord(63);
    PC := 3038;
    D.Invoke(D.Target(4),9);
    Exit;
  B3038:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 44;
    begin D.Step(3273); goto B3273 end;
  B3048:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(3059); goto B3059 end else begin D.Step(3054); goto B3054 end;
  B3054:
    D.ResultWord(63);
    PC := 3059;
    D.Invoke(D.Target(4),9);
    Exit;
  B3059:
    D.Words[D.Check(D.Frame^+10)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+11)] := 44;
    begin D.Step(3273); goto B3273 end;
  B3069:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(3078); goto B3078 end else begin D.Step(3073); goto B3073 end;
  B3073:
    D.ResultWord(63);
    PC := 3078;
    D.Invoke(D.Target(4),9);
    Exit;
  B3078:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 43;
    begin D.Step(3273); goto B3273 end;
  B3088:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(3099); goto B3099 end else begin D.Step(3094); goto B3094 end;
  B3094:
    D.ResultWord(63);
    PC := 3099;
    D.Invoke(D.Target(4),9);
    Exit;
  B3099:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 44;
    begin D.Step(3273); goto B3273 end;
  B3109:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3124); goto B3124 end else begin D.Step(3114); goto B3114 end;
  B3114:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 45;
    begin D.Step(3273); goto B3273 end;
  B3124:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3140); goto B3140 end else begin D.Step(3130); goto B3130 end;
  B3130:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 46;
    begin D.Step(3273); goto B3273 end;
  B3140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3156); goto B3156 end else begin D.Step(3146); goto B3146 end;
  B3146:
    D.Words[D.Check(D.Frame^+10)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+11)] := 46;
    begin D.Step(3273); goto B3273 end;
  B3156:
    D.ResultWord(63);
    PC := 3161;
    D.Invoke(D.Target(4),9);
    Exit;
  B3161:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 45;
    begin D.Step(3273); goto B3273 end;
  B3171:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(3180); goto B3180 end else begin D.Step(3175); goto B3175 end;
  B3175:
    D.ResultWord(63);
    PC := 3180;
    D.Invoke(D.Target(4),9);
    Exit;
  B3180:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 45;
    begin D.Step(3273); goto B3273 end;
  B3190:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(3201); goto B3201 end else begin D.Step(3196); goto B3196 end;
  B3196:
    D.ResultWord(63);
    PC := 3201;
    D.Invoke(D.Target(4),9);
    Exit;
  B3201:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 46;
    begin D.Step(3273); goto B3273 end;
  B3211:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(3222); goto B3222 end else begin D.Step(3217); goto B3217 end;
  B3217:
    D.ResultWord(63);
    PC := 3222;
    D.Invoke(D.Target(4),9);
    Exit;
  B3222:
    D.Words[D.Check(D.Frame^+10)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+11)] := 46;
    begin D.Step(3273); goto B3273 end;
  B3232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(3241); goto B3241 end else begin D.Step(3236); goto B3236 end;
  B3236:
    D.ResultWord(63);
    PC := 3241;
    D.Invoke(D.Target(4),9);
    Exit;
  B3241:
    D.Words[D.Check(D.Frame^+10)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+11)] := 45;
    begin D.Step(3273); goto B3273 end;
  B3251:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(3262); goto B3262 end else begin D.Step(3257); goto B3257 end;
  B3257:
    D.ResultWord(63);
    PC := 3262;
    D.Invoke(D.Target(4),9);
    Exit;
  B3262:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 46;
    begin D.Step(3273); goto B3273 end;
  B3272:
    v1 := D.Argument();
    begin D.Step(3273); goto B3273 end;
  B3273:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(3321); goto B3321 end else begin D.Step(3281); goto B3281 end;
  B3281:
    PC := 3284;
    D.Invoke(D.Target(4),1);
    Exit;
  B3284:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3293;
    D.Invoke(D.Target(3),5);
    Exit;
  B3293:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3303); goto B3303 end else begin D.Step(3299); goto B3299 end;
  B3299:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3303;
    D.Invoke(D.Target(7),14);
    Exit;
  B3303:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3314); goto B3314 end else begin D.Step(3309); goto B3309 end;
  B3309:
    D.ResultWord(63);
    PC := 3314;
    D.Invoke(D.Target(4),9);
    Exit;
  B3314:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 3319;
    D.Invoke(D.Target(6),41);
    Exit;
  B3319:
    begin D.Step(3273); goto B3273 end;
  B3321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(3346); goto B3346 end else begin D.Step(3327); goto B3327 end;
  B3327:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3340); goto B3340 end else begin D.Step(3332); goto B3332 end;
  B3332:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 3338;
    D.Invoke(D.Target(6),10);
    Exit;
  B3338:
    begin D.Step(3346); goto B3346 end;
  B3340:
    D.ResultWord(159);
    D.ResultWord(0);
    PC := 3346;
    D.Invoke(D.Target(6),10);
    Exit;
  B3346:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3365); goto B3365 end else begin D.Step(3349); goto B3349 end;
  B3349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3360); goto B3360 end else begin D.Step(3355); goto B3355 end;
  B3355:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3359;
    D.Enter(11,D.Frame^);
    Exit;
  B3359:
    D.ReturnFrame();
    Exit;
  B3360:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3364;
    D.Enter(11,D.Frame^);
    Exit;
  B3364:
    D.ReturnFrame();
    Exit;
  B3365:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3376); goto B3376 end else begin D.Step(3371); goto B3371 end;
  B3371:
    D.ResultWord(1);
    PC := 3375;
    D.Invoke(D.Target(6),14);
    Exit;
  B3375:
    D.ReturnFrame();
    Exit;
  B3376:
    D.ResultWord(1);
    PC := 3380;
    D.Invoke(D.Target(6),14);
    Exit;
  B3380:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B3381, B3391, B3400, B3407, B3412;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3381: goto B3381;
      3391: goto B3391;
      3400: goto B3400;
      3407: goto B3407;
      3412: goto B3412;
    else D.Trap('invalid continuation') end;
  B3381:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v3;
    PC := 3391;
    D.Invoke(D.Target(4),1);
    Exit;
  B3391:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3400;
    D.Invoke(D.Target(3),4);
    Exit;
  B3400:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(2);
    PC := 3407;
    D.Invoke(D.Target(6),36);
    Exit;
  B3407:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3412;
    D.Invoke(D.Target(8),5);
    Exit;
  B3412:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B3413, B3430, B3436, B3443, B3446, B3455, B3463, B3468, B3469, B3472, B3481, B3487, B3495, B3497, B3505, B3514, B3517, B3522, B3524, B3529, B3531, B3536, B3538, B3543, B3545, B3546, B3549, B3553, B3555, B3559, B3565, B3572, B3577, B3579, B3585, B3592, B3597, B3602, B3607;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3413: goto B3413;
      3430: goto B3430;
      3436: goto B3436;
      3443: goto B3443;
      3446: goto B3446;
      3455: goto B3455;
      3463: goto B3463;
      3468: goto B3468;
      3469: goto B3469;
      3472: goto B3472;
      3481: goto B3481;
      3487: goto B3487;
      3495: goto B3495;
      3497: goto B3497;
      3505: goto B3505;
      3514: goto B3514;
      3517: goto B3517;
      3522: goto B3522;
      3524: goto B3524;
      3529: goto B3529;
      3531: goto B3531;
      3536: goto B3536;
      3538: goto B3538;
      3543: goto B3543;
      3545: goto B3545;
      3546: goto B3546;
      3549: goto B3549;
      3553: goto B3553;
      3555: goto B3555;
      3559: goto B3559;
      3565: goto B3565;
      3572: goto B3572;
      3577: goto B3577;
      3579: goto B3579;
      3585: goto B3585;
      3592: goto B3592;
      3597: goto B3597;
      3602: goto B3602;
      3607: goto B3607;
    else D.Trap('invalid continuation') end;
  B3413:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+196;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := v5;
    PC := 3430;
    D.Invoke(D.Target(6),13);
    Exit;
  B3430:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+8)] := v2;
    if v2=0 then begin D.Step(3443); goto B3443 end else begin D.Step(3436); goto B3436 end;
  B3436:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3443;
    D.Invoke(D.Target(6),15);
    Exit;
  B3443:
    PC := 3446;
    D.Invoke(D.Target(4),1);
    Exit;
  B3446:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3455;
    D.Invoke(D.Target(3),4);
    Exit;
  B3455:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(3469); goto B3469 end else begin D.Step(3463); goto B3463 end;
  B3463:
    D.ResultWord(63);
    PC := 3468;
    D.Invoke(D.Target(4),9);
    Exit;
  B3468:
    D.ReturnFrame();
    Exit;
  B3469:
    PC := 3472;
    D.Invoke(D.Target(4),1);
    Exit;
  B3472:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 3481;
    D.Invoke(D.Target(3),4);
    Exit;
  B3481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(3497); goto B3497 end else begin D.Step(3487); goto B3487 end;
  B3487:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 3495;
    D.Invoke(D.Target(6),41);
    Exit;
  B3495:
    begin D.Step(3546); goto B3546 end;
  B3497:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ResultWord(2);
    D.ResultWord(9);
    PC := 3505;
    D.Invoke(D.Target(6),41);
    Exit;
  B3505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (45));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3545); goto B3545 end else begin D.Step(3514); goto B3514 end;
  B3514:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3517:
    D.ResultWord(163);
    PC := 3522;
    D.Invoke(D.Target(6),9);
    Exit;
  B3522:
    begin D.Step(3546); goto B3546 end;
  B3524:
    D.ResultWord(162);
    PC := 3529;
    D.Invoke(D.Target(6),9);
    Exit;
  B3529:
    begin D.Step(3546); goto B3546 end;
  B3531:
    D.ResultWord(161);
    PC := 3536;
    D.Invoke(D.Target(6),9);
    Exit;
  B3536:
    begin D.Step(3546); goto B3546 end;
  B3538:
    D.ResultWord(160);
    PC := 3543;
    D.Invoke(D.Target(6),9);
    Exit;
  B3543:
    begin D.Step(3546); goto B3546 end;
  B3545:
    v1 := D.Argument();
    begin D.Step(3546); goto B3546 end;
  B3546:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(3555); goto B3555 end else begin D.Step(3549); goto B3549 end;
  B3549:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3553;
    D.Enter(11,D.Frame^);
    Exit;
  B3553:
    begin D.Step(3559); goto B3559 end;
  B3555:
    D.ResultWord(1);
    PC := 3559;
    D.Invoke(D.Target(6),14);
    Exit;
  B3559:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3579); goto B3579 end else begin D.Step(3565); goto B3565 end;
  B3565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 3572;
    D.Invoke(D.Target(6),33);
    Exit;
  B3572:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 3577;
    D.Invoke(D.Target(6),39);
    Exit;
  B3577:
    begin D.Step(3597); goto B3597 end;
  B3579:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3597); goto B3597 end else begin D.Step(3585); goto B3585 end;
  B3585:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 3592;
    D.Invoke(D.Target(6),33);
    Exit;
  B3592:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 3597;
    D.Invoke(D.Target(6),39);
    Exit;
  B3597:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3602;
    D.Invoke(D.Target(8),5);
    Exit;
  B3602:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3607;
    D.Invoke(D.Target(8),5);
    Exit;
  B3607:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B3608, B3622, B3631, B3637, B3642, B3648, B3652, B3661, B3664, B3669, B3674, B3677, B3681, B3686, B3690;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3608: goto B3608;
      3622: goto B3622;
      3631: goto B3631;
      3637: goto B3637;
      3642: goto B3642;
      3648: goto B3648;
      3652: goto B3652;
      3661: goto B3661;
      3664: goto B3664;
      3669: goto B3669;
      3674: goto B3674;
      3677: goto B3677;
      3681: goto B3681;
      3686: goto B3686;
      3690: goto B3690;
    else D.Trap('invalid continuation') end;
  B3608:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+200;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    PC := 3622;
    D.Invoke(D.Target(4),1);
    Exit;
  B3622:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3631;
    D.Invoke(D.Target(3),5);
    Exit;
  B3631:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3642); goto B3642 end else begin D.Step(3637); goto B3637 end;
  B3637:
    D.ResultWord(63);
    PC := 3642;
    D.Invoke(D.Target(4),9);
    Exit;
  B3642:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3652); goto B3652 end else begin D.Step(3648); goto B3648 end;
  B3648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3652;
    D.Invoke(D.Target(7),14);
    Exit;
  B3652:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (49));
    v3 := Ord((v2>=0) and (v2<=1));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3690); goto B3690 end else begin D.Step(3661); goto B3661 end;
  B3661:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3664:
    D.ResultWord(240);
    PC := 3669;
    D.Invoke(D.Target(6),9);
    Exit;
  B3669:
    D.ResultWord(177);
    PC := 3674;
    D.Invoke(D.Target(6),9);
    Exit;
  B3674:
    PC := 3677;
    D.Invoke(D.Target(6),6);
    Exit;
  B3677:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3681:
    D.ResultWord(158);
    PC := 3686;
    D.Invoke(D.Target(6),9);
    Exit;
  B3686:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B3690:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B3692, B3706, B3709, B3715, B3722, B3731, B3737, B3742, B3748, B3753, B3759, B3764, B3769, B3772, B3778, B3782, B3793, B3796, B3802, B3807, B3810, B3816, B3821, B3824, B3830, B3833, B3839, B3844, B3847, B3852, B3855, B3861, B3867, B3870, B3875, B3878, B3884, B3889, B3892, B3898, B3903, B3906, B3912, B3915, B3921, B3926, B3929, B3934, B3937, B3943, B3949, B3952, B3957, B3960, B3966, B3971, B3974, B3980, B3985, B3988, B3994, B3997, B4003, B4008, B4011, B4016, B4019, B4025, B4030, B4033, B4038, B4041, B4047, B4053, B4056, B4061, B4064, B4070, B4076, B4079, B4085, B4091, B4094, B4099, B4102, B4108, B4114, B4117, B4122, B4125, B4131, B4137, B4140, B4145, B4148, B4154;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3692: goto B3692;
      3706: goto B3706;
      3709: goto B3709;
      3715: goto B3715;
      3722: goto B3722;
      3731: goto B3731;
      3737: goto B3737;
      3742: goto B3742;
      3748: goto B3748;
      3753: goto B3753;
      3759: goto B3759;
      3764: goto B3764;
      3769: goto B3769;
      3772: goto B3772;
      3778: goto B3778;
      3782: goto B3782;
      3793: goto B3793;
      3796: goto B3796;
      3802: goto B3802;
      3807: goto B3807;
      3810: goto B3810;
      3816: goto B3816;
      3821: goto B3821;
      3824: goto B3824;
      3830: goto B3830;
      3833: goto B3833;
      3839: goto B3839;
      3844: goto B3844;
      3847: goto B3847;
      3852: goto B3852;
      3855: goto B3855;
      3861: goto B3861;
      3867: goto B3867;
      3870: goto B3870;
      3875: goto B3875;
      3878: goto B3878;
      3884: goto B3884;
      3889: goto B3889;
      3892: goto B3892;
      3898: goto B3898;
      3903: goto B3903;
      3906: goto B3906;
      3912: goto B3912;
      3915: goto B3915;
      3921: goto B3921;
      3926: goto B3926;
      3929: goto B3929;
      3934: goto B3934;
      3937: goto B3937;
      3943: goto B3943;
      3949: goto B3949;
      3952: goto B3952;
      3957: goto B3957;
      3960: goto B3960;
      3966: goto B3966;
      3971: goto B3971;
      3974: goto B3974;
      3980: goto B3980;
      3985: goto B3985;
      3988: goto B3988;
      3994: goto B3994;
      3997: goto B3997;
      4003: goto B4003;
      4008: goto B4008;
      4011: goto B4011;
      4016: goto B4016;
      4019: goto B4019;
      4025: goto B4025;
      4030: goto B4030;
      4033: goto B4033;
      4038: goto B4038;
      4041: goto B4041;
      4047: goto B4047;
      4053: goto B4053;
      4056: goto B4056;
      4061: goto B4061;
      4064: goto B4064;
      4070: goto B4070;
      4076: goto B4076;
      4079: goto B4079;
      4085: goto B4085;
      4091: goto B4091;
      4094: goto B4094;
      4099: goto B4099;
      4102: goto B4102;
      4108: goto B4108;
      4114: goto B4114;
      4117: goto B4117;
      4122: goto B4122;
      4125: goto B4125;
      4131: goto B4131;
      4137: goto B4137;
      4140: goto B4140;
      4145: goto B4145;
      4148: goto B4148;
      4154: goto B4154;
    else D.Trap('invalid continuation') end;
  B3692:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+202;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    PC := 3706;
    D.Invoke(D.Target(4),1);
    Exit;
  B3706:
    PC := 3709;
    D.Invoke(D.Target(6),13);
    Exit;
  B3709:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=0 then begin D.Step(3722); goto B3722 end else begin D.Step(3715); goto B3715 end;
  B3715:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3722;
    D.Invoke(D.Target(6),15);
    Exit;
  B3722:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 3731;
    D.Invoke(D.Target(3),5);
    Exit;
  B3731:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3742); goto B3742 end else begin D.Step(3737); goto B3737 end;
  B3737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(3772); goto B3772 end;
  B3742:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3753); goto B3753 end else begin D.Step(3748); goto B3748 end;
  B3748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(3772); goto B3772 end;
  B3753:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3764); goto B3764 end else begin D.Step(3759); goto B3759 end;
  B3759:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(3772); goto B3772 end;
  B3764:
    D.ResultWord(63);
    PC := 3769;
    D.Invoke(D.Target(4),9);
    Exit;
  B3769:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(3772); goto B3772 end;
  B3772:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3782); goto B3782 end else begin D.Step(3778); goto B3778 end;
  B3778:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3782;
    D.Invoke(D.Target(7),14);
    Exit;
  B3782:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (51));
    v3 := Ord((v2>=0) and (v2<=26));
    D.ResultWord(v2);
    if v3=0 then begin PC := 4537; Exit end else begin D.Step(3793); goto B3793 end;
  B3793:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3796:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3810); goto B3810 end else begin D.Step(3802); goto B3802 end;
  B3802:
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 3807;
    D.Invoke(D.Target(6),41);
    Exit;
  B3807:
    begin PC := 4538; Exit end;
  B3810:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3824); goto B3824 end else begin D.Step(3816); goto B3816 end;
  B3816:
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 3821;
    D.Invoke(D.Target(6),41);
    Exit;
  B3821:
    begin PC := 4538; Exit end;
  B3824:
    D.ResultWord(2);
    D.ResultWord(27);
    PC := 3830;
    D.Invoke(D.Target(6),41);
    Exit;
  B3830:
    begin PC := 4538; Exit end;
  B3833:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3847); goto B3847 end else begin D.Step(3839); goto B3839 end;
  B3839:
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 3844;
    D.Invoke(D.Target(6),41);
    Exit;
  B3844:
    begin PC := 4538; Exit end;
  B3847:
    D.ResultWord(63);
    PC := 3852;
    D.Invoke(D.Target(4),9);
    Exit;
  B3852:
    begin PC := 4538; Exit end;
  B3855:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3870); goto B3870 end else begin D.Step(3861); goto B3861 end;
  B3861:
    D.ResultWord(2);
    D.ResultWord(27);
    PC := 3867;
    D.Invoke(D.Target(6),41);
    Exit;
  B3867:
    begin PC := 4538; Exit end;
  B3870:
    D.ResultWord(63);
    PC := 3875;
    D.Invoke(D.Target(4),9);
    Exit;
  B3875:
    begin PC := 4538; Exit end;
  B3878:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3892); goto B3892 end else begin D.Step(3884); goto B3884 end;
  B3884:
    D.ResultWord(2);
    D.ResultWord(13);
    PC := 3889;
    D.Invoke(D.Target(6),41);
    Exit;
  B3889:
    begin PC := 4538; Exit end;
  B3892:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3906); goto B3906 end else begin D.Step(3898); goto B3898 end;
  B3898:
    D.ResultWord(2);
    D.ResultWord(13);
    PC := 3903;
    D.Invoke(D.Target(6),41);
    Exit;
  B3903:
    begin PC := 4538; Exit end;
  B3906:
    D.ResultWord(2);
    D.ResultWord(29);
    PC := 3912;
    D.Invoke(D.Target(6),41);
    Exit;
  B3912:
    begin PC := 4538; Exit end;
  B3915:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3929); goto B3929 end else begin D.Step(3921); goto B3921 end;
  B3921:
    D.ResultWord(2);
    D.ResultWord(13);
    PC := 3926;
    D.Invoke(D.Target(6),41);
    Exit;
  B3926:
    begin PC := 4538; Exit end;
  B3929:
    D.ResultWord(63);
    PC := 3934;
    D.Invoke(D.Target(4),9);
    Exit;
  B3934:
    begin PC := 4538; Exit end;
  B3937:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(3952); goto B3952 end else begin D.Step(3943); goto B3943 end;
  B3943:
    D.ResultWord(2);
    D.ResultWord(29);
    PC := 3949;
    D.Invoke(D.Target(6),41);
    Exit;
  B3949:
    begin PC := 4538; Exit end;
  B3952:
    D.ResultWord(63);
    PC := 3957;
    D.Invoke(D.Target(4),9);
    Exit;
  B3957:
    begin PC := 4538; Exit end;
  B3960:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3974); goto B3974 end else begin D.Step(3966); goto B3966 end;
  B3966:
    D.ResultWord(2);
    D.ResultWord(14);
    PC := 3971;
    D.Invoke(D.Target(6),41);
    Exit;
  B3971:
    begin PC := 4538; Exit end;
  B3974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3988); goto B3988 end else begin D.Step(3980); goto B3980 end;
  B3980:
    D.ResultWord(2);
    D.ResultWord(14);
    PC := 3985;
    D.Invoke(D.Target(6),41);
    Exit;
  B3985:
    begin PC := 4538; Exit end;
  B3988:
    D.ResultWord(2);
    D.ResultWord(28);
    PC := 3994;
    D.Invoke(D.Target(6),41);
    Exit;
  B3994:
    begin PC := 4538; Exit end;
  B3997:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4011); goto B4011 end else begin D.Step(4003); goto B4003 end;
  B4003:
    D.ResultWord(2);
    D.ResultWord(14);
    PC := 4008;
    D.Invoke(D.Target(6),41);
    Exit;
  B4008:
    begin PC := 4538; Exit end;
  B4011:
    D.ResultWord(63);
    PC := 4016;
    D.Invoke(D.Target(4),9);
    Exit;
  B4016:
    begin PC := 4538; Exit end;
  B4019:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4033); goto B4033 end else begin D.Step(4025); goto B4025 end;
  B4025:
    D.ResultWord(2);
    D.ResultWord(14);
    PC := 4030;
    D.Invoke(D.Target(6),41);
    Exit;
  B4030:
    begin PC := 4538; Exit end;
  B4033:
    D.ResultWord(63);
    PC := 4038;
    D.Invoke(D.Target(4),9);
    Exit;
  B4038:
    begin PC := 4538; Exit end;
  B4041:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(4056); goto B4056 end else begin D.Step(4047); goto B4047 end;
  B4047:
    D.ResultWord(2);
    D.ResultWord(28);
    PC := 4053;
    D.Invoke(D.Target(6),41);
    Exit;
  B4053:
    begin PC := 4538; Exit end;
  B4056:
    D.ResultWord(63);
    PC := 4061;
    D.Invoke(D.Target(4),9);
    Exit;
  B4061:
    begin PC := 4538; Exit end;
  B4064:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4079); goto B4079 end else begin D.Step(4070); goto B4070 end;
  B4070:
    D.ResultWord(2);
    D.ResultWord(25);
    PC := 4076;
    D.Invoke(D.Target(6),41);
    Exit;
  B4076:
    begin PC := 4538; Exit end;
  B4079:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4094); goto B4094 end else begin D.Step(4085); goto B4085 end;
  B4085:
    D.ResultWord(2);
    D.ResultWord(25);
    PC := 4091;
    D.Invoke(D.Target(6),41);
    Exit;
  B4091:
    begin PC := 4538; Exit end;
  B4094:
    D.ResultWord(63);
    PC := 4099;
    D.Invoke(D.Target(4),9);
    Exit;
  B4099:
    begin PC := 4538; Exit end;
  B4102:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4117); goto B4117 end else begin D.Step(4108); goto B4108 end;
  B4108:
    D.ResultWord(2);
    D.ResultWord(25);
    PC := 4114;
    D.Invoke(D.Target(6),41);
    Exit;
  B4114:
    begin PC := 4538; Exit end;
  B4117:
    D.ResultWord(63);
    PC := 4122;
    D.Invoke(D.Target(4),9);
    Exit;
  B4122:
    begin PC := 4538; Exit end;
  B4125:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4140); goto B4140 end else begin D.Step(4131); goto B4131 end;
  B4131:
    D.ResultWord(2);
    D.ResultWord(25);
    PC := 4137;
    D.Invoke(D.Target(6),41);
    Exit;
  B4137:
    begin PC := 4538; Exit end;
  B4140:
    D.ResultWord(63);
    PC := 4145;
    D.Invoke(D.Target(4),9);
    Exit;
  B4145:
    begin PC := 4538; Exit end;
  B4148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin PC := 4162; Exit end else begin D.Step(4154); goto B4154 end;
  B4154:
    D.ResultWord(2);
    D.ResultWord(15);
    PC := 4159;
    D.Invoke(D.Target(6),41);
    Exit;
  end;
  procedure Routine23_1;
  label B4159, B4162, B4168, B4174, B4177, B4183, B4186, B4192, B4198, B4201, B4206, B4209, B4215, B4221, B4224, B4229, B4232, B4238, B4244, B4247, B4253, B4259, B4262, B4268, B4271, B4277, B4283, B4285, B4290, B4292, B4298, B4304, B4306, B4311, B4313, B4319, B4325, B4327, B4333, B4339, B4341, B4346, B4348, B4354, B4360, B4362, B4367, B4369, B4375, B4381, B4383, B4389, B4395, B4397, B4402, B4404, B4410, B4416, B4418, B4423, B4425, B4431, B4437, B4439, B4445, B4451, B4453, B4458, B4460, B4466, B4472, B4474, B4479, B4481, B4487, B4493, B4495, B4501, B4507, B4509, B4514, B4516, B4522, B4528, B4530, B4535, B4537, B4538, B4541, B4547, B4551, B4552, B4558, B4562, B4563, B4567;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4159: goto B4159;
      4162: goto B4162;
      4168: goto B4168;
      4174: goto B4174;
      4177: goto B4177;
      4183: goto B4183;
      4186: goto B4186;
      4192: goto B4192;
      4198: goto B4198;
      4201: goto B4201;
      4206: goto B4206;
      4209: goto B4209;
      4215: goto B4215;
      4221: goto B4221;
      4224: goto B4224;
      4229: goto B4229;
      4232: goto B4232;
      4238: goto B4238;
      4244: goto B4244;
      4247: goto B4247;
      4253: goto B4253;
      4259: goto B4259;
      4262: goto B4262;
      4268: goto B4268;
      4271: goto B4271;
      4277: goto B4277;
      4283: goto B4283;
      4285: goto B4285;
      4290: goto B4290;
      4292: goto B4292;
      4298: goto B4298;
      4304: goto B4304;
      4306: goto B4306;
      4311: goto B4311;
      4313: goto B4313;
      4319: goto B4319;
      4325: goto B4325;
      4327: goto B4327;
      4333: goto B4333;
      4339: goto B4339;
      4341: goto B4341;
      4346: goto B4346;
      4348: goto B4348;
      4354: goto B4354;
      4360: goto B4360;
      4362: goto B4362;
      4367: goto B4367;
      4369: goto B4369;
      4375: goto B4375;
      4381: goto B4381;
      4383: goto B4383;
      4389: goto B4389;
      4395: goto B4395;
      4397: goto B4397;
      4402: goto B4402;
      4404: goto B4404;
      4410: goto B4410;
      4416: goto B4416;
      4418: goto B4418;
      4423: goto B4423;
      4425: goto B4425;
      4431: goto B4431;
      4437: goto B4437;
      4439: goto B4439;
      4445: goto B4445;
      4451: goto B4451;
      4453: goto B4453;
      4458: goto B4458;
      4460: goto B4460;
      4466: goto B4466;
      4472: goto B4472;
      4474: goto B4474;
      4479: goto B4479;
      4481: goto B4481;
      4487: goto B4487;
      4493: goto B4493;
      4495: goto B4495;
      4501: goto B4501;
      4507: goto B4507;
      4509: goto B4509;
      4514: goto B4514;
      4516: goto B4516;
      4522: goto B4522;
      4528: goto B4528;
      4530: goto B4530;
      4535: goto B4535;
      4537: goto B4537;
      4538: goto B4538;
      4541: goto B4541;
      4547: goto B4547;
      4551: goto B4551;
      4552: goto B4552;
      4558: goto B4558;
      4562: goto B4562;
      4563: goto B4563;
      4567: goto B4567;
    else D.Trap('invalid continuation') end;
  B4159:
    begin D.Step(4538); goto B4538 end;
  B4162:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4177); goto B4177 end else begin D.Step(4168); goto B4168 end;
  B4168:
    D.ResultWord(2);
    D.ResultWord(99);
    PC := 4174;
    D.Invoke(D.Target(6),41);
    Exit;
  B4174:
    begin D.Step(4538); goto B4538 end;
  B4177:
    D.ResultWord(2);
    D.ResultWord(30);
    PC := 4183;
    D.Invoke(D.Target(6),41);
    Exit;
  B4183:
    begin D.Step(4538); goto B4538 end;
  B4186:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4201); goto B4201 end else begin D.Step(4192); goto B4192 end;
  B4192:
    D.ResultWord(2);
    D.ResultWord(99);
    PC := 4198;
    D.Invoke(D.Target(6),41);
    Exit;
  B4198:
    begin D.Step(4538); goto B4538 end;
  B4201:
    D.ResultWord(63);
    PC := 4206;
    D.Invoke(D.Target(4),9);
    Exit;
  B4206:
    begin D.Step(4538); goto B4538 end;
  B4209:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(4224); goto B4224 end else begin D.Step(4215); goto B4215 end;
  B4215:
    D.ResultWord(2);
    D.ResultWord(30);
    PC := 4221;
    D.Invoke(D.Target(6),41);
    Exit;
  B4221:
    begin D.Step(4538); goto B4538 end;
  B4224:
    D.ResultWord(63);
    PC := 4229;
    D.Invoke(D.Target(4),9);
    Exit;
  B4229:
    begin D.Step(4538); goto B4538 end;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4247); goto B4247 end else begin D.Step(4238); goto B4238 end;
  B4238:
    D.ResultWord(2);
    D.ResultWord(16);
    PC := 4244;
    D.Invoke(D.Target(6),41);
    Exit;
  B4244:
    begin D.Step(4538); goto B4538 end;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4262); goto B4262 end else begin D.Step(4253); goto B4253 end;
  B4253:
    D.ResultWord(2);
    D.ResultWord(16);
    PC := 4259;
    D.Invoke(D.Target(6),41);
    Exit;
  B4259:
    begin D.Step(4538); goto B4538 end;
  B4262:
    D.ResultWord(2);
    D.ResultWord(31);
    PC := 4268;
    D.Invoke(D.Target(6),41);
    Exit;
  B4268:
    begin D.Step(4538); goto B4538 end;
  B4271:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4285); goto B4285 end else begin D.Step(4277); goto B4277 end;
  B4277:
    D.ResultWord(2);
    D.ResultWord(16);
    PC := 4283;
    D.Invoke(D.Target(6),41);
    Exit;
  B4283:
    begin D.Step(4538); goto B4538 end;
  B4285:
    D.ResultWord(63);
    PC := 4290;
    D.Invoke(D.Target(4),9);
    Exit;
  B4290:
    begin D.Step(4538); goto B4538 end;
  B4292:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(4306); goto B4306 end else begin D.Step(4298); goto B4298 end;
  B4298:
    D.ResultWord(2);
    D.ResultWord(31);
    PC := 4304;
    D.Invoke(D.Target(6),41);
    Exit;
  B4304:
    begin D.Step(4538); goto B4538 end;
  B4306:
    D.ResultWord(63);
    PC := 4311;
    D.Invoke(D.Target(4),9);
    Exit;
  B4311:
    begin D.Step(4538); goto B4538 end;
  B4313:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4327); goto B4327 end else begin D.Step(4319); goto B4319 end;
  B4319:
    D.ResultWord(2);
    D.ResultWord(21);
    PC := 4325;
    D.Invoke(D.Target(6),41);
    Exit;
  B4325:
    begin D.Step(4538); goto B4538 end;
  B4327:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4341); goto B4341 end else begin D.Step(4333); goto B4333 end;
  B4333:
    D.ResultWord(2);
    D.ResultWord(99);
    PC := 4339;
    D.Invoke(D.Target(6),41);
    Exit;
  B4339:
    begin D.Step(4538); goto B4538 end;
  B4341:
    D.ResultWord(63);
    PC := 4346;
    D.Invoke(D.Target(4),9);
    Exit;
  B4346:
    begin D.Step(4538); goto B4538 end;
  B4348:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4362); goto B4362 end else begin D.Step(4354); goto B4354 end;
  B4354:
    D.ResultWord(2);
    D.ResultWord(99);
    PC := 4360;
    D.Invoke(D.Target(6),41);
    Exit;
  B4360:
    begin D.Step(4538); goto B4538 end;
  B4362:
    D.ResultWord(63);
    PC := 4367;
    D.Invoke(D.Target(4),9);
    Exit;
  B4367:
    begin D.Step(4538); goto B4538 end;
  B4369:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4383); goto B4383 end else begin D.Step(4375); goto B4375 end;
  B4375:
    D.ResultWord(2);
    D.ResultWord(20);
    PC := 4381;
    D.Invoke(D.Target(6),41);
    Exit;
  B4381:
    begin D.Step(4538); goto B4538 end;
  B4383:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4397); goto B4397 end else begin D.Step(4389); goto B4389 end;
  B4389:
    D.ResultWord(2);
    D.ResultWord(99);
    PC := 4395;
    D.Invoke(D.Target(6),41);
    Exit;
  B4395:
    begin D.Step(4538); goto B4538 end;
  B4397:
    D.ResultWord(63);
    PC := 4402;
    D.Invoke(D.Target(4),9);
    Exit;
  B4402:
    begin D.Step(4538); goto B4538 end;
  B4404:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4418); goto B4418 end else begin D.Step(4410); goto B4410 end;
  B4410:
    D.ResultWord(2);
    D.ResultWord(20);
    PC := 4416;
    D.Invoke(D.Target(6),41);
    Exit;
  B4416:
    begin D.Step(4538); goto B4538 end;
  B4418:
    D.ResultWord(63);
    PC := 4423;
    D.Invoke(D.Target(4),9);
    Exit;
  B4423:
    begin D.Step(4538); goto B4538 end;
  B4425:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4439); goto B4439 end else begin D.Step(4431); goto B4431 end;
  B4431:
    D.ResultWord(2);
    D.ResultWord(19);
    PC := 4437;
    D.Invoke(D.Target(6),41);
    Exit;
  B4437:
    begin D.Step(4538); goto B4538 end;
  B4439:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4453); goto B4453 end else begin D.Step(4445); goto B4445 end;
  B4445:
    D.ResultWord(2);
    D.ResultWord(19);
    PC := 4451;
    D.Invoke(D.Target(6),41);
    Exit;
  B4451:
    begin D.Step(4538); goto B4538 end;
  B4453:
    D.ResultWord(63);
    PC := 4458;
    D.Invoke(D.Target(4),9);
    Exit;
  B4458:
    begin D.Step(4538); goto B4538 end;
  B4460:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4474); goto B4474 end else begin D.Step(4466); goto B4466 end;
  B4466:
    D.ResultWord(2);
    D.ResultWord(19);
    PC := 4472;
    D.Invoke(D.Target(6),41);
    Exit;
  B4472:
    begin D.Step(4538); goto B4538 end;
  B4474:
    D.ResultWord(63);
    PC := 4479;
    D.Invoke(D.Target(4),9);
    Exit;
  B4479:
    begin D.Step(4538); goto B4538 end;
  B4481:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4495); goto B4495 end else begin D.Step(4487); goto B4487 end;
  B4487:
    D.ResultWord(2);
    D.ResultWord(17);
    PC := 4493;
    D.Invoke(D.Target(6),41);
    Exit;
  B4493:
    begin D.Step(4538); goto B4538 end;
  B4495:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4509); goto B4509 end else begin D.Step(4501); goto B4501 end;
  B4501:
    D.ResultWord(2);
    D.ResultWord(17);
    PC := 4507;
    D.Invoke(D.Target(6),41);
    Exit;
  B4507:
    begin D.Step(4538); goto B4538 end;
  B4509:
    D.ResultWord(63);
    PC := 4514;
    D.Invoke(D.Target(4),9);
    Exit;
  B4514:
    begin D.Step(4538); goto B4538 end;
  B4516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4530); goto B4530 end else begin D.Step(4522); goto B4522 end;
  B4522:
    D.ResultWord(2);
    D.ResultWord(17);
    PC := 4528;
    D.Invoke(D.Target(6),41);
    Exit;
  B4528:
    begin D.Step(4538); goto B4538 end;
  B4530:
    D.ResultWord(63);
    PC := 4535;
    D.Invoke(D.Target(4),9);
    Exit;
  B4535:
    begin D.Step(4538); goto B4538 end;
  B4537:
    v1 := D.Argument();
    begin D.Step(4538); goto B4538 end;
  B4538:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin PC := 4568; Exit end else begin D.Step(4541); goto B4541 end;
  B4541:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4552); goto B4552 end else begin D.Step(4547); goto B4547 end;
  B4547:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4551;
    D.Enter(11,D.Frame^);
    Exit;
  B4551:
    D.ReturnFrame();
    Exit;
  B4552:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4563); goto B4563 end else begin D.Step(4558); goto B4558 end;
  B4558:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4562;
    D.Enter(11,D.Frame^);
    Exit;
  B4562:
    D.ReturnFrame();
    Exit;
  B4563:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 4567;
    D.Enter(11,D.Frame^);
    Exit;
  B4567:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23_2;
  label B4568, B4574, B4578, B4579, B4585, B4589, B4590, B4594;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4568: goto B4568;
      4574: goto B4574;
      4578: goto B4578;
      4579: goto B4579;
      4585: goto B4585;
      4589: goto B4589;
      4590: goto B4590;
      4594: goto B4594;
    else D.Trap('invalid continuation') end;
  B4568:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4579); goto B4579 end else begin D.Step(4574); goto B4574 end;
  B4574:
    D.ResultWord(1);
    PC := 4578;
    D.Invoke(D.Target(6),14);
    Exit;
  B4578:
    D.ReturnFrame();
    Exit;
  B4579:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4590); goto B4590 end else begin D.Step(4585); goto B4585 end;
  B4585:
    D.ResultWord(1);
    PC := 4589;
    D.Invoke(D.Target(6),14);
    Exit;
  B4589:
    D.ReturnFrame();
    Exit;
  B4590:
    D.ResultWord(2);
    PC := 4594;
    D.Invoke(D.Target(6),14);
    Exit;
  B4594:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B4595, B4609, B4612, B4623, B4630, B4634, B4642, B4647, B4653, B4657, B4660, B4674, B4677, B4683, B4693, B4699, B4709, B4714, B4724, B4730, B4735, B4745, B4746, B4750, B4756, B4760, B4766, B4771, B4776, B4779, B4785, B4789, B4790, B4794, B4795, B4801, B4805, B4806, B4810;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4595: goto B4595;
      4609: goto B4609;
      4612: goto B4612;
      4623: goto B4623;
      4630: goto B4630;
      4634: goto B4634;
      4642: goto B4642;
      4647: goto B4647;
      4653: goto B4653;
      4657: goto B4657;
      4660: goto B4660;
      4674: goto B4674;
      4677: goto B4677;
      4683: goto B4683;
      4693: goto B4693;
      4699: goto B4699;
      4709: goto B4709;
      4714: goto B4714;
      4724: goto B4724;
      4730: goto B4730;
      4735: goto B4735;
      4745: goto B4745;
      4746: goto B4746;
      4750: goto B4750;
      4756: goto B4756;
      4760: goto B4760;
      4766: goto B4766;
      4771: goto B4771;
      4776: goto B4776;
      4779: goto B4779;
      4785: goto B4785;
      4789: goto B4789;
      4790: goto B4790;
      4794: goto B4794;
      4795: goto B4795;
      4801: goto B4801;
      4805: goto B4805;
      4806: goto B4806;
      4810: goto B4810;
    else D.Trap('invalid continuation') end;
  B4595:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+229;
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    PC := 4609;
    D.Invoke(D.Target(4),1);
    Exit;
  B4609:
    PC := 4612;
    D.Invoke(D.Target(6),13);
    Exit;
  B4612:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    if v5=0 then begin D.Step(4630); goto B4630 end else begin D.Step(4623); goto B4623 end;
  B4623:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4630;
    D.Invoke(D.Target(6),15);
    Exit;
  B4630:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4634;
    D.Invoke(D.Target(3),5);
    Exit;
  B4634:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(4647); goto B4647 end else begin D.Step(4642); goto B4642 end;
  B4642:
    D.ResultWord(46);
    PC := 4647;
    D.Invoke(D.Target(4),10);
    Exit;
  B4647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4657); goto B4657 end else begin D.Step(4653); goto B4653 end;
  B4653:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4657;
    D.Invoke(D.Target(7),14);
    Exit;
  B4657:
    PC := 4660;
    D.Invoke(D.Target(4),1);
    Exit;
  B4660:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (78));
    v5 := Ord((v4>=0) and (v4<=1));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(4745); goto B4745 end else begin D.Step(4674); goto B4674 end;
  B4674:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4677:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4693); goto B4693 end else begin D.Step(4683); goto B4683 end;
  B4683:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 18;
    begin D.Step(4746); goto B4746 end;
  B4693:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4709); goto B4709 end else begin D.Step(4699); goto B4699 end;
  B4699:
    D.Words[D.Check(D.Frame^+11)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+12)] := 18;
    begin D.Step(4746); goto B4746 end;
  B4709:
    D.ResultWord(63);
    PC := 4714;
    D.Invoke(D.Target(4),9);
    Exit;
  B4714:
    D.Words[D.Check(D.Frame^+11)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.Words[D.Check(D.Frame^+12)] := 18;
    begin D.Step(4746); goto B4746 end;
  B4724:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(4735); goto B4735 end else begin D.Step(4730); goto B4730 end;
  B4730:
    D.ResultWord(63);
    PC := 4735;
    D.Invoke(D.Target(4),9);
    Exit;
  B4735:
    D.Words[D.Check(D.Frame^+11)] := 2;
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.Words[D.Check(D.Frame^+12)] := 18;
    begin D.Step(4746); goto B4746 end;
  B4745:
    v1 := D.Argument();
    begin D.Step(4746); goto B4746 end;
  B4746:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4750;
    D.Invoke(D.Target(3),5);
    Exit;
  B4750:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4760); goto B4760 end else begin D.Step(4756); goto B4756 end;
  B4756:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4760;
    D.Invoke(D.Target(7),14);
    Exit;
  B4760:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 <> v3);
    if v4=0 then begin D.Step(4771); goto B4771 end else begin D.Step(4766); goto B4766 end;
  B4766:
    D.ResultWord(63);
    PC := 4771;
    D.Invoke(D.Target(4),9);
    Exit;
  B4771:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4776;
    D.Invoke(D.Target(6),41);
    Exit;
  B4776:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(4795); goto B4795 end else begin D.Step(4779); goto B4779 end;
  B4779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4790); goto B4790 end else begin D.Step(4785); goto B4785 end;
  B4785:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4789;
    D.Enter(11,D.Frame^);
    Exit;
  B4789:
    D.ReturnFrame();
    Exit;
  B4790:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4794;
    D.Enter(11,D.Frame^);
    Exit;
  B4794:
    D.ReturnFrame();
    Exit;
  B4795:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4806); goto B4806 end else begin D.Step(4801); goto B4801 end;
  B4801:
    D.ResultWord(1);
    PC := 4805;
    D.Invoke(D.Target(6),14);
    Exit;
  B4805:
    D.ReturnFrame();
    Exit;
  B4806:
    D.ResultWord(1);
    PC := 4810;
    D.Invoke(D.Target(6),14);
    Exit;
  B4810:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B4811, B4825, B4828, B4834, B4841, B4850, B4856, B4860, B4869, B4872, B4878, B4884, B4889, B4895, B4901, B4906, B4911, B4916, B4922, B4928, B4933, B4938, B4943, B4949, B4955, B4960, B4966, B4972, B4977, B4982, B4987, B4993, B4999, B5004, B5009, B5014, B5020, B5026, B5031, B5037, B5043, B5048, B5053, B5058, B5064, B5070, B5075, B5080, B5085, B5086, B5089, B5095, B5099, B5100, B5106, B5110, B5111, B5115, B5116, B5122, B5126, B5127, B5133, B5137, B5138, B5142;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4811: goto B4811;
      4825: goto B4825;
      4828: goto B4828;
      4834: goto B4834;
      4841: goto B4841;
      4850: goto B4850;
      4856: goto B4856;
      4860: goto B4860;
      4869: goto B4869;
      4872: goto B4872;
      4878: goto B4878;
      4884: goto B4884;
      4889: goto B4889;
      4895: goto B4895;
      4901: goto B4901;
      4906: goto B4906;
      4911: goto B4911;
      4916: goto B4916;
      4922: goto B4922;
      4928: goto B4928;
      4933: goto B4933;
      4938: goto B4938;
      4943: goto B4943;
      4949: goto B4949;
      4955: goto B4955;
      4960: goto B4960;
      4966: goto B4966;
      4972: goto B4972;
      4977: goto B4977;
      4982: goto B4982;
      4987: goto B4987;
      4993: goto B4993;
      4999: goto B4999;
      5004: goto B5004;
      5009: goto B5009;
      5014: goto B5014;
      5020: goto B5020;
      5026: goto B5026;
      5031: goto B5031;
      5037: goto B5037;
      5043: goto B5043;
      5048: goto B5048;
      5053: goto B5053;
      5058: goto B5058;
      5064: goto B5064;
      5070: goto B5070;
      5075: goto B5075;
      5080: goto B5080;
      5085: goto B5085;
      5086: goto B5086;
      5089: goto B5089;
      5095: goto B5095;
      5099: goto B5099;
      5100: goto B5100;
      5106: goto B5106;
      5110: goto B5110;
      5111: goto B5111;
      5115: goto B5115;
      5116: goto B5116;
      5122: goto B5122;
      5126: goto B5126;
      5127: goto B5127;
      5133: goto B5133;
      5137: goto B5137;
      5138: goto B5138;
      5142: goto B5142;
    else D.Trap('invalid continuation') end;
  B4811:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+231;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v4;
    PC := 4825;
    D.Invoke(D.Target(4),1);
    Exit;
  B4825:
    PC := 4828;
    D.Invoke(D.Target(6),13);
    Exit;
  B4828:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+7)] := v2;
    if v2=0 then begin D.Step(4841); goto B4841 end else begin D.Step(4834); goto B4834 end;
  B4834:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4841;
    D.Invoke(D.Target(6),15);
    Exit;
  B4841:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 4850;
    D.Invoke(D.Target(3),5);
    Exit;
  B4850:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4860); goto B4860 end else begin D.Step(4856); goto B4856 end;
  B4856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4860;
    D.Invoke(D.Target(7),14);
    Exit;
  B4860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (80));
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5085); goto B5085 end else begin D.Step(4869); goto B4869 end;
  B4869:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4872:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4889); goto B4889 end else begin D.Step(4878); goto B4878 end;
  B4878:
    D.ResultWord(2);
    D.ResultWord(23);
    PC := 4884;
    D.Invoke(D.Target(6),41);
    Exit;
  B4884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5086); goto B5086 end;
  B4889:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4906); goto B4906 end else begin D.Step(4895); goto B4895 end;
  B4895:
    D.ResultWord(2);
    D.ResultWord(23);
    PC := 4901;
    D.Invoke(D.Target(6),41);
    Exit;
  B4901:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(5086); goto B5086 end;
  B4906:
    D.ResultWord(63);
    PC := 4911;
    D.Invoke(D.Target(4),9);
    Exit;
  B4911:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5086); goto B5086 end;
  B4916:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4933); goto B4933 end else begin D.Step(4922); goto B4922 end;
  B4922:
    D.ResultWord(2);
    D.ResultWord(23);
    PC := 4928;
    D.Invoke(D.Target(6),41);
    Exit;
  B4928:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(5086); goto B5086 end;
  B4933:
    D.ResultWord(63);
    PC := 4938;
    D.Invoke(D.Target(4),9);
    Exit;
  B4938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5086); goto B5086 end;
  B4943:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(4960); goto B4960 end else begin D.Step(4949); goto B4949 end;
  B4949:
    D.ResultWord(2);
    D.ResultWord(22);
    PC := 4955;
    D.Invoke(D.Target(6),41);
    Exit;
  B4955:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5086); goto B5086 end;
  B4960:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(4977); goto B4977 end else begin D.Step(4966); goto B4966 end;
  B4966:
    D.ResultWord(2);
    D.ResultWord(22);
    PC := 4972;
    D.Invoke(D.Target(6),41);
    Exit;
  B4972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(5086); goto B5086 end;
  B4977:
    D.ResultWord(63);
    PC := 4982;
    D.Invoke(D.Target(4),9);
    Exit;
  B4982:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5086); goto B5086 end;
  B4987:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5004); goto B5004 end else begin D.Step(4993); goto B4993 end;
  B4993:
    D.ResultWord(2);
    D.ResultWord(22);
    PC := 4999;
    D.Invoke(D.Target(6),41);
    Exit;
  B4999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(5086); goto B5086 end;
  B5004:
    D.ResultWord(63);
    PC := 5009;
    D.Invoke(D.Target(4),9);
    Exit;
  B5009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5086); goto B5086 end;
  B5014:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5031); goto B5031 end else begin D.Step(5020); goto B5020 end;
  B5020:
    D.ResultWord(2);
    D.ResultWord(24);
    PC := 5026;
    D.Invoke(D.Target(6),41);
    Exit;
  B5026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5086); goto B5086 end;
  B5031:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5048); goto B5048 end else begin D.Step(5037); goto B5037 end;
  B5037:
    D.ResultWord(2);
    D.ResultWord(24);
    PC := 5043;
    D.Invoke(D.Target(6),41);
    Exit;
  B5043:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(5086); goto B5086 end;
  B5048:
    D.ResultWord(63);
    PC := 5053;
    D.Invoke(D.Target(4),9);
    Exit;
  B5053:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5086); goto B5086 end;
  B5058:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5075); goto B5075 end else begin D.Step(5064); goto B5064 end;
  B5064:
    D.ResultWord(2);
    D.ResultWord(24);
    PC := 5070;
    D.Invoke(D.Target(6),41);
    Exit;
  B5070:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(5086); goto B5086 end;
  B5075:
    D.ResultWord(63);
    PC := 5080;
    D.Invoke(D.Target(4),9);
    Exit;
  B5080:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(5086); goto B5086 end;
  B5085:
    v1 := D.Argument();
    begin D.Step(5086); goto B5086 end;
  B5086:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(5116); goto B5116 end else begin D.Step(5089); goto B5089 end;
  B5089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5100); goto B5100 end else begin D.Step(5095); goto B5095 end;
  B5095:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5099;
    D.Enter(11,D.Frame^);
    Exit;
  B5099:
    D.ReturnFrame();
    Exit;
  B5100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5111); goto B5111 end else begin D.Step(5106); goto B5106 end;
  B5106:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 5110;
    D.Enter(11,D.Frame^);
    Exit;
  B5110:
    D.ReturnFrame();
    Exit;
  B5111:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 5115;
    D.Enter(11,D.Frame^);
    Exit;
  B5115:
    D.ReturnFrame();
    Exit;
  B5116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(5127); goto B5127 end else begin D.Step(5122); goto B5122 end;
  B5122:
    D.ResultWord(1);
    PC := 5126;
    D.Invoke(D.Target(6),14);
    Exit;
  B5126:
    D.ReturnFrame();
    Exit;
  B5127:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5138); goto B5138 end else begin D.Step(5133); goto B5133 end;
  B5133:
    D.ResultWord(1);
    PC := 5137;
    D.Invoke(D.Target(6),14);
    Exit;
  B5137:
    D.ReturnFrame();
    Exit;
  B5138:
    D.ResultWord(2);
    PC := 5142;
    D.Invoke(D.Target(6),14);
    Exit;
  B5142:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B5143, B5152, B5155, B5157, B5162, B5166, B5168, B5174, B5178, B5180, B5186, B5190, B5192, B5198, B5202, B5204, B5210, B5214, B5216, B5222, B5226, B5228, B5234, B5238, B5240, B5246, B5250, B5252, B5258, B5262, B5264, B5268, B5276, B5281, B5284;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5143: goto B5143;
      5152: goto B5152;
      5155: goto B5155;
      5157: goto B5157;
      5162: goto B5162;
      5166: goto B5166;
      5168: goto B5168;
      5174: goto B5174;
      5178: goto B5178;
      5180: goto B5180;
      5186: goto B5186;
      5190: goto B5190;
      5192: goto B5192;
      5198: goto B5198;
      5202: goto B5202;
      5204: goto B5204;
      5210: goto B5210;
      5214: goto B5214;
      5216: goto B5216;
      5222: goto B5222;
      5226: goto B5226;
      5228: goto B5228;
      5234: goto B5234;
      5238: goto B5238;
      5240: goto B5240;
      5246: goto B5246;
      5250: goto B5250;
      5252: goto B5252;
      5258: goto B5258;
      5262: goto B5262;
      5264: goto B5264;
      5268: goto B5268;
      5276: goto B5276;
      5281: goto B5281;
      5284: goto B5284;
    else D.Trap('invalid continuation') end;
  B5143:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 < 8);
    if v4=0 then begin D.Step(5157); goto B5157 end else begin D.Step(5152); goto B5152 end;
  B5152:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5155;
    D.Enter(15,D.Frame^);
    Exit;
  B5155:
    begin D.Step(5268); goto B5268 end;
  B5157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    if v2=0 then begin D.Step(5168); goto B5168 end else begin D.Step(5162); goto B5162 end;
  B5162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5166;
    D.Enter(16,D.Frame^);
    Exit;
  B5166:
    begin D.Step(5268); goto B5268 end;
  B5168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 21);
    if v2=0 then begin D.Step(5180); goto B5180 end else begin D.Step(5174); goto B5174 end;
  B5174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5178;
    D.Enter(17,D.Frame^);
    Exit;
  B5178:
    begin D.Step(5268); goto B5268 end;
  B5180:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 31);
    if v2=0 then begin D.Step(5192); goto B5192 end else begin D.Step(5186); goto B5186 end;
  B5186:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5190;
    D.Enter(18,D.Frame^);
    Exit;
  B5190:
    begin D.Step(5268); goto B5268 end;
  B5192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 43);
    if v2=0 then begin D.Step(5204); goto B5204 end else begin D.Step(5198); goto B5198 end;
  B5198:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5202;
    D.Enter(19,D.Frame^);
    Exit;
  B5202:
    begin D.Step(5268); goto B5268 end;
  B5204:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 43);
    if v2=0 then begin D.Step(5216); goto B5216 end else begin D.Step(5210); goto B5210 end;
  B5210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5214;
    D.Enter(20,D.Frame^);
    Exit;
  B5214:
    begin D.Step(5268); goto B5268 end;
  B5216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 49);
    if v2=0 then begin D.Step(5228); goto B5228 end else begin D.Step(5222); goto B5222 end;
  B5222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5226;
    D.Enter(21,D.Frame^);
    Exit;
  B5226:
    begin D.Step(5268); goto B5268 end;
  B5228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 51);
    if v2=0 then begin D.Step(5240); goto B5240 end else begin D.Step(5234); goto B5234 end;
  B5234:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5238;
    D.Enter(22,D.Frame^);
    Exit;
  B5238:
    begin D.Step(5268); goto B5268 end;
  B5240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 78);
    if v2=0 then begin D.Step(5252); goto B5252 end else begin D.Step(5246); goto B5246 end;
  B5246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5250;
    D.Enter(23,D.Frame^);
    Exit;
  B5250:
    begin D.Step(5268); goto B5268 end;
  B5252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 80);
    if v2=0 then begin D.Step(5264); goto B5264 end else begin D.Step(5258); goto B5258 end;
  B5258:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5262;
    D.Enter(24,D.Frame^);
    Exit;
  B5262:
    begin D.Step(5268); goto B5268 end;
  B5264:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5268;
    D.Enter(25,D.Frame^);
    Exit;
  B5268:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(5281); goto B5281 end else begin D.Step(5276); goto B5276 end;
  B5276:
    D.ResultWord(51);
    PC := 5281;
    D.Invoke(D.Target(4),10);
    Exit;
  B5281:
    PC := 5284;
    D.Invoke(D.Target(4),1);
    Exit;
  B5284:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B5285;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      5285: goto B5285;
    else D.Trap('invalid continuation') end;
  B5285:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Global(14)];
    if (v4<0) or (v4>511) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    v6 := D.Global(14);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(13)];
    v8 := D.Words[D.Global(14)];
    if (v8<0) or (v8>511) then D.Trap('range');
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(v9);
    v10 := D.Global(14);
    Inc(D.Words[D.Check(v10)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B5312, B5321, B5326, B5345, B5348, B5364, B5366, B5382, B5384, B5399, B5401, B5418, B5423, B5427, B5429, B5432;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5312: goto B5312;
      5321: goto B5321;
      5326: goto B5326;
      5345: goto B5345;
      5348: goto B5348;
      5364: goto B5364;
      5366: goto B5366;
      5382: goto B5382;
      5384: goto B5384;
      5399: goto B5399;
      5401: goto B5401;
      5418: goto B5418;
      5423: goto B5423;
      5427: goto B5427;
      5429: goto B5429;
      5432: goto B5432;
    else D.Trap('invalid continuation') end;
  B5312:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+237;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    begin D.Step(5321); goto B5321 end;
  B5321:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(5432); goto B5432 end else begin D.Step(5326); goto B5326 end;
  B5326:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := Ord((v6>=0) and (v6<=3));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(5429); goto B5429 end else begin D.Step(5345); goto B5345 end;
  B5345:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5348:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 5364;
    D.Invoke(D.Target(8),3);
    Exit;
  B5364:
    begin D.Step(5321); goto B5321 end;
  B5366:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 5382;
    D.Invoke(D.Target(8),3);
    Exit;
  B5382:
    begin D.Step(5321); goto B5321 end;
  B5384:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    PC := 5399;
    D.Invoke(D.Target(8),5);
    Exit;
  B5399:
    begin D.Step(5321); goto B5321 end;
  B5401:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>511) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v6);
    PC := 5418;
    D.Invoke(D.Target(6),33);
    Exit;
  B5418:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 5423;
    D.Invoke(D.Target(6),39);
    Exit;
  B5423:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5427;
    D.Invoke(D.Target(8),5);
    Exit;
  B5427:
    begin D.Step(5321); goto B5321 end;
  B5429:
    v1 := D.Argument();
    begin D.Step(5321); goto B5321 end;
  B5432:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B5435, B5455, B5458, B5463, B5469, B5473, B5475, B5481, B5485, B5489, B5493, B5494, B5500, B5506, B5510, B5514, B5518, B5519, B5525, B5531, B5537, B5541, B5545, B5549, B5550, B5556, B5561, B5562, B5567, B5573, B5577, B5579, B5584, B5587, B5588, B5594, B5599, B5602, B5603, B5609, B5614, B5617, B5622, B5624, B5630, B5634, B5639, B5640, B5646, B5650, B5651, B5657, B5661, B5662, B5667, B5668, B5673, B5674, B5680, B5685, B5686, B5694, B5700, B5704, B5705, B5711, B5716, B5717, B5718;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      5435: goto B5435;
      5455: goto B5455;
      5458: goto B5458;
      5463: goto B5463;
      5469: goto B5469;
      5473: goto B5473;
      5475: goto B5475;
      5481: goto B5481;
      5485: goto B5485;
      5489: goto B5489;
      5493: goto B5493;
      5494: goto B5494;
      5500: goto B5500;
      5506: goto B5506;
      5510: goto B5510;
      5514: goto B5514;
      5518: goto B5518;
      5519: goto B5519;
      5525: goto B5525;
      5531: goto B5531;
      5537: goto B5537;
      5541: goto B5541;
      5545: goto B5545;
      5549: goto B5549;
      5550: goto B5550;
      5556: goto B5556;
      5561: goto B5561;
      5562: goto B5562;
      5567: goto B5567;
      5573: goto B5573;
      5577: goto B5577;
      5579: goto B5579;
      5584: goto B5584;
      5587: goto B5587;
      5588: goto B5588;
      5594: goto B5594;
      5599: goto B5599;
      5602: goto B5602;
      5603: goto B5603;
      5609: goto B5609;
      5614: goto B5614;
      5617: goto B5617;
      5622: goto B5622;
      5624: goto B5624;
      5630: goto B5630;
      5634: goto B5634;
      5639: goto B5639;
      5640: goto B5640;
      5646: goto B5646;
      5650: goto B5650;
      5651: goto B5651;
      5657: goto B5657;
      5661: goto B5661;
      5662: goto B5662;
      5667: goto B5667;
      5668: goto B5668;
      5673: goto B5673;
      5674: goto B5674;
      5680: goto B5680;
      5685: goto B5685;
      5686: goto B5686;
      5694: goto B5694;
      5700: goto B5700;
      5704: goto B5704;
      5705: goto B5705;
      5711: goto B5711;
      5716: goto B5716;
      5717: goto B5717;
      5718: goto B5718;
    else D.Trap('invalid continuation') end;
  B5435:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+241;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (1));
    v7 := Ord((v6>=0) and (v6<=7));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(5717); goto B5717 end else begin D.Step(5455); goto B5455 end;
  B5455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5458:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5473); goto B5473 end end else begin D.Step(5463); goto B5463 end;
  B5463:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5473); goto B5473 end end else begin D.Step(5469); goto B5469 end;
  B5469:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    begin D.Step(5473); goto B5473 end;
  B5473:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5494); goto B5494 end else begin D.Step(5475); goto B5475 end;
  B5475:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5481;
    D.Invoke(D.Target(8),2);
    Exit;
  B5481:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5485;
    D.Invoke(D.Target(6),32);
    Exit;
  B5485:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5489;
    D.Invoke(D.Target(6),34);
    Exit;
  B5489:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 5493;
    D.Enter(27,D.Frame^);
    Exit;
  B5493:
    D.ReturnFrame();
    Exit;
  B5494:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5519); goto B5519 end else begin D.Step(5500); goto B5500 end;
  B5500:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5506;
    D.Invoke(D.Target(8),2);
    Exit;
  B5506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5510;
    D.Invoke(D.Target(6),32);
    Exit;
  B5510:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5514;
    D.Invoke(D.Target(6),34);
    Exit;
  B5514:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 5518;
    D.Enter(27,D.Frame^);
    Exit;
  B5518:
    D.ReturnFrame();
    Exit;
  B5519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(5550); goto B5550 end else begin D.Step(5525); goto B5525 end;
  B5525:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 5531;
    D.Invoke(D.Target(8),2);
    Exit;
  B5531:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 5537;
    D.Invoke(D.Target(6),32);
    Exit;
  B5537:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5541;
    D.Invoke(D.Target(6),32);
    Exit;
  B5541:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5545;
    D.Invoke(D.Target(6),34);
    Exit;
  B5545:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 5549;
    D.Enter(27,D.Frame^);
    Exit;
  B5549:
    D.ReturnFrame();
    Exit;
  B5550:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5718); goto B5718 end else begin D.Step(5556); goto B5556 end;
  B5556:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(4);
    D.ResultWord(v2);
    PC := 5561;
    D.Enter(27,D.Frame^);
    Exit;
  B5561:
    D.ReturnFrame();
    Exit;
  B5562:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5577); goto B5577 end end else begin D.Step(5567); goto B5567 end;
  B5567:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5577); goto B5577 end end else begin D.Step(5573); goto B5573 end;
  B5573:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    begin D.Step(5577); goto B5577 end;
  B5577:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5588); goto B5588 end else begin D.Step(5579); goto B5579 end;
  B5579:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 5584;
    D.Invoke(D.Target(6),18);
    Exit;
  B5584:
    PC := 5587;
    D.Invoke(D.Target(6),54);
    Exit;
  B5587:
    D.ReturnFrame();
    Exit;
  B5588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(5603); goto B5603 end else begin D.Step(5594); goto B5594 end;
  B5594:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 5599;
    D.Invoke(D.Target(6),18);
    Exit;
  B5599:
    PC := 5602;
    D.Invoke(D.Target(6),54);
    Exit;
  B5602:
    D.ReturnFrame();
    Exit;
  B5603:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(5624); goto B5624 end else begin D.Step(5609); goto B5609 end;
  B5609:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 5614;
    D.Invoke(D.Target(6),18);
    Exit;
  B5614:
    PC := 5617;
    D.Invoke(D.Target(6),54);
    Exit;
  B5617:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5622;
    D.Invoke(D.Target(6),18);
    Exit;
  B5622:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ReturnFrame();
    Exit;
  B5624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5640); goto B5640 end else begin D.Step(5630); goto B5630 end;
  B5630:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5634;
    D.Invoke(D.Target(7),14);
    Exit;
  B5634:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 5639;
    D.Enter(27,D.Frame^);
    Exit;
  B5639:
    D.ReturnFrame();
    Exit;
  B5640:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 6);
    if v3=0 then begin D.Step(5718); goto B5718 end else begin D.Step(5646); goto B5646 end;
  B5646:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5650;
    D.Invoke(D.Target(7),14);
    Exit;
  B5650:
    D.ReturnFrame();
    Exit;
  B5651:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(5662); goto B5662 end else begin D.Step(5657); goto B5657 end;
  B5657:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 5661;
    D.Invoke(D.Target(7),3);
    Exit;
  B5661:
    D.ReturnFrame();
    Exit;
  B5662:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 5667;
    D.Enter(27,D.Frame^);
    Exit;
  B5667:
    D.ReturnFrame();
    Exit;
  B5668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 5673;
    D.Enter(27,D.Frame^);
    Exit;
  B5673:
    D.ReturnFrame();
    Exit;
  B5674:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(5718); goto B5718 end else begin D.Step(5680); goto B5680 end;
  B5680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 5685;
    D.Enter(27,D.Frame^);
    Exit;
  B5685:
    D.ReturnFrame();
    Exit;
  B5686:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    PC := 5694;
    D.Invoke(D.Target(1),5);
    Exit;
  B5694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.Step(5705); goto B5705 end else begin D.Step(5700); goto B5700 end;
  B5700:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 5704;
    D.Invoke(D.Target(7),8);
    Exit;
  B5704:
    D.ReturnFrame();
    Exit;
  B5705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5711;
    D.Invoke(D.Target(1),17);
    Exit;
  B5711:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 5716;
    D.Invoke(D.Target(6),56);
    Exit;
  B5716:
    D.ReturnFrame();
    Exit;
  B5717:
    v1 := D.Argument();
    begin D.Step(5718); goto B5718 end;
  B5718:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B5719, B5730, B5733, B5737, B5743, B5747, B5751, B5756, B5759, B5763, B5768, B5770, B5774, B5779, B5782, B5787, B5788, B5794, B5801;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5719: goto B5719;
      5730: goto B5730;
      5733: goto B5733;
      5737: goto B5737;
      5743: goto B5743;
      5747: goto B5747;
      5751: goto B5751;
      5756: goto B5756;
      5759: goto B5759;
      5763: goto B5763;
      5768: goto B5768;
      5770: goto B5770;
      5774: goto B5774;
      5779: goto B5779;
      5782: goto B5782;
      5787: goto B5787;
      5788: goto B5788;
      5794: goto B5794;
      5801: goto B5801;
    else D.Trap('invalid continuation') end;
  B5719:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(5788); goto B5788 end else begin D.Step(5730); goto B5730 end;
  B5730:
    PC := 5733;
    D.Invoke(D.Target(6),13);
    Exit;
  B5733:
    v1 := D.Argument();
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(5770); goto B5770 end else begin D.Step(5737); goto B5737 end;
  B5737:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5743;
    D.Invoke(D.Target(8),2);
    Exit;
  B5743:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5747;
    D.Invoke(D.Target(6),32);
    Exit;
  B5747:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5751;
    D.Invoke(D.Target(7),8);
    Exit;
  B5751:
    D.ResultWord(232);
    PC := 5756;
    D.Invoke(D.Target(6),9);
    Exit;
  B5756:
    PC := 5759;
    D.Invoke(D.Target(6),6);
    Exit;
  B5759:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 5763;
    D.Invoke(D.Target(6),33);
    Exit;
  B5763:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5768;
    D.Invoke(D.Target(8),3);
    Exit;
  B5768:
    begin D.Step(5782); goto B5782 end;
  B5770:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5774;
    D.Invoke(D.Target(7),8);
    Exit;
  B5774:
    D.ResultWord(232);
    PC := 5779;
    D.Invoke(D.Target(6),9);
    Exit;
  B5779:
    PC := 5782;
    D.Invoke(D.Target(6),6);
    Exit;
  B5782:
    D.ResultWord(206);
    PC := 5787;
    D.Invoke(D.Target(6),9);
    Exit;
  B5787:
    D.ReturnFrame();
    Exit;
  B5788:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5794;
    D.Invoke(D.Target(1),17);
    Exit;
  B5794:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5801;
    D.Invoke(D.Target(6),42);
    Exit;
  B5801:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B5802;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5802: goto B5802;
    else D.Trap('invalid continuation') end;
  B5802:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B5808, B5823, B5831, B5833, B5841, B5847, B5855, B5860, B5867, B5876, B5878, B5882, B5885, B5908, B5910, B5919, B5922, B5925, B5934, B5937, B5939, B5947, B5952;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5808: goto B5808;
      5823: goto B5823;
      5831: goto B5831;
      5833: goto B5833;
      5841: goto B5841;
      5847: goto B5847;
      5855: goto B5855;
      5860: goto B5860;
      5867: goto B5867;
      5876: goto B5876;
      5878: goto B5878;
      5882: goto B5882;
      5885: goto B5885;
      5908: goto B5908;
      5910: goto B5910;
      5919: goto B5919;
      5922: goto B5922;
      5925: goto B5925;
      5934: goto B5934;
      5937: goto B5937;
      5939: goto B5939;
      5947: goto B5947;
      5952: goto B5952;
    else D.Trap('invalid continuation') end;
  B5808:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    PC := 5823;
    D.Invoke(D.Target(4),1);
    Exit;
  B5823:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 = 51);
    if v2=0 then begin D.Step(5833); goto B5833 end else begin D.Step(5831); goto B5831 end;
  B5831:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B5833:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(5910); goto B5910 end else begin D.Step(5841); goto B5841 end;
  B5841:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 9;
    PC := 5847;
    D.Invoke(D.Target(4),1);
    Exit;
  B5847:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 <> 54);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5876); goto B5876 end end else begin D.Step(5855); goto B5855 end;
  B5855:
    v1 := D.ExternalWord(D.Target(4),2);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(5876); goto B5876 end end else begin D.Step(5860); goto B5860 end;
  B5860:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord(v1 <= 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5876); goto B5876 end end else begin D.Step(5867); goto B5867 end;
  B5867:
    v1 := D.ExternalWord(D.Target(4),3);
    v2 := Ord(v1 > 99999);
    D.ResultWord(v2);
    begin D.Step(5876); goto B5876 end;
  B5876:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5885); goto B5885 end else begin D.Step(5878); goto B5878 end;
  B5878:
    D.ResultWord(4);
    PC := 5882;
    D.Invoke(D.Target(4),9);
    Exit;
  B5882:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(5885); goto B5885 end;
  B5885:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    if (v6<0) or (v6>20) then D.Trap('range');
    v7 := D.ExternalWord(D.Target(4),3);
    D.Words[D.Check(Int64(v4)+(v6))] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    Inc(D.Words[D.Check(v8)],1);
    PC := 5908;
    D.Invoke(D.Target(4),1);
    Exit;
  B5908:
    begin D.Step(5925); goto B5925 end;
  B5910:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 5919;
    D.Invoke(D.Target(3),1);
    Exit;
  B5919:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5922;
    D.Enter(29,D.Frame^);
    Exit;
  B5922:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5925); goto B5925 end;
  B5925:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 <> 46);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5939); goto B5939 end else begin D.Step(5934); goto B5934 end;
  B5934:
    PC := 5937;
    D.Invoke(D.Target(4),1);
    Exit;
  B5937:
    begin D.Step(5833); goto B5833 end;
  B5939:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(5952); goto B5952 end else begin D.Step(5947); goto B5947 end;
  B5947:
    D.ResultWord(51);
    PC := 5952;
    D.Invoke(D.Target(4),10);
    Exit;
  B5952:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B5954, B5970, B5976, B5981, B5990, B5998, B6005, B6011, B6016, B6027, B6031, B6042, B6046, B6051, B6062, B6071, B6076, B6080, B6084, B6088, B6101, B6105, B6118, B6121, B6122, B6127;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5954: goto B5954;
      5970: goto B5970;
      5976: goto B5976;
      5981: goto B5981;
      5990: goto B5990;
      5998: goto B5998;
      6005: goto B6005;
      6011: goto B6011;
      6016: goto B6016;
      6027: goto B6027;
      6031: goto B6031;
      6042: goto B6042;
      6046: goto B6046;
      6051: goto B6051;
      6062: goto B6062;
      6071: goto B6071;
      6076: goto B6076;
      6080: goto B6080;
      6084: goto B6084;
      6088: goto B6088;
      6101: goto B6101;
      6105: goto B6105;
      6118: goto B6118;
      6121: goto B6121;
      6122: goto B6122;
      6127: goto B6127;
    else D.Trap('invalid continuation') end;
  B5954:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+12)] := v4;
    PC := 5970;
    D.Invoke(D.Target(4),1);
    Exit;
  B5970:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(4)<32) and Odd(Cardinal(v2) shr (4 and 31)));
    if v3=0 then begin D.Step(5981); goto B5981 end else begin D.Step(5976); goto B5976 end;
  B5976:
    D.ResultWord(48);
    PC := 5981;
    D.Invoke(D.Target(4),9);
    Exit;
  B5981:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 5990;
    D.Invoke(D.Target(1),8);
    Exit;
  B5990:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(6122); goto B6122 end else begin D.Step(5998); goto B5998 end;
  B5998:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6005;
    D.Enter(32,D.Frame^);
    Exit;
  B6005:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 6011;
    D.Enter(30,D.Frame^);
    Exit;
  B6011:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(6118); goto B6118 end else begin D.Step(6016); goto B6016 end;
  B6016:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(5) * (v1));
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+10)] := v3;
    D.ResultWord(186);
    PC := 6027;
    D.Invoke(D.Target(6),9);
    Exit;
  B6027:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6031;
    D.Invoke(D.Target(6),8);
    Exit;
  B6031:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(6071); goto B6071 end else begin D.Step(6042); goto B6042 end;
  B6042:
    D.ResultWord(1);
    PC := 6046;
    D.Invoke(D.Target(6),40);
    Exit;
  B6046:
    D.ResultWord(176);
    PC := 6051;
    D.Invoke(D.Target(6),9);
    Exit;
  B6051:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    if (v2<0) or (v2>20) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(0);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 6062;
    D.Invoke(D.Target(5),10);
    Exit;
  B6062:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(6042); goto B6042 end else begin D.Step(6071); goto B6071 end;
  B6071:
    D.ResultWord(187);
    PC := 6076;
    D.Invoke(D.Target(6),9);
    Exit;
  B6076:
    D.ResultWord(1);
    PC := 6080;
    D.Invoke(D.Target(6),8);
    Exit;
  B6080:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6084;
    D.Invoke(D.Target(6),8);
    Exit;
  B6084:
    D.ResultWord(7);
    PC := 6088;
    D.Invoke(D.Target(6),8);
    Exit;
  B6088:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],8);
    D.Words[D.Check(D.Frame^+11)] := 1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(6118); goto B6118 end else begin D.Step(6101); goto B6101 end;
  B6101:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 6105;
    D.Invoke(D.Target(6),8);
    Exit;
  B6105:
    v1 := D.Check(D.Frame^+10);
    Dec(D.Words[D.Check(v1)],3);
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(6101); goto B6101 end else begin D.Step(6118); goto B6118 end;
  B6118:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 6121;
    D.Enter(28,D.Frame^);
    Exit;
  B6121:
    D.ReturnFrame();
    Exit;
  B6122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 6127;
    D.Enter(30,D.Frame^);
    Exit;
  B6127:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B6128, B6146, B6160, B6165, B6166, B6169, B6175, B6182, B6187, B6195, B6200, B6208, B6212, B6217, B6223, B6228, B6234, B6239, B6244, B6249, B6252, B6257, B6264, B6268, B6273, B6279, B6284, B6286, B6292, B6297, B6306, B6311, B6314, B6318, B6325, B6330, B6334, B6339, B6342, B6345, B6350, B6354, B6356, B6361, B6365, B6367, B6371, B6373, B6378, B6382, B6384, B6389, B6393, B6395, B6399, B6402;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      6128: goto B6128;
      6146: goto B6146;
      6160: goto B6160;
      6165: goto B6165;
      6166: goto B6166;
      6169: goto B6169;
      6175: goto B6175;
      6182: goto B6182;
      6187: goto B6187;
      6195: goto B6195;
      6200: goto B6200;
      6208: goto B6208;
      6212: goto B6212;
      6217: goto B6217;
      6223: goto B6223;
      6228: goto B6228;
      6234: goto B6234;
      6239: goto B6239;
      6244: goto B6244;
      6249: goto B6249;
      6252: goto B6252;
      6257: goto B6257;
      6264: goto B6264;
      6268: goto B6268;
      6273: goto B6273;
      6279: goto B6279;
      6284: goto B6284;
      6286: goto B6286;
      6292: goto B6292;
      6297: goto B6297;
      6306: goto B6306;
      6311: goto B6311;
      6314: goto B6314;
      6318: goto B6318;
      6325: goto B6325;
      6330: goto B6330;
      6334: goto B6334;
      6339: goto B6339;
      6342: goto B6342;
      6345: goto B6345;
      6350: goto B6350;
      6354: goto B6354;
      6356: goto B6356;
      6361: goto B6361;
      6365: goto B6365;
      6367: goto B6367;
      6371: goto B6371;
      6373: goto B6373;
      6378: goto B6378;
      6382: goto B6382;
      6384: goto B6384;
      6389: goto B6389;
      6393: goto B6393;
      6395: goto B6395;
      6399: goto B6399;
      6402: goto B6402;
    else D.Trap('invalid continuation') end;
  B6128:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Reserve(21);
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v7);
    PC := 6146;
    D.Invoke(D.Target(1),5);
    Exit;
  B6146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := Ord(v5 = 2);
    if v6=0 then begin D.Step(6166); goto B6166 end else begin D.Step(6160); goto B6160 end;
  B6160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 6165;
    D.Enter(26,D.Frame^);
    Exit;
  B6165:
    D.ReturnFrame();
    Exit;
  B6166:
    PC := 6169;
    D.Invoke(D.Target(6),13);
    Exit;
  B6169:
    v1 := D.Argument();
    v2 := Ord(v1 <> 0);
    D.Words[D.Check(D.Frame^+5)] := v2;
    if v2=0 then begin D.Step(6182); goto B6182 end else begin D.Step(6175); goto B6175 end;
  B6175:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6182;
    D.Invoke(D.Target(6),15);
    Exit;
  B6182:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 6187;
    D.Invoke(D.Target(1),10);
    Exit;
  B6187:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(6257); goto B6257 end else begin D.Step(6195); goto B6195 end;
  B6195:
    v1 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    PC := 6200;
    D.Invoke(D.Target(8),4);
    Exit;
  B6200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 6208;
    D.Invoke(D.Target(6),38);
    Exit;
  B6208:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 6212;
    D.Invoke(D.Target(6),32);
    Exit;
  B6212:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 6217;
    D.Invoke(D.Target(6),38);
    Exit;
  B6217:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 6223;
    D.Invoke(D.Target(6),32);
    Exit;
  B6223:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6228;
    D.Invoke(D.Target(6),40);
    Exit;
  B6228:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 6234;
    D.Invoke(D.Target(6),32);
    Exit;
  B6234:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 6239;
    D.Invoke(D.Target(6),38);
    Exit;
  B6239:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 6244;
    D.Invoke(D.Target(6),40);
    Exit;
  B6244:
    D.ResultWord(136);
    PC := 6249;
    D.Invoke(D.Target(6),9);
    Exit;
  B6249:
    PC := 6252;
    D.Invoke(D.Target(6),6);
    Exit;
  B6252:
    D.ResultWord(2);
    D.ResultWord(2);
    PC := 6257;
    D.Invoke(D.Target(6),39);
    Exit;
  B6257:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6264;
    D.Enter(32,D.Frame^);
    Exit;
  B6264:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+10)];
    if v2=0 then begin D.Step(6273); goto B6273 end else begin D.Step(6268); goto B6268 end;
  B6268:
    D.ResultWord(58);
    PC := 6273;
    D.Invoke(D.Target(4),9);
    Exit;
  B6273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(6286); goto B6286 end else begin D.Step(6279); goto B6279 end;
  B6279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6284;
    D.Enter(31,D.Frame^);
    Exit;
  B6284:
    begin D.Step(6339); goto B6339 end;
  B6286:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(3)<32) and Odd(Cardinal(v2) shr (3 and 31)));
    if v3=0 then begin D.Step(6297); goto B6297 end else begin D.Step(6292); goto B6292 end;
  B6292:
    D.ResultWord(48);
    PC := 6297;
    D.Invoke(D.Target(4),9);
    Exit;
  B6297:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 4);
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 6306;
    D.Invoke(D.Target(1),8);
    Exit;
  B6306:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(6334); goto B6334 end else begin D.Step(6311); goto B6311 end;
  B6311:
    PC := 6314;
    D.Invoke(D.Target(6),13);
    Exit;
  B6314:
    v1 := D.Argument();
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(6330); goto B6330 end else begin D.Step(6318); goto B6318 end;
  B6318:
    v1 := D.Check(D.Frame^+12);
    v2 := D.Check(D.Frame^+13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6325;
    D.Invoke(D.Target(6),15);
    Exit;
  B6325:
    D.ResultWord(45);
    PC := 6330;
    D.Invoke(D.Target(4),9);
    Exit;
  B6330:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 6334;
    D.Invoke(D.Target(6),34);
    Exit;
  B6334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6339;
    D.Enter(30,D.Frame^);
    Exit;
  B6339:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 6342;
    D.Enter(28,D.Frame^);
    Exit;
  B6342:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if v1=0 then begin D.Step(6373); goto B6373 end else begin D.Step(6345); goto B6345 end;
  B6345:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(6356); goto B6356 end else begin D.Step(6350); goto B6350 end;
  B6350:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 6354;
    D.Enter(11,D.Frame^);
    Exit;
  B6354:
    begin D.Step(6399); goto B6399 end;
  B6356:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(6367); goto B6367 end else begin D.Step(6361); goto B6361 end;
  B6361:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6365;
    D.Enter(11,D.Frame^);
    Exit;
  B6365:
    begin D.Step(6399); goto B6399 end;
  B6367:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6371;
    D.Enter(11,D.Frame^);
    Exit;
  B6371:
    begin D.Step(6399); goto B6399 end;
  B6373:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(6384); goto B6384 end else begin D.Step(6378); goto B6378 end;
  B6378:
    D.ResultWord(2);
    PC := 6382;
    D.Invoke(D.Target(6),14);
    Exit;
  B6382:
    begin D.Step(6399); goto B6399 end;
  B6384:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(6395); goto B6395 end else begin D.Step(6389); goto B6389 end;
  B6389:
    D.ResultWord(1);
    PC := 6393;
    D.Invoke(D.Target(6),14);
    Exit;
  B6393:
    begin D.Step(6399); goto B6399 end;
  B6395:
    D.ResultWord(1);
    PC := 6399;
    D.Invoke(D.Target(6),14);
    Exit;
  B6399:
    PC := 6402;
    D.Invoke(D.Target(4),1);
    Exit;
  B6402:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6403, B6406;
  begin
    case PC of
      6403: goto B6403;
      6406: goto B6406;
    else D.Trap('invalid continuation') end;
  B6403:
    D.Words[D.Global(4)] := 2147483520;
    PC := 6406;
    D.Enter(10,D.Frame^);
    Exit;
  B6406:
    D.Words[D.Global(14)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    132..163: Routine4;
    172..207: Routine5;
    223..223: Routine6;
    240..285: Routine7;
    301..311: Routine8;
    320..343: Routine9;
    345..865: Routine10;
    866..900: Routine11;
    901..984: Routine12;
    988..1054: Routine13;
    1058..1061: Routine14;
    1065..1208: Routine15;
    1210..1284: Routine16;
    1285..1750: Routine17;
    1755..2198: Routine17_1;
    2204..2283: Routine17_2;
    2285..2862: Routine18;
    2866..2866: Routine18_1;
    2867..3380: Routine19;
    3381..3412: Routine20;
    3413..3607: Routine21;
    3608..3690: Routine22;
    3692..4154: Routine23;
    4159..4567: Routine23_1;
    4568..4594: Routine23_2;
    4595..4810: Routine24;
    4811..5142: Routine25;
    5143..5284: Routine26;
    5285..5285: Routine27;
    5312..5432: Routine28;
    5435..5718: Routine29;
    5719..5801: Routine30;
    5802..5802: Routine31;
    5808..5952: Routine32;
    5954..6127: Routine1;
    6128..6402: Routine2;
    6403..6406: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
