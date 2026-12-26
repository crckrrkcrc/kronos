unit ExAot786_WMEdBuf;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wordmaker/WMEdBuf.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init786(var Image: TCodeModule);
procedure Run786(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init786(var Image: TCodeModule);
  const DataBytes: array[0..79] of Byte = (
    87,77,69,100,66,117,102,0,253,6,0,0,155,2,0,0,128,3,0,0,107,4,0,0,159,4,0,0,140,5,0,0,
    208,5,0,0,102,6,0,0,113,6,0,0,151,6,0,0,227,6,0,0,72,0,0,0,151,0,0,0,236,0,0,0,
    251,0,0,0,47,1,0,0,103,1,0,0,170,1,0,0);

  begin with Image do begin
    Name := 'WMEdBuf'; Path := Name+'.pas';
    Pool := 2; Procs := 18; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 8; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 788;
    Imports[1].Target := 847;
    Imports[2].Target := 783;
    Imports[3].Target := 785;
    Imports[4].Target := 781;
  end end;

procedure Run786(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B72, B85, B87, B94, B103, B105, B111, B116, B125, B128, B135, B141, B146;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      72: goto B72;
      85: goto B85;
      87: goto B87;
      94: goto B94;
      103: goto B103;
      105: goto B105;
      111: goto B111;
      116: goto B116;
      125: goto B125;
      128: goto B128;
      135: goto B135;
      141: goto B141;
      146: goto B146;
    else D.Trap('invalid continuation') end;
  B72:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v5);
    PC := 85;
    D.Invoke(D.Target(2),11);
    Exit;
  B85:
    v1 := D.Argument();
    if v1=0 then begin D.Step(116); goto B116 end else begin D.Step(87); goto B87 end;
  B87:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(146); goto B146 end else begin D.Step(94); goto B94 end;
  B94:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 103;
    D.Invoke(D.Target(2),11);
    Exit;
  B103:
    v1 := D.Argument();
    if v1=0 then begin D.Step(146); goto B146 end else begin D.Step(105); goto B105 end;
  B105:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(146); goto B146 end else begin D.Step(111); goto B111 end;
  B111:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(87); goto B87 end;
  B116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 125;
    D.Invoke(D.Target(2),11);
    Exit;
  B125:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(146); goto B146 end else begin D.Step(128); goto B128 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(146); goto B146 end else begin D.Step(135); goto B135 end;
  B135:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(146); goto B146 end else begin D.Step(141); goto B141 end;
  B141:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(116); goto B116 end;
  B146:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if (v1<0) or (v1>255) then D.Trap('range');
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B151, B164, B173, B178, B180, B188, B197, B198, B200, B209, B212, B217, B222, B227, B234;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      151: goto B151;
      164: goto B164;
      173: goto B173;
      178: goto B178;
      180: goto B180;
      188: goto B188;
      197: goto B197;
      198: goto B198;
      200: goto B200;
      209: goto B209;
      212: goto B212;
      217: goto B217;
      222: goto B222;
      227: goto B227;
      234: goto B234;
    else D.Trap('invalid continuation') end;
  B151:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(173); goto B173 end else begin D.Step(164); goto B164 end;
  B164:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B173:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(180); goto B180 end else begin D.Step(178); goto B178 end;
  B178:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B180:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(198); goto B198 end end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 197;
    D.Invoke(D.Target(2),11);
    Exit;
  B197:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(198); goto B198 end;
  B198:
    v1 := D.Argument();
    if v1=0 then begin D.Step(180); goto B180 end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 209;
    D.Invoke(D.Target(2),11);
    Exit;
  B209:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(222); goto B222 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(222); goto B222 end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(200); goto B200 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(234); goto B234 end else begin D.Step(227); goto B227 end;
  B227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    if (v2<0) or (v2>255) then D.Trap('range');
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B234:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B236, B250;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      236: goto B236;
      250: goto B250;
    else D.Trap('invalid continuation') end;
  B236:
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),13);
    D.ForwardWords(v2,v3,64);
    PC := 250;
    D.Invoke(D.Target(1),7);
    Exit;
  B250:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B251, B254, B255, B257, B258, B262, B269, B272, B274, B290, B294, B295, B298, B302;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      251: goto B251;
      254: goto B254;
      255: goto B255;
      257: goto B257;
      258: goto B258;
      262: goto B262;
      269: goto B269;
      272: goto B272;
      274: goto B274;
      290: goto B290;
      294: goto B294;
      295: goto B295;
      298: goto B298;
      302: goto B302;
    else D.Trap('invalid continuation') end;
  B251:
    PC := 254;
    D.Invoke(D.Target(1),13);
    Exit;
  B254:
    PC := 255;
    D.Enter(13,D.Frame^);
    Exit;
  B255:
    v1 := D.Argument();
    if v1=0 then begin D.Step(258); goto B258 end else begin D.Step(257); goto B257 end;
  B257:
    D.ReturnFrame();
    Exit;
  B258:
    D.ResultWord(1);
    PC := 262;
    D.Invoke(D.Target(1),5);
    Exit;
  B262:
    v1 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 269;
    D.Invoke(D.Target(3),3);
    Exit;
  B269:
    PC := 272;
    D.Invoke(D.Target(3),5);
    Exit;
  B272:
    v1 := D.Argument();
    if v1=0 then begin D.Step(295); goto B295 end else begin D.Step(274); goto B274 end;
  B274:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 290;
    D.Invoke(D.Target(2),2);
    Exit;
  B290:
    D.ResultWord(1);
    PC := 294;
    D.Invoke(D.Target(2),14);
    Exit;
  B294:
    D.ReturnFrame();
    Exit;
  B295:
    PC := 298;
    D.Invoke(D.Target(4),8);
    Exit;
  B298:
    D.ResultWord(2);
    PC := 302;
    D.Invoke(D.Target(2),14);
    Exit;
  B302:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B303, B319, B340;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      303: goto B303;
      319: goto B319;
      340: goto B340;
    else D.Trap('invalid continuation') end;
  B303:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v3 >= v4);
    if v5=0 then begin D.Step(340); goto B340 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) - (1));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 < v11);
    if v12=0 then begin D.Step(319); goto B319 end else begin D.Step(340); goto B340 end;
  B340:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (0<0) or (0>v8) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v7,0)];
    v10 := LongInt(Int64(v9) + (1));
    D.Bytes[D.ByteIndex(v5,0)] := Byte(v10);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B359, B363, B366, B369, B374, B376, B384, B385, B392, B395, B397, B413, B417, B418, B421, B425;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      359: goto B359;
      363: goto B363;
      366: goto B366;
      369: goto B369;
      374: goto B374;
      376: goto B376;
      384: goto B384;
      385: goto B385;
      392: goto B392;
      395: goto B395;
      397: goto B397;
      413: goto B413;
      417: goto B417;
      418: goto B418;
      421: goto B421;
      425: goto B425;
    else D.Trap('invalid continuation') end;
  B359:
    D.ResultWord(1);
    PC := 363;
    D.Invoke(D.Target(1),6);
    Exit;
  B363:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(369); goto B369 end else begin D.Step(366); goto B366 end;
  B366:
    D.Trap('TRAP 72');
    Exit;
  B369:
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 374;
    D.Invoke(D.Target(2),6);
    Exit;
  B374:
    v1 := D.Argument();
    if v1=0 then begin D.Step(385); goto B385 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 384;
    D.Invoke(D.Target(2),5);
    Exit;
  B384:
    D.ReturnFrame();
    Exit;
  B385:
    v1 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 392;
    D.Invoke(D.Target(3),3);
    Exit;
  B392:
    PC := 395;
    D.Invoke(D.Target(3),5);
    Exit;
  B395:
    v1 := D.Argument();
    if v1=0 then begin D.Step(418); goto B418 end else begin D.Step(397); goto B397 end;
  B397:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 413;
    D.Invoke(D.Target(2),2);
    Exit;
  B413:
    D.ResultWord(1);
    PC := 417;
    D.Invoke(D.Target(2),14);
    Exit;
  B417:
    D.ReturnFrame();
    Exit;
  B418:
    PC := 421;
    D.Invoke(D.Target(4),8);
    Exit;
  B421:
    D.ResultWord(2);
    PC := 425;
    D.Invoke(D.Target(2),14);
    Exit;
  B425:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B426, B435, B446, B448, B453, B463, B467, B473, B480, B504, B525, B550, B576, B578, B581, B595, B623, B626, B629, B633, B644, B647, B663, B665;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      426: goto B426;
      435: goto B435;
      446: goto B446;
      448: goto B448;
      453: goto B453;
      463: goto B463;
      467: goto B467;
      473: goto B473;
      480: goto B480;
      504: goto B504;
      525: goto B525;
      550: goto B550;
      576: goto B576;
      578: goto B578;
      581: goto B581;
      595: goto B595;
      623: goto B623;
      626: goto B626;
      629: goto B629;
      633: goto B633;
      644: goto B644;
      647: goto B647;
      663: goto B663;
      665: goto B665;
    else D.Trap('invalid continuation') end;
  B426:
    D.Reserve(5);
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 435;
    D.Enter(12,D.Frame^);
    Exit;
  B435:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(1),27);
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(448); goto B448 end else begin D.Step(446); goto B446 end;
  B446:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B448:
    v1 := D.ExternalWord(D.Target(1),21);
    if v1=0 then begin D.Step(473); goto B473 end else begin D.Step(453); goto B453 end;
  B453:
    v1 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v2);
    PC := 463;
    D.Invoke(D.Target(2),8);
    Exit;
  B463:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 467;
    D.Invoke(D.Target(2),13);
    Exit;
  B467:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(480); goto B480 end;
  B473:
    v1 := D.ExternalWord(D.Target(1),27);
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(480); goto B480 end;
  B480:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v5;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v6) - (1));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 >= 1);
    if v8=0 then begin D.Step(525); goto B525 end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(504); goto B504 end else begin D.Step(525); goto B525 end;
  B525:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(1),13);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    D.Words[D.Check(Int64(v1)+1)] := 255;
    v4 := D.ExternalWord(D.Target(1),17);
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 550;
    D.Invoke(D.Target(1),16);
    Exit;
  B550:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := LongInt(Int64(v5) - (1));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(v6);
    v7 := D.ExternalAddress(D.Target(1),10);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v8) - (v9));
    v11 := LongInt(Int64(v10) + (1));
    Inc(D.Words[D.Check(v7)],v11);
    PC := 576;
    D.Invoke(D.Target(1),9);
    Exit;
  B576:
    v1 := D.Argument();
    if v1=0 then begin D.Step(581); goto B581 end else begin D.Step(578); goto B578 end;
  B578:
    D.Trap('TRAP 72');
    Exit;
  B581:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    v4 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v4);
    PC := 595;
    D.Invoke(D.Target(1),11);
    Exit;
  B595:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(6);
    v4 := D.ExternalWord(D.Target(1),13);
    v5 := D.ExternalWord(D.Target(1),13);
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := LongInt(Int64(v6) + (1));
    D.Bytes[D.ByteIndex(v4,0)] := Byte(v7);
    PC := 623;
    D.Invoke(D.Target(5),2);
    Exit;
  B623:
    PC := 626;
    D.Invoke(D.Target(1),7);
    Exit;
  B626:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(633); goto B633 end else begin D.Step(629); goto B629 end;
  B629:
    D.ResultWord(1);
    PC := 633;
    D.Invoke(D.Target(1),5);
    Exit;
  B633:
    D.Words[D.ExternalAddress(D.Target(1),12)] := 0;
    v1 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 644;
    D.Invoke(D.Target(3),3);
    Exit;
  B644:
    PC := 647;
    D.Invoke(D.Target(4),7);
    Exit;
  B647:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 663;
    D.Invoke(D.Target(2),2);
    Exit;
  B663:
    PC := 665;
    D.Enter(16,D.Frame^);
    Exit;
  B665:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B667, B673, B675, B676, B689, B694, B704, B710, B720, B728, B729, B739, B741, B755, B760, B773, B792, B811, B830, B835, B848, B850, B852, B853, B858, B859, B861, B877, B879, B883, B891, B895;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      667: goto B667;
      673: goto B673;
      675: goto B675;
      676: goto B676;
      689: goto B689;
      694: goto B694;
      704: goto B704;
      710: goto B710;
      720: goto B720;
      728: goto B728;
      729: goto B729;
      739: goto B739;
      741: goto B741;
      755: goto B755;
      760: goto B760;
      773: goto B773;
      792: goto B792;
      811: goto B811;
      830: goto B830;
      835: goto B835;
      848: goto B848;
      850: goto B850;
      852: goto B852;
      853: goto B853;
      858: goto B858;
      859: goto B859;
      861: goto B861;
      877: goto B877;
      879: goto B879;
      883: goto B883;
      891: goto B891;
      895: goto B895;
    else D.Trap('invalid continuation') end;
  B667:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 673;
    D.Invoke(D.Target(1),12);
    Exit;
  B673:
    v1 := D.Argument();
    if v1=0 then begin D.Step(676); goto B676 end else begin D.Step(675); goto B675 end;
  B675:
    D.ReturnFrame();
    Exit;
  B676:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.ExternalWord(D.Target(1),10);
    v2 := D.ExternalWord(D.Target(1),13);
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(773); goto B773 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.ExternalWord(D.Target(1),20);
    if v1=0 then begin D.Step(741); goto B741 end else begin D.Step(694); goto B694 end;
  B694:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 255);
    if v3=0 then begin D.Step(729); goto B729 end else begin D.Step(704); goto B704 end;
  B704:
    v1 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v1);
    PC := 710;
    D.Invoke(D.Target(1),11);
    Exit;
  B710:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 255);
    if v3=0 then begin D.Step(729); goto B729 end else begin D.Step(720); goto B720 end;
  B720:
    v1 := -(1);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 728;
    D.Invoke(D.Target(3),11);
    Exit;
  B728:
    D.ReturnFrame();
    Exit;
  B729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),13);
    v3 := D.ExternalWord(D.Target(1),10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 739;
    D.Enter(15,D.Frame^);
    Exit;
  B739:
    begin D.Step(830); goto B830 end;
  B741:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),10);
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 = 9);
    if v4=0 then begin D.Step(760); goto B760 end else begin D.Step(755); goto B755 end;
  B755:
    D.Words[D.Check(D.Frame^+5)] := 1;
    PC := 760;
    D.Invoke(D.Target(4),7);
    Exit;
  B760:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),10);
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    begin D.Step(830); goto B830 end;
  B773:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(1),10);
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(811); goto B811 end else begin D.Step(792); goto B792 end;
  B792:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(792); goto B792 end else begin D.Step(811); goto B811 end;
  B811:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),10);
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.ExternalWord(D.Target(1),13);
    v5 := D.ExternalWord(D.Target(1),10);
    D.Bytes[D.ByteIndex(v4,0)] := Byte(v5);
    begin D.Step(830); goto B830 end;
  B830:
    v1 := D.ExternalWord(D.Target(1),24);
    if v1=0 then begin D.Step(853); goto B853 end else begin D.Step(835); goto B835 end;
  B835:
    v1 := D.ExternalWord(D.Target(1),7);
    v2 := D.ExternalWord(D.Target(1),9);
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.ExternalWord(D.Target(1),26);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(853); goto B853 end else begin D.Step(848); goto B848 end;
  B848:
    PC := 850;
    D.Enter(17,D.Frame^);
    Exit;
  B850:
    v1 := D.Argument();
    if v1=0 then begin D.Step(853); goto B853 end else begin D.Step(852); goto B852 end;
  B852:
    D.ReturnFrame();
    Exit;
  B853:
    v1 := D.ExternalWord(D.Target(1),20);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(859); goto B859 end end else begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Argument();
    if v1=0 then begin D.Step(879); goto B879 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),9);
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 877;
    D.Invoke(D.Target(2),2);
    Exit;
  B877:
    begin D.Step(883); goto B883 end;
  B879:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 883;
    D.Invoke(D.Target(2),3);
    Exit;
  B883:
    v1 := D.ExternalWord(D.Target(1),10);
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(895); goto B895 end else begin D.Step(891); goto B891 end;
  B891:
    v1 := D.ExternalAddress(D.Target(1),10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(895); goto B895 end;
  B895:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B896, B903, B906, B908, B909, B915, B926, B939, B945, B951, B960, B1002, B1027, B1043, B1046, B1048, B1051, B1052, B1055, B1059, B1065, B1067, B1070, B1074, B1076, B1080, B1082, B1087, B1095, B1101, B1108, B1113, B1115, B1123;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      896: goto B896;
      903: goto B903;
      906: goto B906;
      908: goto B908;
      909: goto B909;
      915: goto B915;
      926: goto B926;
      939: goto B939;
      945: goto B945;
      951: goto B951;
      960: goto B960;
      1002: goto B1002;
      1027: goto B1027;
      1043: goto B1043;
      1046: goto B1046;
      1048: goto B1048;
      1051: goto B1051;
      1052: goto B1052;
      1055: goto B1055;
      1059: goto B1059;
      1065: goto B1065;
      1067: goto B1067;
      1070: goto B1070;
      1074: goto B1074;
      1076: goto B1076;
      1080: goto B1080;
      1082: goto B1082;
      1087: goto B1087;
      1095: goto B1095;
      1101: goto B1101;
      1108: goto B1108;
      1113: goto B1113;
      1115: goto B1115;
      1123: goto B1123;
    else D.Trap('invalid continuation') end;
  B896:
    D.Reserve(3);
    v1 := D.ExternalWord(D.Target(1),20);
    if v1=0 then begin D.Step(1067); goto B1067 end else begin D.Step(903); goto B903 end;
  B903:
    PC := 906;
    D.Invoke(D.Target(1),12);
    Exit;
  B906:
    v1 := D.Argument();
    if v1=0 then begin D.Step(909); goto B909 end else begin D.Step(908); goto B908 end;
  B908:
    D.ReturnFrame();
    Exit;
  B909:
    v1 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v1);
    PC := 915;
    D.Invoke(D.Target(1),11);
    Exit;
  B915:
    v1 := D.ExternalWord(D.Target(1),10);
    v2 := D.ExternalWord(D.Target(1),13);
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(960); goto B960 end else begin D.Step(926); goto B926 end;
  B926:
    v1 := D.ExternalWord(D.Target(1),17);
    v2 := LongInt(Int64(v1) + (2));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    v3 := D.ExternalWord(D.Target(1),21);
    if v3=0 then begin D.Step(951); goto B951 end else begin D.Step(939); goto B939 end;
  B939:
    v1 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v1);
    PC := 945;
    D.Invoke(D.Target(2),8);
    Exit;
  B945:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1043); goto B1043 end;
  B951:
    v1 := D.ExternalWord(D.Target(1),27);
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1043); goto B1043 end;
  B960:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := D.ExternalWord(D.Target(1),10);
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Reserve(3);
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.ExternalWord(D.Target(1),13);
    D.Words[D.Check(Int64(v6)+2)] := v8;
    D.Words[D.Check(Int64(v6)+1)] := 255;
    v9 := D.ExternalWord(D.Target(1),17);
    v10 := LongInt(Int64(v9) + (2));
    v11 := D.ExternalWord(D.Target(1),10);
    D.ResultWord(v10);
    D.ResultWord(255);
    D.ResultWord(v11);
    D.ResultWord(1);
    PC := 1002;
    D.Invoke(D.Target(1),16);
    Exit;
  B1002:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),10);
    v3 := LongInt(Int64(v2) - (1));
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    v4 := D.ExternalWord(D.Target(1),17);
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v5,0)] := Byte(v6);
    D.Words[D.Check(D.Frame^+5)] := 1;
    PC := 1027;
    D.Invoke(D.Target(4),7);
    Exit;
  B1027:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),9);
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1043;
    D.Invoke(D.Target(2),2);
    Exit;
  B1043:
    PC := 1046;
    D.Invoke(D.Target(1),9);
    Exit;
  B1046:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1051); goto B1051 end else begin D.Step(1048); goto B1048 end;
  B1048:
    D.Trap('TRAP 72');
    Exit;
  B1051:
    PC := 1052;
    D.Enter(13,D.Frame^);
    Exit;
  B1052:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1059); goto B1059 end else begin D.Step(1055); goto B1055 end;
  B1055:
    D.ResultWord(1);
    PC := 1059;
    D.Invoke(D.Target(1),5);
    Exit;
  B1059:
    D.Words[D.ExternalAddress(D.Target(1),12)] := 0;
    PC := 1065;
    D.Enter(16,D.Frame^);
    Exit;
  B1065:
    begin D.Step(1123); goto B1123 end;
  B1067:
    PC := 1070;
    D.Invoke(D.Target(1),13);
    Exit;
  B1070:
    D.ResultWord(1);
    PC := 1074;
    D.Invoke(D.Target(1),6);
    Exit;
  B1074:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1076); goto B1076 end;
  B1076:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(1082); goto B1082 end;
  B1080:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1082); goto B1082 end;
  B1082:
    v1 := D.ExternalWord(D.Target(1),21);
    if v1=0 then begin D.Step(1101); goto B1101 end else begin D.Step(1087); goto B1087 end;
  B1087:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1095;
    D.Invoke(D.Target(2),8);
    Exit;
  B1095:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1108); goto B1108 end;
  B1101:
    v1 := D.ExternalWord(D.Target(1),27);
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1108); goto B1108 end;
  B1108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1113;
    D.Invoke(D.Target(2),6);
    Exit;
  B1113:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1123;
    D.Invoke(D.Target(2),5);
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+5)];
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(1),10)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1131, B1134, B1136, B1137, B1142, B1155, B1157, B1158, B1172, B1176;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1131: goto B1131;
      1134: goto B1134;
      1136: goto B1136;
      1137: goto B1137;
      1142: goto B1142;
      1155: goto B1155;
      1157: goto B1157;
      1158: goto B1158;
      1172: goto B1172;
      1176: goto B1176;
    else D.Trap('invalid continuation') end;
  B1131:
    PC := 1134;
    D.Invoke(D.Target(1),12);
    Exit;
  B1134:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1136); goto B1136 end;
  B1136:
    D.ReturnFrame();
    Exit;
  B1137:
    v1 := D.ExternalWord(D.Target(1),20);
    if v1=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1142); goto B1142 end;
  B1142:
    v1 := D.ExternalWord(D.Target(1),10);
    v2 := D.ExternalWord(D.Target(1),13);
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := LongInt(Int64(v3) + (1));
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(1158); goto B1158 end else begin D.Step(1155); goto B1155 end;
  B1155:
    D.ResultWord(9);
    PC := 1157;
    D.Enter(1,D.Frame^);
    Exit;
  B1157:
    D.ReturnFrame();
    Exit;
  B1158:
    v1 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := D.ExternalWord(D.Target(1),9);
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v4);
    PC := 1172;
    D.Invoke(D.Target(2),7);
    Exit;
  B1172:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1176;
    D.Invoke(D.Target(2),17);
    Exit;
  B1176:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(1),10)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1183, B1188, B1190, B1191, B1202, B1214, B1217, B1233, B1234, B1238, B1241, B1242, B1258, B1266, B1270, B1273, B1276, B1277, B1281, B1284, B1287, B1290, B1293, B1296, B1315, B1334, B1367, B1390, B1393, B1394, B1397, B1401, B1412, B1415, B1419;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1183: goto B1183;
      1188: goto B1188;
      1190: goto B1190;
      1191: goto B1191;
      1202: goto B1202;
      1214: goto B1214;
      1217: goto B1217;
      1233: goto B1233;
      1234: goto B1234;
      1238: goto B1238;
      1241: goto B1241;
      1242: goto B1242;
      1258: goto B1258;
      1266: goto B1266;
      1270: goto B1270;
      1273: goto B1273;
      1276: goto B1276;
      1277: goto B1277;
      1281: goto B1281;
      1284: goto B1284;
      1287: goto B1287;
      1290: goto B1290;
      1293: goto B1293;
      1296: goto B1296;
      1315: goto B1315;
      1334: goto B1334;
      1367: goto B1367;
      1390: goto B1390;
      1393: goto B1393;
      1394: goto B1394;
      1397: goto B1397;
      1401: goto B1401;
      1412: goto B1412;
      1415: goto B1415;
      1419: goto B1419;
    else D.Trap('invalid continuation') end;
  B1183:
    D.Reserve(2);
    PC := 1188;
    D.Invoke(D.Target(1),12);
    Exit;
  B1188:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1191); goto B1191 end else begin D.Step(1190); goto B1190 end;
  B1190:
    D.ReturnFrame();
    Exit;
  B1191:
    v1 := D.ExternalWord(D.Target(1),10);
    v2 := D.ExternalWord(D.Target(1),13);
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1234); goto B1234 end else begin D.Step(1202); goto B1202 end;
  B1202:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),10);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1214;
    D.Invoke(D.Target(1),14);
    Exit;
  B1214:
    PC := 1217;
    D.Invoke(D.Target(4),7);
    Exit;
  B1217:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),9);
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1233;
    D.Invoke(D.Target(2),2);
    Exit;
  B1233:
    D.ReturnFrame();
    Exit;
  B1234:
    D.ResultWord(1);
    PC := 1238;
    D.Invoke(D.Target(1),6);
    Exit;
  B1238:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1241); goto B1241 end;
  B1241:
    D.ReturnFrame();
    Exit;
  B1242:
    v1 := D.ExternalWord(D.Target(1),10);
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := LongInt(Int64(v1) + (v4));
    v6 := Ord(v5 > 255);
    if v6=0 then begin D.Step(1277); goto B1277 end else begin D.Step(1258); goto B1258 end;
  B1258:
    v1 := -(1);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1266;
    D.Invoke(D.Target(3),11);
    Exit;
  B1266:
    D.ResultWord(0);
    PC := 1270;
    D.Invoke(D.Target(1),6);
    Exit;
  B1270:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1276); goto B1276 end else begin D.Step(1273); goto B1273 end;
  B1273:
    D.Trap('TRAP 72');
    Exit;
  B1276:
    D.ReturnFrame();
    Exit;
  B1277:
    D.ResultWord(0);
    PC := 1281;
    D.Invoke(D.Target(1),6);
    Exit;
  B1281:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1284); goto B1284 end;
  B1284:
    D.Trap('TRAP 72');
    Exit;
  B1287:
    PC := 1290;
    D.Invoke(D.Target(1),8);
    Exit;
  B1290:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1296); goto B1296 end else begin D.Step(1293); goto B1293 end;
  B1293:
    D.Trap('TRAP 72');
    Exit;
  B1296:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.ExternalWord(D.Target(1),10);
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v3 <= v5);
    if v6=0 then begin D.Step(1334); goto B1334 end else begin D.Step(1315); goto B1315 end;
  B1315:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1334); goto B1334 end;
  B1334:
    v1 := D.Reserve(3);
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.ExternalWord(D.Target(1),5);
    v6 := LongInt(Int64(v5) + (2));
    D.Words[D.Check(Int64(v1)+2)] := v6;
    D.Words[D.Check(Int64(v1)+1)] := 255;
    v7 := D.ExternalWord(D.Target(1),13);
    v8 := D.ExternalWord(D.Target(1),10);
    D.ResultWord(v7);
    D.ResultWord(255);
    D.ResultWord(1);
    D.ResultWord(v8);
    PC := 1367;
    D.Invoke(D.Target(1),16);
    Exit;
  B1367:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),10);
    v3 := D.ExternalWord(D.Target(1),5);
    v4 := LongInt(Int64(v3) + (2));
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := LongInt(Int64(v2) + (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v7);
    PC := 1390;
    D.Invoke(D.Target(1),8);
    Exit;
  B1390:
    PC := 1393;
    D.Invoke(D.Target(3),22);
    Exit;
  B1393:
    PC := 1394;
    D.Enter(13,D.Frame^);
    Exit;
  B1394:
    PC := 1397;
    D.Invoke(D.Target(3),22);
    Exit;
  B1397:
    D.ResultWord(1);
    PC := 1401;
    D.Invoke(D.Target(1),4);
    Exit;
  B1401:
    D.Words[D.ExternalAddress(D.Target(1),12)] := 0;
    v1 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1412;
    D.Invoke(D.Target(3),3);
    Exit;
  B1412:
    PC := 1415;
    D.Invoke(D.Target(4),8);
    Exit;
  B1415:
    D.ResultWord(2);
    PC := 1419;
    D.Invoke(D.Target(2),14);
    Exit;
  B1419:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1420, B1425, B1427, B1428, B1439, B1446, B1466, B1469, B1485, B1486, B1487;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1420: goto B1420;
      1425: goto B1425;
      1427: goto B1427;
      1428: goto B1428;
      1439: goto B1439;
      1446: goto B1446;
      1466: goto B1466;
      1469: goto B1469;
      1485: goto B1485;
      1486: goto B1486;
      1487: goto B1487;
    else D.Trap('invalid continuation') end;
  B1420:
    D.Reserve(1);
    PC := 1425;
    D.Invoke(D.Target(1),12);
    Exit;
  B1425:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1428); goto B1428 end else begin D.Step(1427); goto B1427 end;
  B1427:
    D.ReturnFrame();
    Exit;
  B1428:
    v1 := D.ExternalWord(D.Target(1),10);
    v2 := D.ExternalWord(D.Target(1),13);
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1446;
    D.Enter(11,D.Frame^);
    Exit;
  B1446:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(1),13);
    v3 := D.ExternalWord(D.Target(1),10);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(1),10);
    v6 := LongInt(Int64(v4) - (v5));
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 1466;
    D.Invoke(D.Target(1),14);
    Exit;
  B1466:
    PC := 1469;
    D.Invoke(D.Target(4),7);
    Exit;
  B1469:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),9);
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1485;
    D.Invoke(D.Target(2),2);
    Exit;
  B1485:
    D.ReturnFrame();
    Exit;
  B1486:
    PC := 1487;
    D.Enter(4,D.Frame^);
    Exit;
  B1487:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1488, B1496, B1509, B1513, B1516, B1519, B1525, B1527, B1531, B1533, B1542, B1545, B1549, B1550, B1554, B1557, B1559, B1567, B1570, B1583, B1589, B1606, B1610, B1615, B1619, B1622, B1623, B1630, B1633, B1637;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1488: goto B1488;
      1496: goto B1496;
      1509: goto B1509;
      1513: goto B1513;
      1516: goto B1516;
      1519: goto B1519;
      1525: goto B1525;
      1527: goto B1527;
      1531: goto B1531;
      1533: goto B1533;
      1542: goto B1542;
      1545: goto B1545;
      1549: goto B1549;
      1550: goto B1550;
      1554: goto B1554;
      1557: goto B1557;
      1559: goto B1559;
      1567: goto B1567;
      1570: goto B1570;
      1583: goto B1583;
      1589: goto B1589;
      1606: goto B1606;
      1610: goto B1610;
      1615: goto B1615;
      1619: goto B1619;
      1622: goto B1622;
      1623: goto B1623;
      1630: goto B1630;
      1633: goto B1633;
      1637: goto B1637;
    else D.Trap('invalid continuation') end;
  B1488:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1509); goto B1509 end else begin D.Step(1496); goto B1496 end;
  B1496:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := LongInt(Int64(v2) + (2));
    D.ForwardWords(v1,v3,64);
    begin D.Step(1513); goto B1513 end;
  B1509:
    D.Words[D.ExternalAddress(D.Target(1),12)] := 0;
    begin D.Step(1513); goto B1513 end;
  B1513:
    PC := 1516;
    D.Invoke(D.Target(1),8);
    Exit;
  B1516:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1519); goto B1519 end;
  B1519:
    v1 := -(1);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1525;
    D.Invoke(D.Target(2),6);
    Exit;
  B1525:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1527); goto B1527 end;
  B1527:
    D.ResultWord(3);
    PC := 1531;
    D.Invoke(D.Target(2),14);
    Exit;
  B1531:
    begin D.Step(1545); goto B1545 end;
  B1533:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1542;
    D.Invoke(D.Target(3),3);
    Exit;
  B1542:
    PC := 1545;
    D.Invoke(D.Target(4),7);
    Exit;
  B1545:
    D.ResultWord(1);
    PC := 1549;
    D.Invoke(D.Target(1),4);
    Exit;
  B1549:
    D.ReturnFrame();
    Exit;
  B1550:
    D.ResultWord(1);
    PC := 1554;
    D.Invoke(D.Target(1),4);
    Exit;
  B1554:
    PC := 1557;
    D.Invoke(D.Target(3),4);
    Exit;
  B1557:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1623); goto B1623 end else begin D.Step(1559); goto B1559 end;
  B1559:
    v1 := D.ExternalWord(D.Target(1),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1567;
    D.Invoke(D.Target(3),3);
    Exit;
  B1567:
    PC := 1570;
    D.Invoke(D.Target(4),7);
    Exit;
  B1570:
    v1 := D.ExternalWord(D.Target(1),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(1),8);
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.ResultWord(v4);
    PC := 1583;
    D.Invoke(D.Target(1),17);
    Exit;
  B1583:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1610); goto B1610 end else begin D.Step(1589); goto B1589 end;
  B1589:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),11);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v3) + (v5));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v6);
    PC := 1606;
    D.Invoke(D.Target(2),2);
    Exit;
  B1606:
    D.ResultWord(1);
    PC := 1610;
    D.Invoke(D.Target(2),14);
    Exit;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 1615;
    D.Invoke(D.Target(1),17);
    Exit;
  B1615:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(1637); goto B1637 end else begin D.Step(1619); goto B1619 end;
  B1619:
    D.Trap('TRAP 72');
    Exit;
  B1622:
    D.ReturnFrame();
    Exit;
  B1623:
    v1 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1630;
    D.Invoke(D.Target(3),3);
    Exit;
  B1630:
    PC := 1633;
    D.Invoke(D.Target(4),8);
    Exit;
  B1633:
    D.ResultWord(2);
    PC := 1637;
    D.Invoke(D.Target(2),14);
    Exit;
  B1637:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1638, B1641, B1648;
  var v1: LongInt;
  begin
    case PC of
      1638: goto B1638;
      1641: goto B1641;
      1648: goto B1648;
    else D.Trap('invalid continuation') end;
  B1638:
    PC := 1641;
    D.Invoke(D.Target(1),13);
    Exit;
  B1641:
    v1 := D.ExternalWord(D.Target(1),13);
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    PC := 1648;
    D.Enter(14,D.Frame^);
    Exit;
  B1648:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1649, B1654, B1661, B1664, B1680, B1685, B1686;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1649: goto B1649;
      1654: goto B1654;
      1661: goto B1661;
      1664: goto B1664;
      1680: goto B1680;
      1685: goto B1685;
      1686: goto B1686;
    else D.Trap('invalid continuation') end;
  B1649:
    v1 := D.ExternalWord(D.Target(1),12);
    if v1=0 then begin D.Step(1685); goto B1685 end else begin D.Step(1654); goto B1654 end;
  B1654:
    v1 := D.ExternalWord(D.Target(1),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1661;
    D.Invoke(D.Target(3),3);
    Exit;
  B1661:
    PC := 1664;
    D.Invoke(D.Target(4),7);
    Exit;
  B1664:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 1680;
    D.Invoke(D.Target(2),2);
    Exit;
  B1680:
    D.Words[D.ExternalAddress(D.Target(1),12)] := 0;
    D.ReturnFrame();
    Exit;
  B1685:
    PC := 1686;
    D.Enter(14,D.Frame^);
    Exit;
  B1686:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1687, B1690, B1692, B1693, B1700, B1701, B1716, B1728, B1734, B1743, B1746, B1762;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1687: goto B1687;
      1690: goto B1690;
      1692: goto B1692;
      1693: goto B1693;
      1700: goto B1700;
      1701: goto B1701;
      1716: goto B1716;
      1728: goto B1728;
      1734: goto B1734;
      1743: goto B1743;
      1746: goto B1746;
      1762: goto B1762;
    else D.Trap('invalid continuation') end;
  B1687:
    PC := 1690;
    D.Invoke(D.Target(1),12);
    Exit;
  B1690:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1693); goto B1693 end else begin D.Step(1692); goto B1692 end;
  B1692:
    D.ReturnFrame();
    Exit;
  B1693:
    v1 := D.ExternalWord(D.Target(1),10);
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1701); goto B1701 end else begin D.Step(1700); goto B1700 end;
  B1700:
    D.ReturnFrame();
    Exit;
  B1701:
    v1 := D.ExternalAddress(D.Target(1),10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(1),10);
    v3 := D.ExternalWord(D.Target(1),13);
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1762); goto B1762 end else begin D.Step(1716); goto B1716 end;
  B1716:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),10);
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1728;
    D.Invoke(D.Target(1),14);
    Exit;
  B1728:
    v1 := D.ExternalWord(D.Target(1),13);
    D.ResultWord(v1);
    PC := 1734;
    D.Invoke(D.Target(2),16);
    Exit;
  B1734:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1743;
    D.Invoke(D.Target(3),3);
    Exit;
  B1743:
    PC := 1746;
    D.Invoke(D.Target(4),7);
    Exit;
  B1746:
    v1 := D.ExternalWord(D.Target(1),13);
    v2 := D.ExternalWord(D.Target(1),9);
    v3 := D.ExternalWord(D.Target(1),6);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 1762;
    D.Invoke(D.Target(2),2);
    Exit;
  B1762:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1763, B1768, B1771, B1774, B1785, B1786, B1788;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1763: goto B1763;
      1768: goto B1768;
      1771: goto B1771;
      1774: goto B1774;
      1785: goto B1785;
      1786: goto B1786;
      1788: goto B1788;
    else D.Trap('invalid continuation') end;
  B1763:
    D.Reserve(1);
    PC := 1768;
    D.Invoke(D.Target(3),15);
    Exit;
  B1768:
    PC := 1771;
    D.Invoke(D.Target(3),1);
    Exit;
  B1771:
    PC := 1774;
    D.Invoke(D.Target(3),7);
    Exit;
  B1774:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.ExternalAddress(D.Target(1),2)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 32);
    if v3=0 then begin D.Step(1786); goto B1786 end else begin D.Step(1785); goto B1785 end;
  B1785:
    D.ReturnFrame();
    Exit;
  B1786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1788;
    D.Enter(1,D.Frame^);
    Exit;
  B1788:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1789;
  begin
    case PC of
      1789: goto B1789;
    else D.Trap('invalid continuation') end;
  B1789:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    72..146: Routine11;
    151..234: Routine12;
    236..250: Routine13;
    251..302: Routine14;
    303..340: Routine15;
    359..425: Routine16;
    426..665: Routine17;
    667..895: Routine1;
    896..1123: Routine2;
    1131..1176: Routine3;
    1183..1419: Routine4;
    1420..1487: Routine5;
    1488..1637: Routine6;
    1638..1648: Routine7;
    1649..1686: Routine8;
    1687..1762: Routine9;
    1763..1788: Routine10;
    1789..1789: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
