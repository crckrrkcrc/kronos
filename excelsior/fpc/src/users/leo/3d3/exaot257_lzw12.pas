unit ExAot257_LZW12;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from 3d3/LZW12.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init257(var Image: TCodeModule);
procedure Run257(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init257(var Image: TCodeModule);
  const DataBytes: array[0..147] of Byte = (
    76,90,87,49,50,0,0,0,0,16,0,0,0,32,0,0,0,64,0,0,0,128,0,0,152,183,0,0,255,255,255,127,
    139,19,0,0,41,35,0,0,93,70,0,0,207,136,0,0,101,195,0,0,137,13,1,0,76,90,87,255,0,0,0,0,
    14,9,0,0,11,6,0,0,228,7,0,0,103,8,0,0,84,0,0,0,103,0,0,0,148,0,0,0,208,0,0,0,
    17,1,0,0,50,1,0,0,148,1,0,0,254,1,0,0,159,2,0,0,197,2,0,0,207,2,0,0,91,3,0,0,
    48,4,0,0,139,4,0,0,165,5,0,0,207,6,0,0,186,7,0,0);

  begin with Image do begin
    Name := 'LZW12'; Path := Name+'.pas';
    Pool := 16; Procs := 21; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 35; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 37;
    Imports[1].Target := 35;
    Imports[2].Target := 56;
    Imports[3].Target := 55;
    Imports[4].Target := 36;
  end end;

procedure Run257(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B84, B93, B102;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      84: goto B84;
      93: goto B93;
      102: goto B102;
    else D.Trap('invalid continuation') end;
  B84:
    v1 := D.Global(18);
    v2 := D.Words[D.Global(25)];
    v3 := SarLongInt(v2,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 93;
    D.Invoke(D.Target(5),5);
    Exit;
  B93:
    v1 := D.Global(21);
    v2 := D.Words[D.Global(25)];
    v3 := SarLongInt(v2,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 102;
    D.Invoke(D.Target(5),5);
    Exit;
  B102:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B103, B114, B123, B128, B129, B142;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      103: goto B103;
      114: goto B114;
      123: goto B123;
      128: goto B128;
      129: goto B129;
      142: goto B142;
    else D.Trap('invalid continuation') end;
  B103:
    D.Words[D.Global(25)] := 8192;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(21)] := 2147483520;
    begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Global(18);
    v2 := D.Words[D.Global(25)];
    v3 := SarLongInt(v2,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 123;
    D.Invoke(D.Target(5),4);
    Exit;
  B123:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(129); goto B129 end else begin D.Step(128); goto B128 end;
  B128:
    D.ReturnFrame();
    Exit;
  B129:
    v1 := D.Words[D.Global(25)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Global(25)] := v2;
    v3 := Ord(v2 < 512);
    if v3=0 then begin D.Step(114); goto B114 end else begin D.Step(142); goto B142 end;
  B142:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 128;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B148, B159, B168, B173, B182, B187, B188, B189, B202;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      148: goto B148;
      159: goto B159;
      168: goto B168;
      173: goto B173;
      182: goto B182;
      187: goto B187;
      188: goto B188;
      189: goto B189;
      202: goto B202;
    else D.Trap('invalid continuation') end;
  B148:
    D.Words[D.Global(25)] := 8192;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(21)] := 2147483520;
    begin D.Step(159); goto B159 end;
  B159:
    v1 := D.Global(18);
    v2 := D.Words[D.Global(25)];
    v3 := SarLongInt(v2,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 168;
    D.Invoke(D.Target(5),4);
    Exit;
  B168:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(189); goto B189 end else begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Global(21);
    v2 := D.Words[D.Global(25)];
    v3 := SarLongInt(v2,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 182;
    D.Invoke(D.Target(5),4);
    Exit;
  B182:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(188); goto B188 end else begin D.Step(187); goto B187 end;
  B187:
    D.ReturnFrame();
    Exit;
  B188:
    PC := 189;
    D.Enter(4,D.Frame^);
    Exit;
  B189:
    v1 := D.Words[D.Global(25)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Global(25)] := v2;
    v3 := Ord(v2 < 512);
    if v3=0 then begin D.Step(159); goto B159 end else begin D.Step(202); goto B202 end;
  B202:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 128;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B208, B216, B223, B230, B235, B238, B248, B259, B265;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      208: goto B208;
      216: goto B216;
      223: goto B223;
      230: goto B230;
      235: goto B235;
      238: goto B238;
      248: goto B248;
      259: goto B259;
      265: goto B265;
    else D.Trap('invalid continuation') end;
  B208:
    D.Reserve(1);
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(223); goto B223 end else begin D.Step(216); goto B216 end;
  B216:
    D.Words[D.Global(22)] := 0;
    D.Words[D.Global(20)] := 0;
    D.ReturnFrame();
    Exit;
  B223:
    v1 := D.Words[D.Global(24)];
    v2 := D.Words[D.Global(25)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(235); goto B235 end else begin D.Step(230); goto B230 end;
  B230:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(238); goto B238 end;
  B235:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(238); goto B238 end;
  B238:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 248;
    D.Invoke(D.Target(1),34);
    Exit;
  B248:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Global(22)] := v1;
    v2 := D.ExternalWord(D.Target(1),8);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(265); goto B265 end else begin D.Step(259); goto B259 end;
  B259:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(265); goto B265 end;
  B265:
    D.Words[D.Global(20)] := 0;
    v1 := D.Global(24);
    v2 := D.Words[D.Check(D.Frame^+4)];
    Dec(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B273, B278, B279, B290, B299, B305;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      273: goto B273;
      278: goto B278;
      279: goto B279;
      290: goto B290;
      299: goto B299;
      305: goto B305;
    else D.Trap('invalid continuation') end;
  B273:
    v1 := D.Words[D.Global(23)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(279); goto B279 end else begin D.Step(278); goto B278 end;
  B278:
    D.ReturnFrame();
    Exit;
  B279:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(23)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 290;
    D.Invoke(D.Target(1),35);
    Exit;
  B290:
    D.Words[D.Global(23)] := 0;
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(305); goto B305 end else begin D.Step(299); goto B299 end;
  B299:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(305); goto B305 end;
  B305:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B306, B319, B346, B360, B364, B385;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      306: goto B306;
      319: goto B319;
      346: goto B346;
      360: goto B360;
      364: goto B364;
      385: goto B385;
    else D.Trap('invalid continuation') end;
  B306:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(25)];
    v5 := SarLongInt(v4,2 and 31);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 319;
    D.Invoke(D.Target(4),3);
    Exit;
  B319:
    v1 := D.Words[D.Global(21)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(76);
    v2 := D.Words[D.Global(21)];
    D.Bytes[D.ByteIndex(v2,1)] := Byte(90);
    v3 := D.Words[D.Global(21)];
    D.Bytes[D.ByteIndex(v3,2)] := Byte(87);
    v4 := D.Words[D.Global(21)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v4,3)] := Byte(v5);
    D.Words[D.Check(D.Frame^+6)] := 4;
    D.Words[D.Check(D.Frame^+7)] := 7;
    begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(346); goto B346 end else begin D.Step(360); goto B360 end;
  B360:
    D.Words[D.Check(D.Frame^+6)] := 8;
    D.Words[D.Check(D.Frame^+7)] := 11;
    begin D.Step(364); goto B364 end;
  B364:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (255);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := SarLongInt(v5,8 and 31);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+6)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(364); goto B364 end else begin D.Step(385); goto B385 end;
  B385:
    D.Words[D.Global(28)] := 12;
    v1 := LongInt(Cardinal(12) shl (3 and 31));
    D.Words[D.Global(26)] := v1;
    v2 := D.Words[D.Global(28)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    v6 := LongInt(Int64(v3) + (v5));
    D.Words[D.Global(27)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B404, B414, B430, B436, B443, B450, B470, B477, B483, B490, B496, B502, B509;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      404: goto B404;
      414: goto B414;
      430: goto B430;
      436: goto B436;
      443: goto B443;
      450: goto B450;
      470: goto B470;
      477: goto B477;
      483: goto B483;
      490: goto B490;
      496: goto B496;
      502: goto B502;
      509: goto B509;
    else D.Trap('invalid continuation') end;
  B404:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Global(15)];
    D.ResultWord(v3);
    PC := 414;
    D.Invoke(D.Target(1),17);
    Exit;
  B414:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(17)];
    v5 := LongInt(Int64(v3) - (v4));
    D.Words[D.Check(Int64(v2)+0)] := v5;
    v6 := D.Words[D.Global(15)];
    v7 := D.Words[D.Global(17)];
    v8 := LongInt(Int64(v7) + (4));
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 430;
    D.Invoke(D.Target(1),16);
    Exit;
  B430:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(443); goto B443 end else begin D.Step(436); goto B436 end;
  B436:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B443:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and (255);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := SarLongInt(v5,8 and 31);
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(450); goto B450 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(4);
    PC := 477;
    D.Invoke(D.Target(1),35);
    Exit;
  B477:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(490); goto B490 end else begin D.Step(483); goto B483 end;
  B483:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B490:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 496;
    D.Invoke(D.Target(1),16);
    Exit;
  B496:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(509); goto B509 end else begin D.Step(502); goto B502 end;
  B502:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B509:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B510, B523, B529, B536, B544, B552, B558, B560, B566, B576, B595, B599, B618, B628, B629, B648, B654;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      510: goto B510;
      523: goto B523;
      529: goto B529;
      536: goto B536;
      544: goto B544;
      552: goto B552;
      558: goto B558;
      560: goto B560;
      566: goto B566;
      576: goto B576;
      595: goto B595;
      599: goto B599;
      618: goto B618;
      628: goto B628;
      629: goto B629;
      648: goto B648;
      654: goto B654;
    else D.Trap('invalid continuation') end;
  B510:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 523;
    D.Invoke(D.Target(1),34);
    Exit;
  B523:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(536); goto B536 end else begin D.Step(529); goto B529 end;
  B529:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B536:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 76);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(558); goto B558 end end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 <> 90);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(558); goto B558 end end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord(v2 <> 87);
    D.ResultWord(v3);
    begin D.Step(558); goto B558 end;
  B558:
    v1 := D.Argument();
    if v1=0 then begin D.Step(566); goto B566 end else begin D.Step(560); goto B560 end;
  B560:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 136;
    D.ReturnFrame();
    Exit;
  B566:
    D.Words[D.Global(24)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 7;
    D.Words[D.Check(D.Frame^+7)] := 4;
    begin D.Step(576); goto B576 end;
  B576:
    v1 := D.Words[D.Global(24)];
    v2 := LongInt(Cardinal(v1) shl (8 and 31));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Global(24)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v7) - (1));
    D.Words[D.Check(D.Frame^+5)] := v8;
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := Ord(v8 < v9);
    if v10=0 then begin D.Step(576); goto B576 end else begin D.Step(595); goto B595 end;
  B595:
    D.Words[D.Check(D.Frame^+5)] := 11;
    D.Words[D.Check(D.Frame^+7)] := 8;
    begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := LongInt(Int64(v8) - (1));
    D.Words[D.Check(D.Frame^+5)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := Ord(v9 < v10);
    if v11=0 then begin D.Step(599); goto B599 end else begin D.Step(618); goto B618 end;
  B618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Bytes[D.ByteIndex(v1,3)];
    D.Words[D.Global(5)] := v2;
    v3 := Ord(v2 = 255);
    if v3=0 then begin D.Step(629); goto B629 end else begin D.Step(628); goto B628 end;
  B628:
    D.ReturnFrame();
    Exit;
  B629:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (128);
    D.Words[D.Global(10)] := v2;
    v3 := D.Words[D.Global(5)];
    v4 := v3 and (31);
    D.Words[D.Global(5)] := v4;
    v5 := D.Words[D.Global(5)];
    v6 := LongInt(RolDWord(Cardinal(1),v5 and 31));
    D.Words[D.Global(7)] := v6;
    v7 := D.Words[D.Global(5)];
    v8 := Ord(v7 > 12);
    if v8=0 then begin D.Step(654); goto B654 end else begin D.Step(648); goto B648 end;
  B648:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 139;
    D.ReturnFrame();
    Exit;
  B654:
    v1 := D.Global(24);
    Dec(D.Words[D.Check(v1)],12);
    D.Words[D.Global(28)] := 0;
    D.Words[D.Global(26)] := 0;
    D.Words[D.Global(27)] := 0;
    D.Words[D.Global(22)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B671, B688, B708;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      671: goto B671;
      688: goto B688;
      708: goto B708;
    else D.Trap('invalid continuation') end;
  B671:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (8));
    v6 := LongInt(Int64(v5) - (1));
    v7 := SarLongInt(v6,3 and 31);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(2047);
    D.ResultWord(v7);
    PC := 688;
    D.Invoke(D.Target(1),35);
    Exit;
  B688:
    D.Words[D.Global(28)] := 0;
    D.Words[D.Global(26)] := 0;
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    D.Words[D.Global(27)] := v2;
    v3 := D.Words[D.Global(21)];
    v4 := D.Words[D.Global(25)];
    v5 := SarLongInt(v4,2 and 31);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 708;
    D.Invoke(D.Target(4),3);
    Exit;
  B708:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B709, B715, B718;
  var v1, v2: LongInt;
  begin
    case PC of
      709: goto B709;
      715: goto B715;
      718: goto B718;
    else D.Trap('invalid continuation') end;
  B709:
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(718); goto B718 end else begin D.Step(715); goto B715 end;
  B715:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 718;
    D.Enter(12,D.Frame^);
    Exit;
  B718:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B719, B740, B752, B764, B767, B772, B776, B777, B786, B798, B816, B819, B822, B832, B840, B844, B850;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      719: goto B719;
      740: goto B740;
      752: goto B752;
      764: goto B764;
      767: goto B767;
      772: goto B772;
      776: goto B776;
      777: goto B777;
      786: goto B786;
      798: goto B798;
      816: goto B816;
      819: goto B819;
      822: goto B822;
      832: goto B832;
      840: goto B840;
      844: goto B844;
      850: goto B850;
    else D.Trap('invalid continuation') end;
  B719:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(21)];
    v3 := D.Words[D.Global(26)];
    v4 := D.Check(D.Frame^+4);
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v5);
    D.BitTransfer(False);
    v6 := D.Global(26);
    v7 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v6)],v7);
    v8 := D.Words[D.Global(26)];
    v9 := D.Words[D.Global(27)];
    v10 := Ord(v8 >= v9);
    if v10=0 then begin D.Step(767); goto B767 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Global(25)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := D.Words[D.Global(27)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Ord(v4 >= 96);
    if v5=0 then begin D.Step(764); goto B764 end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Global(28);
    v2 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(27);
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    Inc(D.Words[D.Check(v3)],v5);
    begin D.Step(767); goto B767 end;
  B764:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 767;
    D.Enter(12,D.Frame^);
    Exit;
  B767:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(777); goto B777 end else begin D.Step(772); goto B772 end;
  B772:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(777); goto B777 end else begin D.Step(776); goto B776 end;
  B776:
    D.ReturnFrame();
    Exit;
  B777:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(28)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(819); goto B819 end else begin D.Step(786); goto B786 end;
  B786:
    v1 := D.Words[D.Global(25)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := D.Words[D.Global(27)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Ord(v4 >= 96);
    if v5=0 then begin D.Step(816); goto B816 end else begin D.Step(798); goto B798 end;
  B798:
    v1 := D.Global(28);
    v2 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(27);
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    Inc(D.Words[D.Check(v3)],v5);
    v6 := D.Words[D.Global(28)];
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    D.Words[D.Global(26)] := v7;
    begin D.Step(819); goto B819 end;
  B816:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 819;
    D.Enter(12,D.Frame^);
    Exit;
  B819:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(832); goto B832 end else begin D.Step(822); goto B822 end;
  B822:
    D.Words[D.Global(4)] := 9;
    D.Words[D.Global(6)] := 511;
    D.Words[D.Global(11)] := 0;
    begin D.Step(850); goto B850 end;
  B832:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(844); goto B844 end else begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(850); goto B850 end;
  B844:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(6)] := v3;
    begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Global(27)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B859, B864, B871, B874, B876, B881, B889, B893, B899, B902, B910, B931, B939, B950, B970, B990, B993, B1001, B1007, B1016, B1036, B1038, B1052, B1055;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      859: goto B859;
      864: goto B864;
      871: goto B871;
      874: goto B874;
      876: goto B876;
      881: goto B881;
      889: goto B889;
      893: goto B893;
      899: goto B899;
      902: goto B902;
      910: goto B910;
      931: goto B931;
      939: goto B939;
      950: goto B950;
      970: goto B970;
      990: goto B990;
      993: goto B993;
      1001: goto B1001;
      1007: goto B1007;
      1016: goto B1016;
      1036: goto B1036;
      1038: goto B1038;
      1052: goto B1052;
      1055: goto B1055;
    else D.Trap('invalid continuation') end;
  B859:
    D.Reserve(7);
    v1 := D.Words[D.Global(11)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(874); goto B874 end end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(874); goto B874 end end else begin D.Step(871); goto B871 end;
  B871:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(874); goto B874 end;
  B874:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1055); goto B1055 end else begin D.Step(876); goto B876 end;
  B876:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(899); goto B899 end else begin D.Step(881); goto B881 end;
  B881:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(893); goto B893 end else begin D.Step(889); goto B889 end;
  B889:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(899); goto B899 end;
  B893:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(6)] := v3;
    begin D.Step(899); goto B899 end;
  B899:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(910); goto B910 end else begin D.Step(902); goto B902 end;
  B902:
    D.Words[D.Global(4)] := 9;
    D.Words[D.Global(6)] := 511;
    D.Words[D.Global(11)] := 0;
    begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Global(27)];
    v2 := SarLongInt(v1,3 and 31);
    D.Words[D.Global(28)] := v2;
    v3 := D.Words[D.Global(27)];
    D.Words[D.Global(26)] := v3;
    v4 := D.Words[D.Global(22)];
    v5 := D.Words[D.Global(28)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := Ord(v6 >= v7);
    if v8=0 then begin D.Step(939); goto B939 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Global(27);
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(1055); goto B1055 end;
  B939:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(970); goto B970 end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Global(18)];
    v4 := D.Words[D.Global(28)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Bytes[D.ByteIndex(v3,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+9)];
    v9 := LongInt(Int64(v8) + (1));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := Ord(v9 > v10);
    if v11=0 then begin D.Step(950); goto B950 end else begin D.Step(970); goto B970 end;
  B970:
    D.Words[D.Global(28)] := 0;
    D.Words[D.Global(26)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(22)] := v1;
    v2 := D.Words[D.Global(25)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Global(24)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(993); goto B993 end else begin D.Step(990); goto B990 end;
  B990:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(993); goto B993 end;
  B993:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1001;
    D.Invoke(D.Target(1),32);
    Exit;
  B1001:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1016); goto B1016 end else begin D.Step(1007); goto B1007 end;
  B1007:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    v2 := -(1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1016:
    v1 := D.ExternalWord(D.Target(1),7);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Global(22);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Global(24);
    v5 := D.Words[D.Check(D.Frame^+8)];
    Dec(D.Words[D.Check(v4)],v5);
    v6 := D.Words[D.Global(22)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1038); goto B1038 end else begin D.Step(1036); goto B1036 end;
  B1036:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1038); goto B1038 end;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := D.Words[D.Global(4)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v4) * (v5));
    D.Words[D.Global(27)] := v6;
    v7 := Ord(v6 <= 0);
    if v7=0 then begin D.Step(1055); goto B1055 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1055:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Global(26)];
    v4 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.BitTransfer(False);
    v5 := D.Global(26);
    v6 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v5)],v6);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1072, B1086, B1106, B1114, B1121, B1128, B1135, B1140, B1143, B1152, B1162;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1072: goto B1072;
      1086: goto B1086;
      1106: goto B1106;
      1114: goto B1114;
      1121: goto B1121;
      1128: goto B1128;
      1135: goto B1135;
      1140: goto B1140;
      1143: goto B1143;
      1152: goto B1152;
      1162: goto B1162;
    else D.Trap('invalid continuation') end;
  B1072:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v3) + (10000));
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v5);
    PC := 1086;
    D.Invoke(D.Target(1),17);
    Exit;
  B1086:
    v1 := D.Words[D.Global(26)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := LongInt(Int64(v2) - (1));
    v4 := SarLongInt(v3,3 and 31);
    v5 := D.Argument();
    v6 := LongInt(Int64(v5) + (v4));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := Ord(v8 > 8388607);
    if v9=0 then begin D.Step(1128); goto B1128 end else begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,8 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1135); goto B1135 end;
  B1121:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1135); goto B1135 end;
  B1128:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(1135); goto B1135 end;
  B1135:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1143); goto B1143 end else begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(12)] := v1;
    D.ReturnFrame();
    Exit;
  B1143:
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1152;
    D.Invoke(D.Target(4),4);
    Exit;
  B1152:
    D.Words[D.Global(9)] := 257;
    D.Words[D.Global(11)] := 1;
    D.ResultWord(256);
    PC := 1162;
    D.Enter(14,D.Frame^);
    Exit;
  B1162:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1163, B1192, B1198, B1202, B1206, B1215, B1224, B1230, B1235, B1241, B1252, B1257, B1262, B1269, B1270, B1271, B1283, B1290, B1305, B1312, B1313, B1326, B1347, B1352, B1360, B1362, B1367, B1375, B1379, B1388, B1391, B1393, B1398, B1404, B1406, B1413, B1426, B1432, B1435, B1439, B1441, B1443, B1444;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1163: goto B1163;
      1192: goto B1192;
      1198: goto B1198;
      1202: goto B1202;
      1206: goto B1206;
      1215: goto B1215;
      1224: goto B1224;
      1230: goto B1230;
      1235: goto B1235;
      1241: goto B1241;
      1252: goto B1252;
      1257: goto B1257;
      1262: goto B1262;
      1269: goto B1269;
      1270: goto B1270;
      1271: goto B1271;
      1283: goto B1283;
      1290: goto B1290;
      1305: goto B1305;
      1312: goto B1312;
      1313: goto B1313;
      1326: goto B1326;
      1347: goto B1347;
      1352: goto B1352;
      1360: goto B1360;
      1362: goto B1362;
      1367: goto B1367;
      1375: goto B1375;
      1379: goto B1379;
      1388: goto B1388;
      1391: goto B1391;
      1393: goto B1393;
      1398: goto B1398;
      1404: goto B1404;
      1406: goto B1406;
      1413: goto B1413;
      1426: goto B1426;
      1432: goto B1432;
      1435: goto B1435;
      1439: goto B1439;
      1441: goto B1441;
      1443: goto B1443;
      1444: goto B1444;
    else D.Trap('invalid continuation') end;
  B1163:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(4)] := 9;
    D.Words[D.Global(5)] := 12;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(13)] := 10000;
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(RolDWord(Cardinal(1),v3 and 31));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Global(6)] := v5;
    D.Words[D.Global(7)] := 4096;
    v6 := D.Words[D.Global(10)];
    if v6=0 then begin D.Step(1198); goto B1198 end else begin D.Step(1192); goto B1192 end;
  B1192:
    D.Words[D.Global(9)] := 257;
    begin D.Step(1202); goto B1202 end;
  B1198:
    D.Words[D.Global(9)] := 256;
    begin D.Step(1202); goto B1202 end;
  B1202:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 65536);
    if v2=0 then begin D.Step(1224); goto B1224 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1206); goto B1206 end;
  B1224:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(8) - (v1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1241); goto B1241 end else begin D.Step(1235); goto B1235 end;
  B1235:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(1230); goto B1230 end;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(8)];
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1252;
    D.Invoke(D.Target(4),4);
    Exit;
  B1252:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(24)] := v2;
    PC := 1257;
    D.Enter(7,D.Frame^);
    Exit;
  B1257:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(10)];
    v4 := v2 or (v3);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1262;
    D.Enter(9,D.Frame^);
    Exit;
  B1262:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1271); goto B1271 end else begin D.Step(1269); goto B1269 end;
  B1269:
    PC := 1270;
    D.Enter(13,D.Frame^);
    Exit;
  B1270:
    D.ReturnFrame();
    Exit;
  B1271:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Global(20);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+9)] := 1;
    begin D.Step(1283); goto B1283 end;
  B1283:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1305); goto B1305 end else begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Global(20);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (9));
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(1326); goto B1326 end;
  B1305:
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1312); goto B1312 end;
  B1312:
    PC := 1313;
    D.Enter(7,D.Frame^);
    Exit;
  B1313:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Global(20);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (9));
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(1326); goto B1326 end;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(RolDWord(Cardinal(v1),v2 and 31));
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(RolDWord(Cardinal(v6),v7 and 31));
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := v8 xor (v9);
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(D.Frame^+7)];
    v13 := D.Words[D.Check(Int64(v11)+(v12))];
    D.Words[D.Check(D.Frame^+11)] := v13;
    v14 := D.Words[D.Check(D.Frame^+6)];
    v15 := Ord(v13 <> v14);
    if v15=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1347); goto B1347 end;
  B1347:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1352); goto B1352 end;
  B1352:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1362); goto B1362 end else begin D.Step(1360); goto B1360 end;
  B1360:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(1362); goto B1362 end;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1367); goto B1367 end;
  B1367:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    Inc(D.Words[D.Check(v1)],v4);
    begin D.Step(1379); goto B1379 end;
  B1375:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(1379); goto B1379 end;
  B1379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1391); goto B1391 end end else begin D.Step(1388); goto B1388 end;
  B1388:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1391); goto B1391 end;
  B1391:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1362); goto B1362 end else begin D.Step(1393); goto B1393 end;
  B1393:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1404); goto B1404 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(1283); goto B1283 end;
  B1404:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1406;
    D.Enter(14,D.Frame^);
    Exit;
  B1406:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v4)+(v5))] := v6;
    v7 := D.Global(9);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1283); goto B1283 end;
  B1426:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1283); goto B1283 end else begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(1283); goto B1283 end else begin D.Step(1435); goto B1435 end;
  B1435:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1439;
    D.Enter(16,v2);
    Exit;
  B1439:
    begin D.Step(1283); goto B1283 end;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1443;
    D.Enter(14,D.Frame^);
    Exit;
  B1443:
    PC := 1444;
    D.Enter(13,D.Frame^);
    Exit;
  B1444:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1445, B1454, B1456, B1461, B1470, B1475, B1480, B1482, B1495, B1500, B1507, B1513, B1516, B1521, B1524, B1526, B1531, B1544, B1545, B1546;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1445: goto B1445;
      1454: goto B1454;
      1456: goto B1456;
      1461: goto B1461;
      1470: goto B1470;
      1475: goto B1475;
      1480: goto B1480;
      1482: goto B1482;
      1495: goto B1495;
      1500: goto B1500;
      1507: goto B1507;
      1513: goto B1513;
      1516: goto B1516;
      1521: goto B1521;
      1524: goto B1524;
      1526: goto B1526;
      1531: goto B1531;
      1544: goto B1544;
      1545: goto B1545;
      1546: goto B1546;
    else D.Trap('invalid continuation') end;
  B1445:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if v4=0 then begin D.Step(1480); goto B1480 end else begin D.Step(1454); goto B1454 end;
  B1454:
    D.Words[D.Check(D.Frame^+4)] := 5;
    begin D.Step(1456); goto B1456 end;
  B1456:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1461); goto B1461 end;
  B1461:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(1475); goto B1475 end else begin D.Step(1470); goto B1470 end;
  B1470:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1456); goto B1456 end;
  B1475:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1482); goto B1482 end;
  B1480:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1482); goto B1482 end;
  B1482:
    v1 := D.Pool()+8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (10));
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1495;
    D.Invoke(D.Target(5),4);
    Exit;
  B1495:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1500); goto B1500 end;
  B1500:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1507;
    D.Invoke(D.Target(5),4);
    Exit;
  B1507:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1516); goto B1516 end else begin D.Step(1513); goto B1513 end;
  B1513:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1516); goto B1516 end;
  B1516:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1524); goto B1524 end end else begin D.Step(1521); goto B1521 end;
  B1521:
    v1 := D.ExternalWord(D.Target(5),2);
    D.ResultWord(v1);
    begin D.Step(1524); goto B1524 end;
  B1524:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1482); goto B1482 end else begin D.Step(1526); goto B1526 end;
  B1526:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1545); goto B1545 end else begin D.Step(1531); goto B1531 end;
  B1531:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1544;
    D.Invoke(D.Target(5),5);
    Exit;
  B1544:
    D.ReturnFrame();
    Exit;
  B1545:
    PC := 1546;
    D.Enter(6,D.Frame^);
    Exit;
  B1546:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1547, B1570, B1578, B1584, B1592, B1595, B1599, B1602, B1604, B1610, B1616, B1617, B1621, B1628, B1635, B1639, B1644, B1650, B1651, B1654, B1662, B1663, B1670, B1677, B1689, B1709, B1713, B1726, B1733, B1737;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1547: goto B1547;
      1570: goto B1570;
      1578: goto B1578;
      1584: goto B1584;
      1592: goto B1592;
      1595: goto B1595;
      1599: goto B1599;
      1602: goto B1602;
      1604: goto B1604;
      1610: goto B1610;
      1616: goto B1616;
      1617: goto B1617;
      1621: goto B1621;
      1628: goto B1628;
      1635: goto B1635;
      1639: goto B1639;
      1644: goto B1644;
      1650: goto B1650;
      1651: goto B1651;
      1654: goto B1654;
      1662: goto B1662;
      1663: goto B1663;
      1670: goto B1670;
      1677: goto B1677;
      1689: goto B1689;
      1709: goto B1709;
      1713: goto B1713;
      1726: goto B1726;
      1733: goto B1733;
      1737: goto B1737;
    else D.Trap('invalid continuation') end;
  B1547:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(10)] := 128;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(14)] := v2;
    D.ResultWord(v2);
    PC := 1570;
    D.Invoke(D.Target(1),17);
    Exit;
  B1570:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(15)] := v2;
    D.ResultWord(v2);
    PC := 1578;
    D.Invoke(D.Target(1),17);
    Exit;
  B1578:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    PC := 1584;
    D.Invoke(D.Target(1),18);
    Exit;
  B1584:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    PC := 1592;
    D.Enter(18,D.Frame^);
    Exit;
  B1592:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1599); goto B1599 end else begin D.Step(1595); goto B1595 end;
  B1595:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1599;
    D.Enter(17,D.Frame^);
    Exit;
  B1599:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1604); goto B1604 end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1604;
    D.Enter(10,D.Frame^);
    Exit;
  B1604:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1610;
    D.Invoke(D.Target(5),5);
    Exit;
  B1610:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1616;
    D.Invoke(D.Target(5),5);
    Exit;
  B1616:
    PC := 1617;
    D.Enter(4,D.Frame^);
    Exit;
  B1617:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1621); goto B1621 end;
  B1621:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1628;
    D.Invoke(D.Target(1),16);
    Exit;
  B1628:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1635;
    D.Invoke(D.Target(1),16);
    Exit;
  B1635:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1639;
    D.Invoke(D.Target(1),18);
    Exit;
  B1639:
    v1 := D.Words[D.Global(19)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(1650); goto B1650 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1650;
    D.Invoke(D.Target(1),19);
    Exit;
  B1650:
    D.ReturnFrame();
    Exit;
  B1651:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1654); goto B1654 end;
  B1654:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (12));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1662); goto B1662 end;
  B1662:
    D.ReturnFrame();
    Exit;
  B1663:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1670;
    D.Invoke(D.Target(1),16);
    Exit;
  B1670:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1677;
    D.Invoke(D.Target(1),16);
    Exit;
  B1677:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Pool()+14;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 4;
    D.Words[D.Check(D.Frame^+15)] := 7;
    begin D.Step(1689); goto B1689 end;
  B1689:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := v3 and (255);
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+13)];
    v6 := SarLongInt(v5,8 and 31);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+15)];
    v10 := Ord(v8 > v9);
    if v10=0 then begin D.Step(1689); goto B1689 end else begin D.Step(1709); goto B1709 end;
  B1709:
    D.Words[D.Check(D.Frame^+12)] := 8;
    D.Words[D.Check(D.Frame^+15)] := 11;
    begin D.Step(1713); goto B1713 end;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1713); goto B1713 end else begin D.Step(1726); goto B1726 end;
  B1726:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 1733;
    D.Invoke(D.Target(1),35);
    Exit;
  B1733:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1737;
    D.Enter(3,D.Frame^);
    Exit;
  B1737:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (12));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1743, B1759, B1764, B1770, B1779, B1796, B1799, B1805, B1809, B1810, B1819, B1820, B1834, B1835, B1841, B1848, B1851, B1858, B1865, B1872, B1873, B1880, B1889, B1896, B1911, B1922, B1932, B1933, B1951, B1958, B1970, B1973, B1976, B1977;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1743: goto B1743;
      1759: goto B1759;
      1764: goto B1764;
      1770: goto B1770;
      1779: goto B1779;
      1796: goto B1796;
      1799: goto B1799;
      1805: goto B1805;
      1809: goto B1809;
      1810: goto B1810;
      1819: goto B1819;
      1820: goto B1820;
      1834: goto B1834;
      1835: goto B1835;
      1841: goto B1841;
      1848: goto B1848;
      1851: goto B1851;
      1858: goto B1858;
      1865: goto B1865;
      1872: goto B1872;
      1873: goto B1873;
      1880: goto B1880;
      1889: goto B1889;
      1896: goto B1896;
      1911: goto B1911;
      1922: goto B1922;
      1932: goto B1932;
      1933: goto B1933;
      1951: goto B1951;
      1958: goto B1958;
      1970: goto B1970;
      1973: goto B1973;
      1976: goto B1976;
      1977: goto B1977;
    else D.Trap('invalid continuation') end;
  B1743:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(4)] := 9;
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(RolDWord(Cardinal(1),v3 and 31));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Global(6)] := v5;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Check(D.Frame^+11)] := 1;
    begin D.Step(1759); goto B1759 end;
  B1759:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1770); goto B1770 end else begin D.Step(1764); goto B1764 end;
  B1764:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1759); goto B1759 end;
  B1770:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 255;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(1779); goto B1779 end;
  B1779:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v4);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := Ord(v6 < v7);
    if v8=0 then begin D.Step(1779); goto B1779 end else begin D.Step(1796); goto B1796 end;
  B1796:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(1805); goto B1805 end else begin D.Step(1799); goto B1799 end;
  B1799:
    D.Words[D.Global(9)] := 257;
    begin D.Step(1809); goto B1809 end;
  B1805:
    D.Words[D.Global(9)] := 256;
    begin D.Step(1809); goto B1809 end;
  B1809:
    PC := 1810;
    D.Enter(15,D.Frame^);
    Exit;
  B1810:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1820); goto B1820 end else begin D.Step(1819); goto B1819 end;
  B1819:
    D.ReturnFrame();
    Exit;
  B1820:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(23);
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Check(D.Frame^+6)] := 4096;
    PC := 1834;
    D.Enter(15,D.Frame^);
    Exit;
  B1834:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1841); goto B1841 end;
  B1841:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 256);
    if v2=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1851); goto B1851 end;
  B1851:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 1858;
    D.Invoke(D.Target(4),3);
    Exit;
  B1858:
    D.Words[D.Global(11)] := 1;
    D.Words[D.Global(9)] := 256;
    PC := 1865;
    D.Enter(15,D.Frame^);
    Exit;
  B1865:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1873); goto B1873 end else begin D.Step(1872); goto B1872 end;
  B1872:
    D.ReturnFrame();
    Exit;
  B1873:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1889); goto B1889 end else begin D.Step(1880); goto B1880 end;
  B1880:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1889); goto B1889 end;
  B1889:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 256);
    if v2=0 then begin D.Step(1911); goto B1911 end else begin D.Step(1896); goto B1896 end;
  B1896:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Words[D.Check(Int64(v7)+(v8))];
    D.Words[D.Check(D.Frame^+8)] := v9;
    begin D.Step(1889); goto B1889 end;
  B1911:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v6);
    v7 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(1922); goto B1922 end;
  B1922:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1933); goto B1933 end else begin D.Step(1932); goto B1932 end;
  B1932:
    PC := 1933;
    D.Enter(8,D.Frame^);
    Exit;
  B1933:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Global(23);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 <= 4096);
    if v8=0 then begin D.Step(1922); goto B1922 end else begin D.Step(1951); goto B1951 end;
  B1951:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1970); goto B1970 end else begin D.Step(1958); goto B1958 end;
  B1958:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (1));
    D.Words[D.Global(9)] := v8;
    begin D.Step(1970); goto B1970 end;
  B1970:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 1973;
    D.Enter(15,D.Frame^);
    Exit;
  B1973:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1835); goto B1835 end;
  B1976:
    PC := 1977;
    D.Enter(8,D.Frame^);
    Exit;
  B1977:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1978, B1987, B1993, B1999, B2006, B2012, B2018, B2019;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1978: goto B1978;
      1987: goto B1987;
      1993: goto B1993;
      1999: goto B1999;
      2006: goto B2006;
      2012: goto B2012;
      2018: goto B2018;
      2019: goto B2019;
    else D.Trap('invalid continuation') end;
  B1978:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(3024);
    PC := 1987;
    D.Invoke(D.Target(5),4);
    Exit;
  B1987:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1999); goto B1999 end else begin D.Step(1993); goto B1993 end;
  B1993:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(1999); goto B1999 end;
  B1999:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2006;
    D.Invoke(D.Target(5),4);
    Exit;
  B2006:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2018); goto B2018 end else begin D.Step(2012); goto B2012 end;
  B2012:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(2018); goto B2018 end;
  B2018:
    PC := 2019;
    D.Enter(6,D.Frame^);
    Exit;
  B2019:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2020, B2037, B2045, B2051, B2059, B2063, B2064, B2068, B2073, B2078, B2084, B2087, B2091, B2097, B2102, B2108, B2116, B2117, B2121, B2128, B2135, B2139, B2144, B2150;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2020: goto B2020;
      2037: goto B2037;
      2045: goto B2045;
      2051: goto B2051;
      2059: goto B2059;
      2063: goto B2063;
      2064: goto B2064;
      2068: goto B2068;
      2073: goto B2073;
      2078: goto B2078;
      2084: goto B2084;
      2087: goto B2087;
      2091: goto B2091;
      2097: goto B2097;
      2102: goto B2102;
      2108: goto B2108;
      2116: goto B2116;
      2117: goto B2117;
      2121: goto B2121;
      2128: goto B2128;
      2135: goto B2135;
      2139: goto B2139;
      2144: goto B2144;
      2150: goto B2150;
    else D.Trap('invalid continuation') end;
  B2020:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(14)] := v4;
    D.ResultWord(v4);
    PC := 2037;
    D.Invoke(D.Target(1),17);
    Exit;
  B2037:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(15)] := v2;
    D.ResultWord(v2);
    PC := 2045;
    D.Invoke(D.Target(1),17);
    Exit;
  B2045:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    PC := 2051;
    D.Invoke(D.Target(1),18);
    Exit;
  B2051:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    D.Words[D.Global(23)] := 0;
    v2 := D.Global(8);
    D.ResultWord(v2);
    PC := 2059;
    D.Enter(11,D.Frame^);
    Exit;
  B2059:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2064); goto B2064 end else begin D.Step(2063); goto B2063 end;
  B2063:
    D.ReturnFrame();
    Exit;
  B2064:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2078); goto B2078 end else begin D.Step(2068); goto B2068 end;
  B2068:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2073;
    D.Enter(3,D.Frame^);
    Exit;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B2078:
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2084;
    D.Enter(20,D.Frame^);
    Exit;
  B2084:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(2102); goto B2102 end else begin D.Step(2087); goto B2087 end;
  B2087:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2091;
    D.Enter(19,D.Frame^);
    Exit;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    PC := 2097;
    D.Invoke(D.Target(1),17);
    Exit;
  B2097:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(2102); goto B2102 end;
  B2102:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2108;
    D.Invoke(D.Target(5),5);
    Exit;
  B2108:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(3024);
    PC := 2116;
    D.Invoke(D.Target(5),5);
    Exit;
  B2116:
    PC := 2117;
    D.Enter(4,D.Frame^);
    Exit;
  B2117:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2150); goto B2150 end else begin D.Step(2121); goto B2121 end;
  B2121:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2128;
    D.Invoke(D.Target(1),16);
    Exit;
  B2128:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2135;
    D.Invoke(D.Target(1),16);
    Exit;
  B2135:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2139;
    D.Invoke(D.Target(1),18);
    Exit;
  B2139:
    v1 := D.Words[D.Global(19)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(2150); goto B2150 end else begin D.Step(2144); goto B2144 end;
  B2144:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2150;
    D.Invoke(D.Target(1),19);
    Exit;
  B2150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2151, B2162, B2168, B2174, B2177, B2181, B2182, B2191, B2199, B2205, B2212, B2217, B2223, B2227, B2230, B2240, B2246, B2252, B2255, B2265, B2271, B2277, B2283, B2284, B2288, B2295, B2302, B2306, B2311, B2317;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2151: goto B2151;
      2162: goto B2162;
      2168: goto B2168;
      2174: goto B2174;
      2177: goto B2177;
      2181: goto B2181;
      2182: goto B2182;
      2191: goto B2191;
      2199: goto B2199;
      2205: goto B2205;
      2212: goto B2212;
      2217: goto B2217;
      2223: goto B2223;
      2227: goto B2227;
      2230: goto B2230;
      2240: goto B2240;
      2246: goto B2246;
      2252: goto B2252;
      2255: goto B2255;
      2265: goto B2265;
      2271: goto B2271;
      2277: goto B2277;
      2283: goto B2283;
      2284: goto B2284;
      2288: goto B2288;
      2295: goto B2295;
      2302: goto B2302;
      2306: goto B2306;
      2311: goto B2311;
      2317: goto B2317;
    else D.Trap('invalid continuation') end;
  B2151:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(2)] := 1;
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    PC := 2162;
    D.Invoke(D.Target(1),17);
    Exit;
  B2162:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 2168;
    D.Invoke(D.Target(1),17);
    Exit;
  B2168:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 2174;
    D.Invoke(D.Target(1),18);
    Exit;
  B2174:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    PC := 2177;
    D.Enter(5,D.Frame^);
    Exit;
  B2177:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2182); goto B2182 end else begin D.Step(2181); goto B2181 end;
  B2181:
    D.ReturnFrame();
    Exit;
  B2182:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(2212); goto B2212 end else begin D.Step(2191); goto B2191 end;
  B2191:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2199;
    D.Invoke(D.Target(1),21);
    Exit;
  B2199:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2212); goto B2212 end else begin D.Step(2205); goto B2205 end;
  B2205:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2217); goto B2217 end;
  B2217:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2227); goto B2227 end else begin D.Step(2223); goto B2223 end;
  B2223:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2230); goto B2230 end;
  B2227:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2230); goto B2230 end;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 2240;
    D.Invoke(D.Target(1),34);
    Exit;
  B2240:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2252); goto B2252 end else begin D.Step(2246); goto B2246 end;
  B2246:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(2252); goto B2252 end;
  B2252:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(2277); goto B2277 end else begin D.Step(2255); goto B2255 end;
  B2255:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 2265;
    D.Invoke(D.Target(1),35);
    Exit;
  B2265:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2277); goto B2277 end else begin D.Step(2271); goto B2271 end;
  B2271:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(2277); goto B2277 end;
  B2277:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(2212); goto B2212 end;
  B2283:
    PC := 2284;
    D.Enter(4,D.Frame^);
    Exit;
  B2284:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2317); goto B2317 end else begin D.Step(2288); goto B2288 end;
  B2288:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2295;
    D.Invoke(D.Target(1),16);
    Exit;
  B2295:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2302;
    D.Invoke(D.Target(1),16);
    Exit;
  B2302:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2306;
    D.Invoke(D.Target(1),18);
    Exit;
  B2306:
    v1 := D.Words[D.Global(19)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(2317); goto B2317 end else begin D.Step(2311); goto B2311 end;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2317;
    D.Invoke(D.Target(1),19);
    Exit;
  B2317:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2318;
  begin
    case PC of
      2318: goto B2318;
    else D.Trap('invalid continuation') end;
  B2318:
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(15)] := 2147483520;
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(21)] := 2147483520;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(3)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    84..102: Routine4;
    103..142: Routine5;
    148..202: Routine6;
    208..265: Routine7;
    273..305: Routine8;
    306..385: Routine9;
    404..509: Routine10;
    510..654: Routine11;
    671..708: Routine12;
    709..718: Routine13;
    719..850: Routine14;
    859..1055: Routine15;
    1072..1162: Routine16;
    1163..1444: Routine17;
    1445..1546: Routine18;
    1547..1737: Routine1;
    1743..1977: Routine19;
    1978..2019: Routine20;
    2020..2150: Routine2;
    2151..2317: Routine3;
    2318..2318: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
