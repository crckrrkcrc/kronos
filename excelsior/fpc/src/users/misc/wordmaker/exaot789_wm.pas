unit ExAot789_wm;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wordmaker/wm.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init789(var Image: TCodeModule);
procedure Run789(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init789(var Image: TCodeModule);
  const DataBytes: array[0..679] of Byte = (
    119,109,0,0,72,0,0,0,84,0,0,0,224,0,0,0,20,1,0,0,61,3,0,0,172,2,0,0,176,2,0,0,
    182,2,0,0,186,2,0,0,190,2,0,0,194,2,0,0,198,2,0,0,203,2,0,0,207,2,0,0,212,2,0,0,
    215,2,0,0,221,2,0,0,227,2,0,0,61,3,0,0,61,3,0,0,232,2,0,0,238,2,0,0,244,2,0,0,
    248,2,0,0,252,2,0,0,1,3,0,0,6,3,0,0,9,3,0,0,12,3,0,0,16,3,0,0,21,3,0,0,
    24,3,0,0,27,3,0,0,33,3,0,0,41,3,0,0,46,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,
    57,3,0,0,57,3,0,0,57,3,0,0,57,3,0,0,51,3,0,0,87,111,114,100,77,97,107,101,114,32,50,0,
    119,114,105,116,116,101,110,32,98,121,32,65,110,100,114,117,115,32,77,111,111,114,0,0,65,84,32,69,75,66,32,49,
    55,45,74,97,110,45,56,54,0,0,0,0,146,4,0,0,157,4,0,0,162,4,0,0,167,4,0,0,152,4,0,0,
    149,4,0,0,177,4,0,0,143,4,0,0,172,4,0,0,102,4,0,0,56,0,0,0,102,0,0,0,182,0,0,0,
    207,0,0,0,47,1,0,0,92,1,0,0,183,1,0,0,55,2,0,0,67,2,0,0,77,2,0,0,140,2,0,0,
    103,3,0,0,125,3,0,0);

  begin with Image do begin
    Name := 'wm'; Path := Name+'.pas';
    Pool := 156; Procs := 14; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 13; SetLength(Imports,9);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 785;
    Imports[1].Target := 783;
    Imports[2].Target := 782;
    Imports[3].Target := 847;
    Imports[4].Target := 788;
    Imports[5].Target := 784;
    Imports[6].Target := 787;
    Imports[7].Target := 781;
    Imports[8].Target := 786;
  end end;

procedure Run789(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B56, B69, B72, B79, B84, B92, B97, B101;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      56: goto B56;
      69: goto B69;
      72: goto B72;
      79: goto B79;
      84: goto B84;
      92: goto B92;
      97: goto B97;
      101: goto B101;
    else D.Trap('invalid continuation') end;
  B56:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+1;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(97); goto B97 end else begin D.Step(69); goto B69 end;
  B69:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B72:
    v1 := D.ExternalWord(D.Target(2),10);
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(101); goto B101 end else begin D.Step(79); goto B79 end;
  B79:
    v1 := D.ExternalAddress(D.Target(2),10);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B84:
    v1 := D.ExternalWord(D.Target(2),10);
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(101); goto B101 end else begin D.Step(92); goto B92 end;
  B92:
    v1 := D.ExternalAddress(D.Target(2),10);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B97:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B102, B108, B111, B120, B127, B136, B143, B146, B157, B164, B175;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      102: goto B102;
      108: goto B108;
      111: goto B111;
      120: goto B120;
      127: goto B127;
      136: goto B136;
      143: goto B143;
      146: goto B146;
      157: goto B157;
      164: goto B164;
      175: goto B175;
    else D.Trap('invalid continuation') end;
  B102:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(2),12);
    if v2=0 then begin D.Step(143); goto B143 end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(127); goto B127 end else begin D.Step(111); goto B111 end;
  B111:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.ExternalWord(D.Target(2),10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 120;
    D.Invoke(D.Target(1),11);
    Exit;
  B120:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(2),10)] := v1;
    D.ReturnFrame();
    Exit;
  B127:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.ExternalWord(D.Target(2),10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 136;
    D.Invoke(D.Target(1),12);
    Exit;
  B136:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(2),10)] := v1;
    D.ReturnFrame();
    Exit;
  B143:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(164); goto B164 end else begin D.Step(146); goto B146 end;
  B146:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(2),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 157;
    D.Invoke(D.Target(1),11);
    Exit;
  B157:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(2),10)] := v1;
    D.ReturnFrame();
    Exit;
  B164:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(2),10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 175;
    D.Invoke(D.Target(1),12);
    Exit;
  B175:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(2),10)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B182, B185, B200;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      182: goto B182;
      185: goto B185;
      200: goto B200;
    else D.Trap('invalid continuation') end;
  B182:
    PC := 185;
    D.Invoke(D.Target(2),13);
    Exit;
  B185:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(2),7);
    v4 := D.ExternalWord(D.Target(2),9);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 200;
    D.Invoke(D.Target(9),17);
    Exit;
  B200:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(2),10)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B207, B215, B221, B224, B228, B230, B236, B238, B245, B248, B250, B266, B270, B271, B275, B276, B280, B282, B287, B289, B297, B298, B302;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      207: goto B207;
      215: goto B215;
      221: goto B221;
      224: goto B224;
      228: goto B228;
      230: goto B230;
      236: goto B236;
      238: goto B238;
      245: goto B245;
      248: goto B248;
      250: goto B250;
      266: goto B266;
      270: goto B270;
      271: goto B271;
      275: goto B275;
      276: goto B276;
      280: goto B280;
      282: goto B282;
      287: goto B287;
      289: goto B289;
      297: goto B297;
      298: goto B298;
      302: goto B302;
    else D.Trap('invalid continuation') end;
  B207:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+3;
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 215;
    D.Enter(3,D.Frame^);
    Exit;
  B215:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(298); goto B298 end else begin D.Step(221); goto B221 end;
  B221:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B224:
    D.ResultWord(0);
    PC := 228;
    D.Invoke(D.Target(2),6);
    Exit;
  B228:
    v1 := D.Argument();
    if v1=0 then begin D.Step(302); goto B302 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 236;
    D.Invoke(D.Target(9),6);
    Exit;
  B236:
    v1 := D.Argument();
    if v1=0 then begin D.Step(302); goto B302 end else begin D.Step(238); goto B238 end;
  B238:
    v1 := D.ExternalWord(D.Target(2),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 245;
    D.Invoke(D.Target(8),3);
    Exit;
  B245:
    PC := 248;
    D.Invoke(D.Target(8),5);
    Exit;
  B248:
    v1 := D.Argument();
    if v1=0 then begin D.Step(271); goto B271 end else begin D.Step(250); goto B250 end;
  B250:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(2),6);
    v4 := D.ExternalWord(D.Target(2),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 266;
    D.Invoke(D.Target(9),2);
    Exit;
  B266:
    D.ResultWord(1);
    PC := 270;
    D.Invoke(D.Target(9),14);
    Exit;
  B270:
    D.ReturnFrame();
    Exit;
  B271:
    D.ResultWord(3);
    PC := 275;
    D.Invoke(D.Target(9),14);
    Exit;
  B275:
    D.ReturnFrame();
    Exit;
  B276:
    D.ResultWord(1);
    PC := 280;
    D.Invoke(D.Target(2),6);
    Exit;
  B280:
    v1 := D.Argument();
    if v1=0 then begin D.Step(302); goto B302 end else begin D.Step(282); goto B282 end;
  B282:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 287;
    D.Invoke(D.Target(9),6);
    Exit;
  B287:
    v1 := D.Argument();
    if v1=0 then begin D.Step(302); goto B302 end else begin D.Step(289); goto B289 end;
  B289:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 297;
    D.Invoke(D.Target(9),5);
    Exit;
  B297:
    D.ReturnFrame();
    Exit;
  B298:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B302:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B303, B307, B320, B328, B332, B341, B343, B347;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      303: goto B303;
      307: goto B307;
      320: goto B320;
      328: goto B328;
      332: goto B332;
      341: goto B341;
      343: goto B343;
      347: goto B347;
    else D.Trap('invalid continuation') end;
  B303:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 307;
    D.Enter(3,D.Frame^);
    Exit;
  B307:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(2),11);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    if v6=0 then begin D.Step(332); goto B332 end else begin D.Step(320); goto B320 end;
  B320:
    v1 := D.ExternalAddress(D.Target(2),6);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 328;
    D.Invoke(D.Target(2),17);
    Exit;
  B328:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    begin D.Step(343); goto B343 end;
  B332:
    v1 := D.ExternalAddress(D.Target(2),6);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := -(v2);
    D.ResultWord(v3);
    PC := 341;
    D.Invoke(D.Target(2),17);
    Exit;
  B341:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    begin D.Step(343); goto B343 end;
  B343:
    D.ResultWord(3);
    PC := 347;
    D.Invoke(D.Target(9),14);
    Exit;
  B347:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B348, B365, B376, B382, B386, B387, B388, B391, B400, B408, B410, B426, B431, B435, B438;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      348: goto B348;
      365: goto B365;
      376: goto B376;
      382: goto B382;
      386: goto B386;
      387: goto B387;
      388: goto B388;
      391: goto B391;
      400: goto B400;
      408: goto B408;
      410: goto B410;
      426: goto B426;
      431: goto B431;
      435: goto B435;
      438: goto B438;
    else D.Trap('invalid continuation') end;
  B348:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(2),8);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.ResultWord(v5);
    PC := 365;
    D.Invoke(D.Target(2),17);
    Exit;
  B365:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.ExternalWord(D.Target(2),8);
    v3 := D.ExternalWord(D.Target(2),11);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v2 > v4);
    if v5=0 then begin D.Step(382); goto B382 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.ExternalAddress(D.Target(2),8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(391); goto B391 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(387); goto B387 end else begin D.Step(386); goto B386 end;
  B386:
    D.ReturnFrame();
    Exit;
  B387:
    PC := 388;
    D.Enter(3,D.Frame^);
    Exit;
  B388:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(391); goto B391 end;
  B391:
    v1 := D.ExternalAddress(D.Target(2),6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(410); goto B410 end else begin D.Step(400); goto B400 end;
  B400:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 408;
    D.Invoke(D.Target(9),5);
    Exit;
  B408:
    begin D.Step(426); goto B426 end;
  B410:
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := LongInt(Int64(v1) + (2));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    v3 := D.ExternalWord(D.Target(2),17);
    v4 := LongInt(Int64(v3) + (2));
    D.ResultWord(v4);
    PC := 426;
    D.Invoke(D.Target(9),5);
    Exit;
  B426:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 431;
    D.Invoke(D.Target(2),17);
    Exit;
  B431:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(438); goto B438 end else begin D.Step(435); goto B435 end;
  B435:
    D.Trap('TRAP 72');
    Exit;
  B438:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B439, B457, B463, B467, B471, B474, B476, B477, B487, B493, B498, B501, B504, B516, B519, B521, B528, B545, B549, B551, B555, B559, B563, B566;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      439: goto B439;
      457: goto B457;
      463: goto B463;
      467: goto B467;
      471: goto B471;
      474: goto B474;
      476: goto B476;
      477: goto B477;
      487: goto B487;
      493: goto B493;
      498: goto B498;
      501: goto B501;
      504: goto B504;
      516: goto B516;
      519: goto B519;
      521: goto B521;
      528: goto B528;
      545: goto B545;
      549: goto B549;
      551: goto B551;
      555: goto B555;
      559: goto B559;
      563: goto B563;
      566: goto B566;
    else D.Trap('invalid continuation') end;
  B439:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v1) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+4)] := v5;
    v6 := -(v5);
    D.ResultWord(v6);
    PC := 457;
    D.Invoke(D.Target(2),17);
    Exit;
  B457:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(477); goto B477 end else begin D.Step(463); goto B463 end;
  B463:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 467;
    D.Invoke(D.Target(2),17);
    Exit;
  B467:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(474); goto B474 end else begin D.Step(471); goto B471 end;
  B471:
    D.Trap('TRAP 72');
    Exit;
  B474:
    D.ResultWord(0);
    PC := 476;
    D.Enter(4,D.Frame^);
    Exit;
  B476:
    D.ReturnFrame();
    Exit;
  B477:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 < v3);
    if v4=0 then begin D.Step(493); goto B493 end else begin D.Step(487); goto B487 end;
  B487:
    v1 := D.ExternalAddress(D.Target(2),8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(504); goto B504 end;
  B493:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(501); goto B501 end else begin D.Step(498); goto B498 end;
  B498:
    D.Trap('TRAP 72');
    Exit;
  B501:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(504); goto B504 end;
  B504:
    v1 := D.ExternalAddress(D.Target(2),6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 516;
    D.Invoke(D.Target(8),3);
    Exit;
  B516:
    PC := 519;
    D.Invoke(D.Target(8),5);
    Exit;
  B519:
    v1 := D.Argument();
    if v1=0 then begin D.Step(551); goto B551 end else begin D.Step(521); goto B521 end;
  B521:
    v1 := D.ExternalWord(D.Target(8),3);
    v2 := Ord(v1 < 3);
    if v2=0 then begin D.Step(555); goto B555 end else begin D.Step(528); goto B528 end;
  B528:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(2),6);
    v4 := D.ExternalWord(D.Target(2),11);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 545;
    D.Invoke(D.Target(9),2);
    Exit;
  B545:
    D.ResultWord(1);
    PC := 549;
    D.Invoke(D.Target(9),14);
    Exit;
  B549:
    begin D.Step(555); goto B555 end;
  B551:
    D.ResultWord(3);
    PC := 555;
    D.Invoke(D.Target(9),14);
    Exit;
  B555:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 559;
    D.Invoke(D.Target(2),17);
    Exit;
  B559:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(566); goto B566 end else begin D.Step(563); goto B563 end;
  B563:
    D.Trap('TRAP 72');
    Exit;
  B566:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B567, B578;
  var v1, v2: LongInt;
  begin
    case PC of
      567: goto B567;
      578: goto B578;
    else D.Trap('invalid continuation') end;
  B567:
    v1 := D.ExternalWord(D.Target(2),20);
    v2 := Ord(v1=0);
    D.Words[D.ExternalAddress(D.Target(2),20)] := v2;
    D.ResultWord(1);
    PC := 578;
    D.Invoke(D.Target(9),14);
    Exit;
  B578:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B579;
  begin
    case PC of
      579: goto B579;
    else D.Trap('invalid continuation') end;
  B579:
    D.Words[D.ExternalAddress(D.Target(2),19)] := 255;
    D.Words[D.ExternalAddress(D.Target(8),3)] := 3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B589, B594, B612, B628, B651;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      589: goto B589;
      594: goto B594;
      612: goto B612;
      628: goto B628;
      651: goto B651;
    else D.Trap('invalid continuation') end;
  B589:
    v1 := D.ExternalWord(D.Target(2),23);
    if v1=0 then begin D.Step(612); goto B612 end else begin D.Step(594); goto B594 end;
  B594:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(8),6);
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.Words[D.ExternalAddress(D.Target(2),23)] := 0;
    begin D.Step(628); goto B628 end;
  B612:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.ExternalWord(D.Target(8),6);
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    D.Words[D.ExternalAddress(D.Target(2),23)] := 1;
    begin D.Step(628); goto B628 end;
  B628:
    v1 := D.ExternalWord(D.Target(2),6);
    v2 := D.ExternalWord(D.Target(2),8);
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(2),11);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    D.Words[D.ExternalAddress(D.Target(2),6)] := v6;
    v7 := D.ExternalWord(D.Target(2),11);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.ExternalAddress(D.Target(2),8)] := v8;
    PC := 651;
    D.Enter(9,D.Frame^);
    Exit;
  B651:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B652, B662, B665, B668, B671, B679, B682, B684, B686, B688, B694, B696, B698, B700, B702, B704, B706, B708, B710, B713, B715, B717, B719, B722, B724, B725, B727, B733, B739, B742, B744, B750, B756, B758, B760, B762, B764, B767, B769, B772, B774, B775, B777, B778, B780, B782, B784, B787, B789, B790, B792, B793, B795, B801, B807, B809, B812, B814, B817, B819, B822, B824, B825, B829, B834, B841, B844, B854, B859, B863, B866, B870;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      652: goto B652;
      662: goto B662;
      665: goto B665;
      668: goto B668;
      671: goto B671;
      679: goto B679;
      682: goto B682;
      684: goto B684;
      686: goto B686;
      688: goto B688;
      694: goto B694;
      696: goto B696;
      698: goto B698;
      700: goto B700;
      702: goto B702;
      704: goto B704;
      706: goto B706;
      708: goto B708;
      710: goto B710;
      713: goto B713;
      715: goto B715;
      717: goto B717;
      719: goto B719;
      722: goto B722;
      724: goto B724;
      725: goto B725;
      727: goto B727;
      733: goto B733;
      739: goto B739;
      742: goto B742;
      744: goto B744;
      750: goto B750;
      756: goto B756;
      758: goto B758;
      760: goto B760;
      762: goto B762;
      764: goto B764;
      767: goto B767;
      769: goto B769;
      772: goto B772;
      774: goto B774;
      775: goto B775;
      777: goto B777;
      778: goto B778;
      780: goto B780;
      782: goto B782;
      784: goto B784;
      787: goto B787;
      789: goto B789;
      790: goto B790;
      792: goto B792;
      793: goto B793;
      795: goto B795;
      801: goto B801;
      807: goto B807;
      809: goto B809;
      812: goto B812;
      814: goto B814;
      817: goto B817;
      819: goto B819;
      822: goto B822;
      824: goto B824;
      825: goto B825;
      829: goto B829;
      834: goto B834;
      841: goto B841;
      844: goto B844;
      854: goto B854;
      859: goto B859;
      863: goto B863;
      866: goto B866;
      870: goto B870;
    else D.Trap('invalid continuation') end;
  B652:
    D.Reserve(2);
    v1 := D.Pool()+5;
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.ExternalAddress(D.Target(8),2)] := 0;
    begin D.Step(662); goto B662 end;
  B662:
    PC := 665;
    D.Invoke(D.Target(9),15);
    Exit;
  B665:
    PC := 668;
    D.Invoke(D.Target(8),15);
    Exit;
  B668:
    PC := 671;
    D.Invoke(D.Target(8),1);
    Exit;
  B671:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord((v1>=0) and (v1<=127));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(824); goto B824 end else begin D.Step(679); goto B679 end;
  B679:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B682:
    begin D.Step(829); goto B829 end;
  B684:
    D.ResultWord(0);
    PC := 686;
    D.Enter(2,D.Frame^);
    Exit;
  B686:
    begin D.Step(829); goto B829 end;
  B688:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 6;
    begin D.Step(829); goto B829 end;
  B694:
    D.ResultWord(1);
    PC := 696;
    D.Enter(5,D.Frame^);
    Exit;
  B696:
    begin D.Step(829); goto B829 end;
  B698:
    D.ResultWord(1);
    PC := 700;
    D.Enter(1,D.Frame^);
    Exit;
  B700:
    begin D.Step(829); goto B829 end;
  B702:
    D.ResultWord(0);
    PC := 704;
    D.Enter(4,D.Frame^);
    Exit;
  B704:
    begin D.Step(829); goto B829 end;
  B706:
    D.ResultWord(1);
    PC := 708;
    D.Enter(2,D.Frame^);
    Exit;
  B708:
    begin D.Step(829); goto B829 end;
  B710:
    PC := 713;
    D.Invoke(D.Target(1),4);
    Exit;
  B713:
    begin D.Step(829); goto B829 end;
  B715:
    D.ResultWord(0);
    PC := 717;
    D.Enter(4,D.Frame^);
    Exit;
  B717:
    begin D.Step(829); goto B829 end;
  B719:
    PC := 722;
    D.Invoke(D.Target(1),3);
    Exit;
  B722:
    begin D.Step(829); goto B829 end;
  B724:
    PC := 725;
    D.Enter(10,D.Frame^);
    Exit;
  B725:
    begin D.Step(829); goto B829 end;
  B727:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 1;
    begin D.Step(829); goto B829 end;
  B733:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 8;
    begin D.Step(829); goto B829 end;
  B739:
    PC := 742;
    D.Invoke(D.Target(1),2);
    Exit;
  B742:
    begin D.Step(829); goto B829 end;
  B744:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 4;
    begin D.Step(829); goto B829 end;
  B750:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 3;
    begin D.Step(829); goto B829 end;
  B756:
    D.ResultWord(0);
    PC := 758;
    D.Enter(5,D.Frame^);
    Exit;
  B758:
    begin D.Step(829); goto B829 end;
  B760:
    D.ResultWord(0);
    PC := 762;
    D.Enter(1,D.Frame^);
    Exit;
  B762:
    begin D.Step(829); goto B829 end;
  B764:
    PC := 767;
    D.Invoke(D.Target(1),5);
    Exit;
  B767:
    begin D.Step(829); goto B829 end;
  B769:
    PC := 772;
    D.Invoke(D.Target(1),8);
    Exit;
  B772:
    begin D.Step(829); goto B829 end;
  B774:
    PC := 775;
    D.Enter(8,D.Frame^);
    Exit;
  B775:
    begin D.Step(829); goto B829 end;
  B777:
    PC := 778;
    D.Enter(7,D.Frame^);
    Exit;
  B778:
    begin D.Step(829); goto B829 end;
  B780:
    D.ResultWord(1);
    PC := 782;
    D.Enter(4,D.Frame^);
    Exit;
  B782:
    begin D.Step(829); goto B829 end;
  B784:
    PC := 787;
    D.Invoke(D.Target(1),6);
    Exit;
  B787:
    begin D.Step(829); goto B829 end;
  B789:
    PC := 790;
    D.Enter(6,D.Frame^);
    Exit;
  B790:
    begin D.Step(829); goto B829 end;
  B792:
    PC := 793;
    D.Enter(9,D.Frame^);
    Exit;
  B793:
    begin D.Step(829); goto B829 end;
  B795:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 2;
    begin D.Step(829); goto B829 end;
  B801:
    D.ResultWord(777);
    PC := 807;
    D.Invoke(D.Target(2),15);
    Exit;
  B807:
    begin D.Step(829); goto B829 end;
  B809:
    PC := 812;
    D.Invoke(D.Target(1),7);
    Exit;
  B812:
    begin D.Step(829); goto B829 end;
  B814:
    PC := 817;
    D.Invoke(D.Target(8),10);
    Exit;
  B817:
    begin D.Step(829); goto B829 end;
  B819:
    PC := 822;
    D.Invoke(D.Target(1),9);
    Exit;
  B822:
    begin D.Step(829); goto B829 end;
  B824:
    v1 := D.Argument();
    begin D.Step(825); goto B825 end;
  B825:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 829;
    D.Invoke(D.Target(1),1);
    Exit;
  B829:
    v1 := D.ExternalWord(D.Target(2),2);
    if v1=0 then begin D.Step(662); goto B662 end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1 <> 8);
    if v2=0 then begin D.Step(844); goto B844 end else begin D.Step(841); goto B841 end;
  B841:
    PC := 844;
    D.Invoke(D.Target(9),15);
    Exit;
  B844:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 854;
    D.Invoke(D.Target(8),3);
    Exit;
  B854:
    D.ResultWord(94);
    PC := 859;
    D.Invoke(D.Target(6),2);
    Exit;
  B859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 863;
    D.Invoke(D.Target(8),8);
    Exit;
  B863:
    PC := 866;
    D.Invoke(D.Target(6),2);
    Exit;
  B866:
    D.ResultWord(1);
    PC := 870;
    D.Invoke(D.Target(9),14);
    Exit;
  B870:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B871, B877, B879, B884, B892;
  var v1, v2: LongInt;
  begin
    case PC of
      871: goto B871;
      877: goto B877;
      879: goto B879;
      884: goto B884;
      892: goto B892;
    else D.Trap('invalid continuation') end;
  B871:
    D.ResultWord(25);
    D.ResultWord(0);
    PC := 877;
    D.Invoke(D.Target(8),14);
    Exit;
  B877:
    v1 := D.Argument();
    if v1=0 then begin D.Step(884); goto B884 end else begin D.Step(879); goto B879 end;
  B879:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 7;
    D.ReturnFrame();
    Exit;
  B884:
    v1 := -(1);
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 892;
    D.Invoke(D.Target(8),11);
    Exit;
  B892:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B893, B898, B903, B921, B930, B934, B936, B943, B946, B949, B954, B960, B962, B970, B972, B978, B979, B989, B991, B997, B1006, B1017, B1019, B1022, B1027, B1038, B1043, B1092, B1096, B1125;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      893: goto B893;
      898: goto B898;
      903: goto B903;
      921: goto B921;
      930: goto B930;
      934: goto B934;
      936: goto B936;
      943: goto B943;
      946: goto B946;
      949: goto B949;
      954: goto B954;
      960: goto B960;
      962: goto B962;
      970: goto B970;
      972: goto B972;
      978: goto B978;
      979: goto B979;
      989: goto B989;
      991: goto B991;
      997: goto B997;
      1006: goto B1006;
      1017: goto B1017;
      1019: goto B1019;
      1022: goto B1022;
      1027: goto B1027;
      1038: goto B1038;
      1043: goto B1043;
      1092: goto B1092;
      1096: goto B1096;
      1125: goto B1125;
    else D.Trap('invalid continuation') end;
  B893:
    D.Reserve(2);
    PC := 898;
    D.Invoke(D.Target(2),18);
    Exit;
  B898:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 255;
    begin D.Step(903); goto B903 end;
  B903:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(903); goto B903 end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.ExternalWord(D.Target(7),2);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(80);
    PC := 930;
    D.Invoke(D.Target(7),2);
    Exit;
  B930:
    D.ResultWord(0);
    PC := 934;
    D.Invoke(D.Target(7),3);
    Exit;
  B934:
    v1 := D.Argument();
    if v1=0 then begin D.Step(954); goto B954 end else begin D.Step(936); goto B936 end;
  B936:
    D.ResultWord(24);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 943;
    D.Invoke(D.Target(8),11);
    Exit;
  B943:
    PC := 946;
    D.Invoke(D.Target(8),12);
    Exit;
  B946:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(997); goto B997 end else begin D.Step(949); goto B949 end;
  B949:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 5;
    D.ReturnFrame();
    Exit;
  B954:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 960;
    D.Invoke(D.Target(2),10);
    Exit;
  B960:
    v1 := D.Argument();
    if v1=0 then begin D.Step(979); goto B979 end else begin D.Step(962); goto B962 end;
  B962:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 5;
    D.ResultWord(0);
    PC := 970;
    D.Invoke(D.Target(7),6);
    Exit;
  B970:
    v1 := D.Argument();
    if v1=0 then begin D.Step(978); goto B978 end else begin D.Step(972); goto B972 end;
  B972:
    D.ResultWord(13);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 978;
    D.Invoke(D.Target(8),11);
    Exit;
  B978:
    D.ReturnFrame();
    Exit;
  B979:
    v1 := D.ExternalWord(D.Target(2),4);
    D.Words[D.ExternalAddress(D.Target(2),5)] := v1;
    D.ResultWord(0);
    PC := 989;
    D.Invoke(D.Target(7),6);
    Exit;
  B989:
    v1 := D.Argument();
    if v1=0 then begin D.Step(997); goto B997 end else begin D.Step(991); goto B991 end;
  B991:
    D.ResultWord(13);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 997;
    D.Invoke(D.Target(8),11);
    Exit;
  B997:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := D.ExternalAddress(D.Target(2),3);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := LongInt(Int64(v1) + (2));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    PC := 1017;
    D.Invoke(D.Target(2),7);
    Exit;
  B1017:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1022); goto B1022 end else begin D.Step(1019); goto B1019 end;
  B1019:
    D.Trap('TRAP 72');
    Exit;
  B1022:
    v1 := D.ExternalWord(D.Target(2),23);
    if v1=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1027); goto B1027 end;
  B1027:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.ExternalWord(D.Target(8),6);
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(1043); goto B1043 end;
  B1038:
    v1 := D.ExternalWord(D.Target(2),11);
    D.Words[D.Check(Int64(v1)+0)] := 1;
    begin D.Step(1043); goto B1043 end;
  B1043:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.ExternalWord(D.Target(8),4);
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.ExternalWord(D.Target(2),11);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(1) - (v5));
    D.Words[D.ExternalAddress(D.Target(2),6)] := v6;
    v7 := D.ExternalWord(D.Target(2),11);
    v8 := D.Words[D.Check(Int64(v7)+0)];
    D.Words[D.ExternalAddress(D.Target(2),8)] := v8;
    D.Words[D.ExternalAddress(D.Target(2),10)] := 1;
    D.Words[D.ExternalAddress(D.Target(2),7)] := 0;
    D.Words[D.ExternalAddress(D.Target(2),9)] := 1;
    D.Words[D.ExternalAddress(D.Target(8),3)] := 3;
    D.Words[D.ExternalAddress(D.Target(2),2)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 13;
    begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1096;
    D.Invoke(D.Target(2),2);
    Exit;
  B1096:
    v1 := D.ExternalWord(D.Target(2),14);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>13) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*3);
    D.Words[D.Check(Int64(v3)+1)] := 1;
    v4 := D.ExternalWord(D.Target(2),14);
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>13) then D.Trap('range');
    v6 := D.Check(Int64(v4)+Int64(v5)*3);
    D.Words[D.Check(Int64(v6)+2)] := 1;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1125); goto B1125 end;
  B1125:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1126, B1133, B1140, B1148, B1156, B1164, B1167, B1168, B1170, B1171, B1173, B1174, B1176, B1179, B1181, B1184, B1186, B1189, B1191, B1194, B1196, B1199, B1201, B1204, B1206, B1210;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1126: goto B1126;
      1133: goto B1133;
      1140: goto B1140;
      1148: goto B1148;
      1156: goto B1156;
      1164: goto B1164;
      1167: goto B1167;
      1168: goto B1168;
      1170: goto B1170;
      1171: goto B1171;
      1173: goto B1173;
      1174: goto B1174;
      1176: goto B1176;
      1179: goto B1179;
      1181: goto B1181;
      1184: goto B1184;
      1186: goto B1186;
      1189: goto B1189;
      1191: goto B1191;
      1194: goto B1194;
      1196: goto B1196;
      1199: goto B1199;
      1201: goto B1201;
      1204: goto B1204;
      1206: goto B1206;
      1210: goto B1210;
    else D.Trap('invalid continuation') end;
  B1126:
    v1 := D.Pool()+147;
    D.Words[D.Global(2)] := v1;
    PC := 1133;
    D.Invoke(D.Target(8),24);
    Exit;
  B1133:
    v1 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1140;
    D.Invoke(D.Target(6),5);
    Exit;
  B1140:
    v1 := D.Pool()+136;
    D.ResultWord(v1);
    D.ResultWord(22);
    PC := 1148;
    D.Invoke(D.Target(6),5);
    Exit;
  B1148:
    v1 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 1156;
    D.Invoke(D.Target(6),5);
    Exit;
  B1156:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord((v1>=0) and (v1<=8));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1206); goto B1206 end else begin D.Step(1164); goto B1164 end;
  B1164:
    v1 := D.Words[D.Global(2)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1167:
    PC := 1168;
    D.Enter(13,D.Frame^);
    Exit;
  B1168:
    begin D.Step(1156); goto B1156 end;
  B1170:
    PC := 1171;
    D.Enter(11,D.Frame^);
    Exit;
  B1171:
    begin D.Step(1156); goto B1156 end;
  B1173:
    PC := 1174;
    D.Enter(12,D.Frame^);
    Exit;
  B1174:
    begin D.Step(1156); goto B1156 end;
  B1176:
    PC := 1179;
    D.Invoke(D.Target(1),10);
    Exit;
  B1179:
    begin D.Step(1156); goto B1156 end;
  B1181:
    PC := 1184;
    D.Invoke(D.Target(3),1);
    Exit;
  B1184:
    begin D.Step(1156); goto B1156 end;
  B1186:
    PC := 1189;
    D.Invoke(D.Target(4),3);
    Exit;
  B1189:
    begin D.Step(1156); goto B1156 end;
  B1191:
    PC := 1194;
    D.Invoke(D.Target(4),1);
    Exit;
  B1194:
    begin D.Step(1156); goto B1156 end;
  B1196:
    PC := 1199;
    D.Invoke(D.Target(4),2);
    Exit;
  B1199:
    begin D.Step(1156); goto B1156 end;
  B1201:
    PC := 1204;
    D.Invoke(D.Target(5),1);
    Exit;
  B1204:
    begin D.Step(1156); goto B1156 end;
  B1206:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1210:
    begin D.Step(1156); goto B1156 end;
  end;
begin
  case PC of
    56..101: Routine1;
    102..175: Routine2;
    182..200: Routine3;
    207..302: Routine4;
    303..347: Routine5;
    348..438: Routine6;
    439..566: Routine7;
    567..578: Routine8;
    579..579: Routine9;
    589..651: Routine10;
    652..870: Routine11;
    871..892: Routine12;
    893..1125: Routine13;
    1126..1210: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
