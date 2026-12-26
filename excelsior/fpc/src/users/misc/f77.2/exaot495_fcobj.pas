unit ExAot495_fcObj;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcObj.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init495(var Image: TCodeModule);
procedure Run495(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init495(var Image: TCodeModule);
  const DataBytes: array[0..723] of Byte = (
    102,99,79,98,106,0,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,84,65,66,76,69,32,79,70,32,
    83,89,77,66,79,76,83,32,0,0,0,0,32,105,100,110,111,32,32,32,32,32,32,110,97,109,101,32,32,32,32,32,
    32,32,109,100,32,116,121,112,32,99,108,115,32,108,101,110,32,97,114,101,97,32,32,98,105,116,115,32,32,32,111,102,
    102,32,99,111,109,32,32,101,113,117,32,100,105,109,0,0,37,53,100,32,37,49,53,115,0,0,0,0,32,80,114,111,
    0,0,0,0,32,86,97,114,0,0,0,0,32,120,86,114,0,0,0,0,32,67,111,110,0,0,0,0,32,65,114,114,
    0,0,0,0,32,76,99,86,0,0,0,0,32,73,32,0,32,82,32,0,32,68,32,0,32,67,120,0,32,76,32,0,
    32,67,104,0,32,72,32,0,32,85,32,0,32,70,117,110,0,0,0,0,32,83,117,98,0,0,0,0,32,73,110,114,
    0,0,0,0,32,69,120,116,0,0,0,0,32,80,97,114,0,0,0,0,32,76,111,99,0,0,0,0,32,71,108,111,
    0,0,0,0,37,52,100,37,52,100,37,56,123,125,0,0,37,53,100,0,37,53,100,37,52,100,37,52,100,0,0,0,
    37,53,100,0,37,53,100,0,37,101,0,0,37,53,100,0,37,101,32,37,101,0,0,0,37,53,100,37,52,100,37,52,
    100,37,51,100,0,0,0,0,37,53,100,0,32,32,98,117,115,121,61,37,100,32,32,108,111,111,107,115,61,37,100,32,
    99,111,108,108,105,115,105,111,110,115,61,32,37,100,92,110,0,0,0,0,19,3,0,0,36,3,0,0,59,3,0,0,
    76,3,0,0,181,3,0,0,225,3,0,0,207,3,0,0,177,2,0,0,186,2,0,0,195,2,0,0,204,2,0,0,
    213,2,0,0,222,2,0,0,231,2,0,0,91,2,0,0,100,2,0,0,109,2,0,0,118,2,0,0,127,2,0,0,
    136,2,0,0,145,2,0,0,154,2,0,0,19,2,0,0,28,2,0,0,37,2,0,0,46,2,0,0,55,2,0,0,
    74,2,0,0,64,2,0,0,179,5,0,0,240,5,0,0,210,5,0,0,21,6,0,0,52,6,0,0,117,6,0,0,
    210,5,0,0,234,6,0,0,249,6,0,0,242,6,0,0,6,7,0,0,11,7,0,0,54,7,0,0,242,6,0,0,
    90,7,0,0,137,7,0,0,114,7,0,0,167,7,0,0,191,7,0,0,249,7,0,0,114,7,0,0,169,8,0,0,
    218,4,0,0,5,4,0,0,18,4,0,0,157,5,0,0,177,6,0,0,3,8,0,0,138,6,0,0,58,7,0,0,
    29,4,0,0,42,4,0,0,121,8,0,0,67,8,0,0,53,4,0,0,141,4,0,0,166,1,0,0,135,0,0,0,
    14,1,0,0,81,1,0,0,104,0,0,0,221,0,0,0,134,1,0,0,55,5,0,0,89,5,0,0,102,5,0,0,
    134,5,0,0,16,0,0,0,1,2,0,0,15,0,0,0,129,0,0,0,14,0,0,0,129,0,0,0,6,0,0,0,
    1,2,0,0,4,0,0,0,4,0,0,0,2,0,0,0,64,0,0,0);

  begin with Image do begin
    Name := 'fcObj'; Path := Name+'.pas';
    Pool := 143; Procs := 26; Code := Procs;
    Multi := 6; Extra := 1352;
    Globals := 24; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 493;
    Imports[1].Target := 718;
    Imports[2].Target := 36;
    Imports[3].Target := 41;
    Imports[4].Target := 498;
  end end;

procedure Run495(var PC: Integer; const D: TDirectContext);
  procedure Routine19;
  label B104, B106, B109, B128;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      104: goto B104;
      106: goto B106;
      109: goto B109;
      128: goto B128;
    else D.Trap('invalid continuation') end;
  B104:
    v1 := D.Argument();
    D.Store(v1);
    D.ResultWord(0);
    begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    D.Words[D.Global(11)] := 0;
    begin D.Step(109); goto B109 end;
  B109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(13)] := v3;
    v4 := D.Words[D.Global(10)];
    v5 := D.Words[D.Global(13)];
    v6 := D.Words[D.Global(11)];
    v7 := LongInt(RolDWord(Cardinal(v5),v6 and 31));
    v8 := v4 xor (v7);
    D.Words[D.Global(10)] := v8;
    v9 := D.Global(11);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Global(13)];
    v11 := Ord(v10=0);
    if v11=0 then begin D.Step(109); goto B109 end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Global(10)];
    v2 := v1 and (511);
    D.Words[D.Global(10)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B135, B144, B152, B159, B166, B170, B177, B188, B198, B200;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      135: goto B135;
      144: goto B144;
      152: goto B152;
      159: goto B159;
      166: goto B166;
      170: goto B170;
      177: goto B177;
      188: goto B188;
      198: goto B198;
      200: goto B200;
    else D.Trap('invalid continuation') end;
  B135:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(12);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 144;
    D.Enter(19,D.Frame^);
    Exit;
  B144:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Global(11)] := v3;
    D.Words[D.Check(D.Frame^+5)] := 13;
    begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(188); goto B188 end else begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1 > 482);
    if v2=0 then begin D.Step(170); goto B170 end else begin D.Step(166); goto B166 end;
  B166:
    D.ResultWord(13);
    PC := 170;
    D.Invoke(D.Target(4),8);
    Exit;
  B170:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(11)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 177;
    D.Invoke(D.Target(5),1);
    Exit;
  B177:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(11)];
    D.ForwardWords(v3,v4,v5);
    v6 := D.Global(8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(10)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  B188:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(7)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(200); goto B200 end else begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B200:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := v3 and (511);
    D.Words[D.Global(10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(10)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := v7 and (511);
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Global(9);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(152); goto B152 end;
  end;
  procedure Routine20;
  label B221, B227, B229, B236, B240, B250, B252;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      221: goto B221;
      227: goto B227;
      229: goto B229;
      236: goto B236;
      240: goto B240;
      250: goto B250;
      252: goto B252;
    else D.Trap('invalid continuation') end;
  B221:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 227;
    D.Enter(19,D.Frame^);
    Exit;
  B227:
    D.Words[D.Check(D.Frame^+5)] := 13;
    begin D.Step(229); goto B229 end;
  B229:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(240); goto B240 end else begin D.Step(236); goto B236 end;
  B236:
    D.ResultWord(512);
    D.ReturnFrame();
    Exit;
  B240:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Global(7)];
    D.CompareText(v4,v5,v6,v7);
    v8 := Ord(v6 = v7);
    if v8=0 then begin D.Step(252); goto B252 end else begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B252:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := v3 and (511);
    D.Words[D.Global(10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Global(10)];
    v7 := LongInt(Int64(v5) + (v6));
    v8 := v7 and (511);
    D.Words[D.Check(D.Frame^+5)] := v8;
    begin D.Step(229); goto B229 end;
  end;
  procedure Routine17;
  label B270, B285, B295, B305, B312, B317;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      270: goto B270;
      285: goto B285;
      295: goto B295;
      305: goto B305;
      312: goto B312;
      317: goto B317;
    else D.Trap('invalid continuation') end;
  B270:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>512) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v3)+(v4))];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(295); goto B295 end else begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(127);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B295:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>512) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(7)] := v3;
    D.Words[D.Global(11)] := 0;
    begin D.Step(305); goto B305 end;
  B305:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(317); goto B317 end else begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(305); goto B305 end;
  B317:
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Global(6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v7<0) or (v7>512) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    v9 := D.Words[D.Global(11)];
    D.ForwardWords(v5,v8,v9);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B337, B353, B354, B361, B366, B386;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      337: goto B337;
      353: goto B353;
      354: goto B354;
      361: goto B361;
      366: goto B366;
      386: goto B386;
    else D.Trap('invalid continuation') end;
  B337:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>512) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.Words[D.Global(7)] := v4;
    D.Words[D.Global(11)] := 0;
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(354); goto B354 end else begin D.Step(353); goto B353 end;
  B353:
    D.ReturnFrame();
    Exit;
  B354:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>15) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(366); goto B366 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(354); goto B354 end;
  B366:
    v1 := D.Global(11);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.Words[D.Global(11)] := v4;
    v5 := D.Words[D.Global(6)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>512) then D.Trap('range');
    v7 := LongInt(Int64(v5) + (v6));
    v8 := D.Words[D.Global(11)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 386;
    D.Invoke(D.Target(5),2);
    Exit;
  B386:
    v1 := D.Global(8);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B390, B404, B421;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      390: goto B390;
      404: goto B404;
      421: goto B421;
    else D.Trap('invalid continuation') end;
  B390:
    D.Reserve(2);
    D.Words[D.Global(9)] := 0;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(8)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 512;
    begin D.Step(404); goto B404 end;
  B404:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>512) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(404); goto B404 end else begin D.Step(421); goto B421 end;
  B421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B422, B454, B457, B460, B468, B471, B477, B489, B493, B507, B511, B516, B521, B523, B528, B531, B538, B540, B547, B549, B556, B558, B565, B567, B574, B576, B583, B585, B586, B589, B591, B600, B603, B610, B612, B619, B621, B628, B630, B637, B639, B646, B648, B655, B657, B664, B666, B673, B675, B679, B686, B689, B696, B698, B705, B707, B714, B716, B723, B725, B732, B734, B741, B743, B750, B752, B756, B775, B779, B784, B787, B800, B804, B823, B827, B840, B844, B848, B851, B853, B866, B870, B875, B878, B880, B893, B897, B902, B905, B907, B920, B924, B929, B945, B949, B971;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      422: goto B422;
      454: goto B454;
      457: goto B457;
      460: goto B460;
      468: goto B468;
      471: goto B471;
      477: goto B477;
      489: goto B489;
      493: goto B493;
      507: goto B507;
      511: goto B511;
      516: goto B516;
      521: goto B521;
      523: goto B523;
      528: goto B528;
      531: goto B531;
      538: goto B538;
      540: goto B540;
      547: goto B547;
      549: goto B549;
      556: goto B556;
      558: goto B558;
      565: goto B565;
      567: goto B567;
      574: goto B574;
      576: goto B576;
      583: goto B583;
      585: goto B585;
      586: goto B586;
      589: goto B589;
      591: goto B591;
      600: goto B600;
      603: goto B603;
      610: goto B610;
      612: goto B612;
      619: goto B619;
      621: goto B621;
      628: goto B628;
      630: goto B630;
      637: goto B637;
      639: goto B639;
      646: goto B646;
      648: goto B648;
      655: goto B655;
      657: goto B657;
      664: goto B664;
      666: goto B666;
      673: goto B673;
      675: goto B675;
      679: goto B679;
      686: goto B686;
      689: goto B689;
      696: goto B696;
      698: goto B698;
      705: goto B705;
      707: goto B707;
      714: goto B714;
      716: goto B716;
      723: goto B723;
      725: goto B725;
      732: goto B732;
      734: goto B734;
      741: goto B741;
      743: goto B743;
      750: goto B750;
      752: goto B752;
      756: goto B756;
      775: goto B775;
      779: goto B779;
      784: goto B784;
      787: goto B787;
      800: goto B800;
      804: goto B804;
      823: goto B823;
      827: goto B827;
      840: goto B840;
      844: goto B844;
      848: goto B848;
      851: goto B851;
      853: goto B853;
      866: goto B866;
      870: goto B870;
      875: goto B875;
      878: goto B878;
      880: goto B880;
      893: goto B893;
      897: goto B897;
      902: goto B902;
      905: goto B905;
      907: goto B907;
      920: goto B920;
      924: goto B924;
      929: goto B929;
      945: goto B945;
      949: goto B949;
      971: goto B971;
    else D.Trap('invalid continuation') end;
  B422:
    D.Reserve(9);
    v1 := D.Pool()+93;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Pool()+100;
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Pool()+107;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Pool()+115;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Pool()+2;
    D.ResultWord(v7);
    D.ResultWord(32);
    PC := 454;
    D.Invoke(D.Target(2),3);
    Exit;
  B454:
    PC := 457;
    D.Invoke(D.Target(2),4);
    Exit;
  B457:
    PC := 460;
    D.Invoke(D.Target(2),4);
    Exit;
  B460:
    v1 := D.Pool()+11;
    D.ResultWord(v1);
    D.ResultWord(66);
    PC := 468;
    D.Invoke(D.Target(2),3);
    Exit;
  B468:
    PC := 471;
    D.Invoke(D.Target(2),4);
    Exit;
  B471:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 512;
    begin D.Step(477); goto B477 end;
  B477:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>512) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin PC := 999; Exit end else begin D.Step(489); goto B489 end;
  B489:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 493;
    D.Enter(17,D.Frame^);
    Exit;
  B493:
    v1 := D.Pool()+28;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(8);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 507;
    D.Invoke(D.Target(2),12);
    Exit;
  B507:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 511;
    D.Enter(3,D.Frame^);
    Exit;
  B511:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin PC := 996; Exit end else begin D.Step(516); goto B516 end;
  B516:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 521;
    D.Enter(5,D.Frame^);
    Exit;
  B521:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 523;
    D.Enter(3,D.Frame^);
    Exit;
  B523:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(585); goto B585 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B531:
    v1 := D.Pool()+31;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 538;
    D.Invoke(D.Target(2),3);
    Exit;
  B538:
    begin D.Step(589); goto B589 end;
  B540:
    v1 := D.Pool()+33;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 547;
    D.Invoke(D.Target(2),3);
    Exit;
  B547:
    begin D.Step(589); goto B589 end;
  B549:
    v1 := D.Pool()+35;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 556;
    D.Invoke(D.Target(2),3);
    Exit;
  B556:
    begin D.Step(589); goto B589 end;
  B558:
    v1 := D.Pool()+37;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 565;
    D.Invoke(D.Target(2),3);
    Exit;
  B565:
    begin D.Step(589); goto B589 end;
  B567:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 574;
    D.Invoke(D.Target(2),3);
    Exit;
  B574:
    begin D.Step(589); goto B589 end;
  B576:
    v1 := D.Pool()+41;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 583;
    D.Invoke(D.Target(2),3);
    Exit;
  B583:
    begin D.Step(589); goto B589 end;
  B585:
    v1 := D.Argument();
    begin D.Step(586); goto B586 end;
  B586:
    D.Trap('TRAP 69');
    Exit;
  B589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 591;
    D.Enter(10,D.Frame^);
    Exit;
  B591:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(675); goto B675 end else begin D.Step(600); goto B600 end;
  B600:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B603:
    v1 := D.Pool()+43;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 610;
    D.Invoke(D.Target(2),3);
    Exit;
  B610:
    begin D.Step(679); goto B679 end;
  B612:
    v1 := D.Pool()+44;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 619;
    D.Invoke(D.Target(2),3);
    Exit;
  B619:
    begin D.Step(679); goto B679 end;
  B621:
    v1 := D.Pool()+45;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 628;
    D.Invoke(D.Target(2),3);
    Exit;
  B628:
    begin D.Step(679); goto B679 end;
  B630:
    v1 := D.Pool()+46;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 637;
    D.Invoke(D.Target(2),3);
    Exit;
  B637:
    begin D.Step(679); goto B679 end;
  B639:
    v1 := D.Pool()+47;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 646;
    D.Invoke(D.Target(2),3);
    Exit;
  B646:
    begin D.Step(679); goto B679 end;
  B648:
    v1 := D.Pool()+48;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 655;
    D.Invoke(D.Target(2),3);
    Exit;
  B655:
    begin D.Step(679); goto B679 end;
  B657:
    v1 := D.Pool()+49;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 664;
    D.Invoke(D.Target(2),3);
    Exit;
  B664:
    begin D.Step(679); goto B679 end;
  B666:
    v1 := D.Pool()+50;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 673;
    D.Invoke(D.Target(2),3);
    Exit;
  B673:
    begin D.Step(679); goto B679 end;
  B675:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B679:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord((v2>=0) and (v2<=6));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(752); goto B752 end else begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B689:
    v1 := D.Pool()+51;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 696;
    D.Invoke(D.Target(2),3);
    Exit;
  B696:
    begin D.Step(756); goto B756 end;
  B698:
    v1 := D.Pool()+53;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 705;
    D.Invoke(D.Target(2),3);
    Exit;
  B705:
    begin D.Step(756); goto B756 end;
  B707:
    v1 := D.Pool()+55;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 714;
    D.Invoke(D.Target(2),3);
    Exit;
  B714:
    begin D.Step(756); goto B756 end;
  B716:
    v1 := D.Pool()+57;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 723;
    D.Invoke(D.Target(2),3);
    Exit;
  B723:
    begin D.Step(756); goto B756 end;
  B725:
    v1 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 732;
    D.Invoke(D.Target(2),3);
    Exit;
  B732:
    begin D.Step(756); goto B756 end;
  B734:
    v1 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 741;
    D.Invoke(D.Target(2),3);
    Exit;
  B741:
    begin D.Step(756); goto B756 end;
  B743:
    v1 := D.Pool()+63;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 750;
    D.Invoke(D.Target(2),3);
    Exit;
  B750:
    begin D.Step(756); goto B756 end;
  B752:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B756:
    v1 := D.Pool()+65;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+4)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 775;
    D.Invoke(D.Target(2),12);
    Exit;
  B775:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 779;
    D.Enter(3,D.Frame^);
    Exit;
  B779:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin PC := 992; Exit end else begin D.Step(784); goto B784 end;
  B784:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B787:
    v1 := D.Pool()+68;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 800;
    D.Invoke(D.Target(2),12);
    Exit;
  B800:
    D.Release(1);
    begin PC := 996; Exit end;
  B804:
    v1 := D.Pool()+69;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.Store(v8);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 823;
    D.Invoke(D.Target(2),12);
    Exit;
  B823:
    D.Release(3);
    begin PC := 996; Exit end;
  B827:
    v1 := D.Pool()+72;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 840;
    D.Invoke(D.Target(2),12);
    Exit;
  B840:
    D.Release(1);
    begin PC := 996; Exit end;
  B844:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(851); goto B851 end end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 4);
    D.ResultWord(v2);
    begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Argument();
    if v1=0 then begin D.Step(870); goto B870 end else begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Pool()+73;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 866;
    D.Invoke(D.Target(2),12);
    Exit;
  B866:
    D.Release(1);
    begin PC := 996; Exit end;
  B870:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(878); goto B878 end end else begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 2);
    D.ResultWord(v2);
    begin D.Step(878); goto B878 end;
  B878:
    v1 := D.Argument();
    if v1=0 then begin D.Step(897); goto B897 end else begin D.Step(880); goto B880 end;
  B880:
    v1 := D.Pool()+74;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 893;
    D.Invoke(D.Target(2),12);
    Exit;
  B893:
    D.Release(1);
    begin PC := 996; Exit end;
  B897:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 5);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(905); goto B905 end end else begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 6);
    D.ResultWord(v2);
    begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Argument();
    if v1=0 then begin D.Step(924); goto B924 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Pool()+75;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 920;
    D.Invoke(D.Target(2),12);
    Exit;
  B920:
    D.Release(1);
    begin PC := 996; Exit end;
  B924:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin PC := 996; Exit end else begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Pool()+76;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Store(v6);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 945;
    D.Invoke(D.Target(2),12);
    Exit;
  B945:
    D.Release(2);
    begin PC := 996; Exit end;
  B949:
    v1 := D.Pool()+78;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    D.Store(v6);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+7)];
    D.Store(v8);
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Store(v10);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 971;
    D.Invoke(D.Target(2),12);
    Exit;
  B971:
    D.Release(4);
    begin PC := 996; Exit end;
  end;
  procedure Routine15_1;
  label B975, B988, B992, B993, B996, B999, B1009, B1026;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      975: goto B975;
      988: goto B988;
      992: goto B992;
      993: goto B993;
      996: goto B996;
      999: goto B999;
      1009: goto B1009;
      1026: goto B1026;
    else D.Trap('invalid continuation') end;
  B975:
    v1 := D.Pool()+82;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 988;
    D.Invoke(D.Target(2),12);
    Exit;
  B988:
    D.Release(1);
    begin D.Step(996); goto B996 end;
  B992:
    v1 := D.Argument();
    begin D.Step(993); goto B993 end;
  B993:
    D.Trap('TRAP 69');
    Exit;
  B996:
    PC := 999;
    D.Invoke(D.Target(2),4);
    Exit;
  B999:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin PC := 477; Exit end else begin D.Step(1009); goto B1009 end;
  B1009:
    v1 := D.Pool()+83;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(8)];
    D.Store(v3);
    v4 := D.Words[D.Global(12)];
    D.Store(v4);
    v5 := D.Words[D.Global(9)];
    D.Store(v5);
    D.ResultWord(v1);
    D.ResultWord(36);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 1026;
    D.Invoke(D.Target(2),12);
    Exit;
  B1026:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1029;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1029: goto B1029;
    else D.Trap('invalid continuation') end;
  B1029:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(15)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>512) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1042;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1042: goto B1042;
    else D.Trap('invalid continuation') end;
  B1042:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>512) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v4<0) or (v4>6) then D.Trap('range');
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1053;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1053: goto B1053;
    else D.Trap('invalid continuation') end;
  B1053:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>512) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1066;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1066: goto B1066;
    else D.Trap('invalid continuation') end;
  B1066:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>512) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if (v4<0) or (v4>7) then D.Trap('range');
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1077, B1106, B1110, B1116, B1120, B1126, B1131, B1136, B1142, B1148, B1153, B1158, B1164;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1077: goto B1077;
      1106: goto B1106;
      1110: goto B1110;
      1116: goto B1116;
      1120: goto B1120;
      1126: goto B1126;
      1131: goto B1131;
      1136: goto B1136;
      1142: goto B1142;
      1148: goto B1148;
      1153: goto B1153;
      1158: goto B1158;
      1164: goto B1164;
    else D.Trap('invalid continuation') end;
  B1077:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>255) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    v8 := v7 and (127);
    if (v8<0) or (v8>7) then D.Trap('range');
    D.Words[D.Check(Int64(v4)+0)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+0)] := 1;
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    v12 := Ord(v11 = 2);
    if v12=0 then begin D.Step(1110); goto B1110 end else begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B1110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.Step(1120); goto B1120 end else begin D.Step(1116); goto B1116 end;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B1120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(1164); goto B1164 end else begin D.Step(1126); goto B1126 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(5)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    if v4=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1142); goto B1142 end;
  B1142:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1153); goto B1153 end else begin D.Step(1148); goto B1148 end;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1131); goto B1131 end;
  B1158:
    D.ResultWord(777);
    PC := 1164;
    D.Invoke(D.Target(4),9);
    Exit;
  B1164:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1165, B1179, B1190, B1192, B1196, B1198, B1202, B1207, B1214, B1218, B1227, B1230, B1232, B1241;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1165: goto B1165;
      1179: goto B1179;
      1190: goto B1190;
      1192: goto B1192;
      1196: goto B1196;
      1198: goto B1198;
      1202: goto B1202;
      1207: goto B1207;
      1214: goto B1214;
      1218: goto B1218;
      1227: goto B1227;
      1230: goto B1230;
      1232: goto B1232;
      1241: goto B1241;
    else D.Trap('invalid continuation') end;
  B1165:
    D.Reserve(5);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 512;
    begin D.Step(1179); goto B1179 end;
  B1179:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>512) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(1232); goto B1232 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1192;
    D.Enter(3,D.Frame^);
    Exit;
  B1192:
    v1 := D.Argument();
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(1232); goto B1232 end else begin D.Step(1196); goto B1196 end;
  B1196:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1198;
    D.Enter(10,D.Frame^);
    Exit;
  B1198:
    v1 := D.Argument();
    v2 := Ord(v1 <> 7);
    if v2=0 then begin D.Step(1232); goto B1232 end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    PC := 1207;
    D.Enter(5,D.Frame^);
    Exit;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord((Cardinal(1)<32) and Odd(Cardinal(v2) shr (1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1232); goto B1232 end else begin D.Step(1214); goto B1214 end;
  B1214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1218;
    D.Enter(17,D.Frame^);
    Exit;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Check(D.Frame^+7);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (2));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 1227;
    D.Enter(13,D.Frame^);
    Exit;
  B1227:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1230;
    D.Enter(9,D.Frame^);
    Exit;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1232;
    D.Enter(8,D.Frame^);
    Exit;
  B1232:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1179); goto B1179 end else begin D.Step(1241); goto B1241 end;
  B1241:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1242, B1251, B1257, B1291, B1296, B1312, B1318, B1334;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1242: goto B1242;
      1251: goto B1251;
      1257: goto B1257;
      1291: goto B1291;
      1296: goto B1296;
      1312: goto B1312;
      1318: goto B1318;
      1334: goto B1334;
    else D.Trap('invalid continuation') end;
  B1242:
    D.Reserve(3);
    D.Words[D.Global(17)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    PC := 1251;
    D.Enter(21,D.Frame^);
    Exit;
  B1251:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 512;
    begin D.Step(1257); goto B1257 end;
  B1257:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>512) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>512) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(7);
    v5 := D.Words[D.Global(15)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>512) then D.Trap('range');
    D.Bytes[D.ByteIndex(v5,v6)] := Byte(5);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1257); goto B1257 end else begin D.Step(1291); goto B1291 end;
  B1291:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 255;
    begin D.Step(1296); goto B1296 end;
  B1296:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(1);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1312); goto B1312 end;
  B1312:
    D.Words[D.Check(D.Frame^+5)] := 73;
    D.Words[D.Check(D.Frame^+6)] := 78;
    begin D.Step(1318); goto B1318 end;
  B1318:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1318); goto B1318 end else begin D.Step(1334); goto B1334 end;
  B1334:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1335;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      1335: goto B1335;
    else D.Trap('invalid continuation') end;
  B1335:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 10+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.CopyWords(v4,v2,v3);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v5 := D.Check(D.Frame^+5);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Bytes[D.ByteIndex(v5,0)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    D.Bytes[D.ByteIndex(v8,1)] := Byte(v10);
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+3)];
    D.Bytes[D.ByteIndex(v11,2)] := Byte(v13);
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+4)];
    D.Bytes[D.ByteIndex(v14,3)] := Byte(v16);
    v17 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v17);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1369;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1369: goto B1369;
    else D.Trap('invalid continuation') end;
  B1369:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(RolDWord(Cardinal(v3),16 and 31));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    D.ResultWord(v6);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1382;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1382: goto B1382;
    else D.Trap('invalid continuation') end;
  B1382:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Check(D.Frame^+5);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Bytes[D.ByteIndex(v8,1)];
    D.Words[D.Check(Int64(v7)+2)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Bytes[D.ByteIndex(v11,2)];
    if (v12<0) or (v12>6) then D.Trap('range');
    D.Words[D.Check(Int64(v10)+3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := D.Bytes[D.ByteIndex(v14,3)];
    D.Words[D.Check(Int64(v13)+4)] := v15;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1414;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1414: goto B1414;
    else D.Trap('invalid continuation') end;
  B1414:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(RorDWord(Cardinal(v5),16 and 31));
    v7 := v6 and (65535);
    D.Words[D.Check(Int64(v4)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := v9 and (65535);
    D.Words[D.Check(Int64(v8)+0)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1437, B1451, B1456, B1459, B1465, B1470, B1490, B1496, B1501, B1520, B1526, B1531, B1553, B1557, B1563, B1568, B1588, B1594, B1599, B1621, B1642, B1648, B1653, B1657, B1659, B1663;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1437: goto B1437;
      1451: goto B1451;
      1456: goto B1456;
      1459: goto B1459;
      1465: goto B1465;
      1470: goto B1470;
      1490: goto B1490;
      1496: goto B1496;
      1501: goto B1501;
      1520: goto B1520;
      1526: goto B1526;
      1531: goto B1531;
      1553: goto B1553;
      1557: goto B1557;
      1563: goto B1563;
      1568: goto B1568;
      1588: goto B1588;
      1594: goto B1594;
      1599: goto B1599;
      1621: goto B1621;
      1642: goto B1642;
      1648: goto B1648;
      1653: goto B1653;
      1657: goto B1657;
      1659: goto B1659;
      1663: goto B1663;
    else D.Trap('invalid continuation') end;
  B1437:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+122;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 10+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.ResultWord(v7);
    PC := 1451;
    D.Enter(3,D.Frame^);
    Exit;
  B1451:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1659); goto B1659 end else begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1459:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1465;
    D.Invoke(D.Target(5),1);
    Exit;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1470;
    D.Enter(22,D.Frame^);
    Exit;
  B1470:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    begin D.Step(1663); goto B1663 end;
  B1490:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1496;
    D.Invoke(D.Target(5),1);
    Exit;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1501;
    D.Enter(22,D.Frame^);
    Exit;
  B1501:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    D.Words[D.Check(Int64(v9)+0)] := 0;
    begin D.Step(1663); goto B1663 end;
  B1520:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1526;
    D.Invoke(D.Target(5),1);
    Exit;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1531;
    D.Enter(22,D.Frame^);
    Exit;
  B1531:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 1553;
    D.Enter(23,D.Frame^);
    Exit;
  B1553:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    begin D.Step(1663); goto B1663 end;
  B1557:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1563;
    D.Invoke(D.Target(5),1);
    Exit;
  B1563:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1568;
    D.Enter(22,D.Frame^);
    Exit;
  B1568:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    begin D.Step(1663); goto B1663 end;
  B1588:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 1594;
    D.Invoke(D.Target(5),1);
    Exit;
  B1594:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1599;
    D.Enter(22,D.Frame^);
    Exit;
  B1599:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 1621;
    D.Enter(23,D.Frame^);
    Exit;
  B1621:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    if v13=0 then begin D.Step(1648); goto B1648 end else begin D.Step(1642); goto B1642 end;
  B1642:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1648); goto B1648 end;
  B1648:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(1663); goto B1663 end;
  B1653:
    D.ResultWord(14);
    PC := 1657;
    D.Invoke(D.Target(4),8);
    Exit;
  B1657:
    begin D.Step(1663); goto B1663 end;
  B1659:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1663:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    if (v3<0) or (v3>512) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1674, B1686, B1690, B1712;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1674: goto B1674;
      1686: goto B1686;
      1690: goto B1690;
      1712: goto B1712;
    else D.Trap('invalid continuation') end;
  B1674:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1686;
    D.Enter(13,D.Frame^);
    Exit;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1690;
    D.Enter(9,D.Frame^);
    Exit;
  B1690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 5;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+6)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+7)] := 0;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.ResultWord(v8);
    D.ResultWord(2);
    PC := 1712;
    D.Enter(2,D.Frame^);
    Exit;
  B1712:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1713, B1737, B1741, B1748, B1762, B1767, B1770, B1778, B1785, B1797, B1798, B1803, B1815, B1845, B1846, B1849;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      1713: goto B1713;
      1737: goto B1737;
      1741: goto B1741;
      1748: goto B1748;
      1762: goto B1762;
      1767: goto B1767;
      1770: goto B1770;
      1778: goto B1778;
      1785: goto B1785;
      1797: goto B1797;
      1798: goto B1798;
      1803: goto B1803;
      1815: goto B1815;
      1845: goto B1845;
      1846: goto B1846;
      1849: goto B1849;
    else D.Trap('invalid continuation') end;
  B1713:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+129;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(16)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>512) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := Ord(v7 = 2147483520);
    if v8=0 then begin D.Step(1741); goto B1741 end else begin D.Step(1737); goto B1737 end;
  B1737:
    D.ResultWord(15);
    PC := 1741;
    D.Invoke(D.Target(4),8);
    Exit;
  B1741:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1748;
    D.Enter(24,D.Frame^);
    Exit;
  B1748:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    PC := 1762;
    D.Enter(3,D.Frame^);
    Exit;
  B1762:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1845); goto B1845 end else begin D.Step(1767); goto B1767 end;
  B1767:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1770:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+7)] := 0;
    D.ReturnFrame();
    Exit;
  B1778:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    D.ReturnFrame();
    Exit;
  B1785:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1797;
    D.Enter(25,D.Frame^);
    Exit;
  B1797:
    D.ReturnFrame();
    Exit;
  B1798:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+6)] := v3;
    D.ReturnFrame();
    Exit;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (6));
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v5) + (7));
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v6);
    PC := 1815;
    D.Enter(25,D.Frame^);
    Exit;
  B1815:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v3)+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+5)] := v7;
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := Ord((Cardinal(31)<32) and Odd(Cardinal(v10) shr (31 and 31)));
    D.Words[D.Check(Int64(v9)+10)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := -(2);
    v15 := LongInt(RorDWord(Cardinal(v14),1 and 31));
    v16 := v13 and (v15);
    D.Words[D.Check(Int64(v12)+8)] := v16;
    D.ReturnFrame();
    Exit;
  B1845:
    v1 := D.Argument();
    begin D.Step(1846); goto B1846 end;
  B1846:
    D.Trap('TRAP 69');
    Exit;
  B1849:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1850, B1874, B1879, B1882, B1887, B1906, B1911, B1929, B1934, B1956, B1959, B1964, B1983, B1988, B2010, B2031, B2037, B2041, B2045, B2046, B2050;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1850: goto B1850;
      1874: goto B1874;
      1879: goto B1879;
      1882: goto B1882;
      1887: goto B1887;
      1906: goto B1906;
      1911: goto B1911;
      1929: goto B1929;
      1934: goto B1934;
      1956: goto B1956;
      1959: goto B1959;
      1964: goto B1964;
      1983: goto B1983;
      1988: goto B1988;
      2010: goto B2010;
      2031: goto B2031;
      2037: goto B2037;
      2041: goto B2041;
      2045: goto B2045;
      2046: goto B2046;
      2050: goto B2050;
    else D.Trap('invalid continuation') end;
  B1850:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+136;
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 10+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Global(16)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    if (v8<0) or (v8>512) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v6)+(v8))];
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+0)];
    D.ResultWord(v11);
    PC := 1874;
    D.Enter(3,D.Frame^);
    Exit;
  B1874:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=6));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2046); goto B2046 end else begin D.Step(1879); goto B1879 end;
  B1879:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1887;
    D.Enter(22,D.Frame^);
    Exit;
  B1887:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    D.ReturnFrame();
    Exit;
  B1906:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1911;
    D.Enter(22,D.Frame^);
    Exit;
  B1911:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    D.Words[D.Check(Int64(v9)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B1929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1934;
    D.Enter(22,D.Frame^);
    Exit;
  B1934:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 1956;
    D.Enter(23,D.Frame^);
    Exit;
  B1956:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B1959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1964;
    D.Enter(22,D.Frame^);
    Exit;
  B1964:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    D.Words[D.Check(Int64(v9)+0)] := v11;
    D.ReturnFrame();
    Exit;
  B1983:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1988;
    D.Enter(22,D.Frame^);
    Exit;
  B1988:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    D.ResultWord(v9);
    D.SaveValues();
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+6)];
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+7)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 2010;
    D.Enter(23,D.Frame^);
    Exit;
  B2010:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+9)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+6)] := v9;
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    D.Words[D.Check(D.Frame^+7)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    if v13=0 then begin D.Step(2037); goto B2037 end else begin D.Step(2031); goto B2031 end;
  B2031:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v3 := v1 or (v2);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(2037); goto B2037 end;
  B2037:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B2041:
    D.ResultWord(14);
    PC := 2045;
    D.Invoke(D.Target(4),8);
    Exit;
  B2045:
    D.ReturnFrame();
    Exit;
  B2046:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2050:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B2051, B2066, B2071, B2084, B2089, B2101, B2102, B2114;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2051: goto B2051;
      2066: goto B2066;
      2071: goto B2071;
      2084: goto B2084;
      2089: goto B2089;
      2101: goto B2101;
      2102: goto B2102;
      2114: goto B2114;
    else D.Trap('invalid continuation') end;
  B2051:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>512) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(2071); goto B2071 end else begin D.Step(2066); goto B2066 end;
  B2066:
    D.ResultWord(16);
    PC := 2071;
    D.Invoke(D.Target(4),8);
    Exit;
  B2071:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>512) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if (v3<0) or (v3>6) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(5);
    PC := 2084;
    D.Enter(2,D.Frame^);
    Exit;
  B2084:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2102); goto B2102 end else begin D.Step(2089); goto B2089 end;
  B2089:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>512) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 2101;
    D.Invoke(D.Target(5),2);
    Exit;
  B2101:
    D.ReturnFrame();
    Exit;
  B2102:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>512) then D.Trap('range');
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2114;
    D.Invoke(D.Target(5),2);
    Exit;
  B2114:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B2115, B2127, B2132, B2137, B2141, B2145, B2166, B2168;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2115: goto B2115;
      2127: goto B2127;
      2132: goto B2132;
      2137: goto B2137;
      2141: goto B2141;
      2145: goto B2145;
      2166: goto B2166;
      2168: goto B2168;
    else D.Trap('invalid continuation') end;
  B2115:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v1 := D.Words[D.Global(17)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Global(17)] := 2147483520;
    begin D.Step(2127); goto B2127 end;
  B2127:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2132); goto B2132 end;
  B2132:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.ResultWord(v2);
    PC := 2137;
    D.Enter(6,D.Frame^);
    Exit;
  B2137:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2141;
    D.Enter(9,D.Frame^);
    Exit;
  B2141:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2145;
    D.Enter(2,D.Frame^);
    Exit;
  B2145:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>512) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.Words[D.Check(D.Frame^+4)] := v7;
    v8 := D.Check(D.Frame^+5);
    D.ResultWord(v8);
    D.ResultWord(5);
    PC := 2166;
    D.Invoke(D.Target(5),2);
    Exit;
  B2166:
    begin D.Step(2127); goto B2127 end;
  B2168:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2169, B2180, B2187, B2195;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2169: goto B2169;
      2180: goto B2180;
      2187: goto B2187;
      2195: goto B2195;
    else D.Trap('invalid continuation') end;
  B2169:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2180;
    D.Invoke(D.Target(5),1);
    Exit;
  B2180:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 2187;
    D.Enter(10,D.Frame^);
    Exit;
  B2187:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+1)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    PC := 2195;
    D.Enter(3,D.Frame^);
    Exit;
  B2195:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    if (v2<0) or (v2>6) then D.Trap('range');
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Global(16)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    if (v6<0) or (v6>512) then D.Trap('range');
    v7 := D.Words[D.Check(Int64(v5)+(v6))];
    D.Words[D.Check(Int64(v4)+3)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Global(17)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(17)] := v10;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2217;
  begin
    case PC of
      2217: goto B2217;
    else D.Trap('invalid continuation') end;
  B2217:
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    D.Words[D.Global(17)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    104..128: Routine19;
    135..200: Routine16;
    221..252: Routine20;
    270..317: Routine17;
    337..386: Routine18;
    390..421: Routine21;
    422..971: Routine15;
    975..1026: Routine15_1;
    1029..1029: Routine2;
    1042..1042: Routine3;
    1053..1053: Routine9;
    1066..1066: Routine10;
    1077..1164: Routine13;
    1165..1241: Routine14;
    1242..1334: Routine1;
    1335..1335: Routine22;
    1369..1369: Routine23;
    1382..1382: Routine24;
    1414..1414: Routine25;
    1437..1663: Routine4;
    1674..1712: Routine7;
    1713..1849: Routine5;
    1850..2050: Routine8;
    2051..2114: Routine6;
    2115..2168: Routine12;
    2169..2195: Routine11;
    2217..2217: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
