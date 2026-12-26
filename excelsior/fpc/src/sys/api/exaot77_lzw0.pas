unit ExAot77_LZW0;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from api/LZW0.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init77(var Image: TCodeModule);
procedure Run77(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init77(var Image: TCodeModule);
  const DataBytes: array[0..147] of Byte = (
    76,90,87,48,0,0,0,0,0,16,0,0,0,32,0,0,0,64,0,0,0,128,0,0,152,183,0,0,255,255,255,127,
    139,19,0,0,41,35,0,0,93,70,0,0,207,136,0,0,101,195,0,0,137,13,1,0,76,90,87,255,0,0,0,0,
    20,9,0,0,15,6,0,0,234,7,0,0,109,8,0,0,84,0,0,0,103,0,0,0,148,0,0,0,208,0,0,0,
    17,1,0,0,50,1,0,0,148,1,0,0,254,1,0,0,160,2,0,0,198,2,0,0,208,2,0,0,92,3,0,0,
    49,4,0,0,140,4,0,0,169,5,0,0,209,6,0,0,192,7,0,0);

  begin with Image do begin
    Name := 'LZW0'; Path := Name+'.pas';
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

procedure Run77(var PC: Integer; const D: TDirectContext);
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
  label B510, B523, B529, B536, B544, B552, B558, B560, B566, B576, B595, B599, B618, B628, B629, B649, B655;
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
      649: goto B649;
      655: goto B655;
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
    v8 := Ord(v7 > 16);
    if v8=0 then begin D.Step(655); goto B655 end else begin D.Step(649); goto B649 end;
  B649:
    D.Words[D.Global(2)] := 0;
    D.Words[D.Global(3)] := 139;
    D.ReturnFrame();
    Exit;
  B655:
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
  label B672, B689, B709;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      672: goto B672;
      689: goto B689;
      709: goto B709;
    else D.Trap('invalid continuation') end;
  B672:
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
    PC := 689;
    D.Invoke(D.Target(1),35);
    Exit;
  B689:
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
    PC := 709;
    D.Invoke(D.Target(4),3);
    Exit;
  B709:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B710, B716, B719;
  var v1, v2: LongInt;
  begin
    case PC of
      710: goto B710;
      716: goto B716;
      719: goto B719;
    else D.Trap('invalid continuation') end;
  B710:
    v1 := D.Words[D.Global(26)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(719); goto B719 end else begin D.Step(716); goto B716 end;
  B716:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 719;
    D.Enter(12,D.Frame^);
    Exit;
  B719:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B720, B741, B753, B765, B768, B773, B777, B778, B787, B799, B817, B820, B823, B833, B841, B845, B851;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      720: goto B720;
      741: goto B741;
      753: goto B753;
      765: goto B765;
      768: goto B768;
      773: goto B773;
      777: goto B777;
      778: goto B778;
      787: goto B787;
      799: goto B799;
      817: goto B817;
      820: goto B820;
      823: goto B823;
      833: goto B833;
      841: goto B841;
      845: goto B845;
      851: goto B851;
    else D.Trap('invalid continuation') end;
  B720:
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
    if v10=0 then begin D.Step(768); goto B768 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Global(25)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := D.Words[D.Global(27)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Ord(v4 >= 128);
    if v5=0 then begin D.Step(765); goto B765 end else begin D.Step(753); goto B753 end;
  B753:
    v1 := D.Global(28);
    v2 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v1)],v2);
    v3 := D.Global(27);
    v4 := D.Words[D.Global(4)];
    v5 := LongInt(Cardinal(v4) shl (3 and 31));
    Inc(D.Words[D.Check(v3)],v5);
    begin D.Step(768); goto B768 end;
  B765:
    v1 := D.Words[D.Global(26)];
    D.ResultWord(v1);
    PC := 768;
    D.Enter(12,D.Frame^);
    Exit;
  B768:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(778); goto B778 end else begin D.Step(773); goto B773 end;
  B773:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(778); goto B778 end else begin D.Step(777); goto B777 end;
  B777:
    D.ReturnFrame();
    Exit;
  B778:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(28)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(820); goto B820 end else begin D.Step(787); goto B787 end;
  B787:
    v1 := D.Words[D.Global(25)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := D.Words[D.Global(27)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := Ord(v4 >= 128);
    if v5=0 then begin D.Step(817); goto B817 end else begin D.Step(799); goto B799 end;
  B799:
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
    begin D.Step(820); goto B820 end;
  B817:
    v1 := D.Words[D.Global(27)];
    D.ResultWord(v1);
    PC := 820;
    D.Enter(12,D.Frame^);
    Exit;
  B820:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(833); goto B833 end else begin D.Step(823); goto B823 end;
  B823:
    D.Words[D.Global(4)] := 9;
    D.Words[D.Global(6)] := 511;
    D.Words[D.Global(11)] := 0;
    begin D.Step(851); goto B851 end;
  B833:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(845); goto B845 end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(851); goto B851 end;
  B845:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(6)] := v3;
    begin D.Step(851); goto B851 end;
  B851:
    v1 := D.Words[D.Global(28)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    D.Words[D.Global(27)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B860, B865, B872, B875, B877, B882, B890, B894, B900, B903, B911, B932, B940, B951, B971, B991, B994, B1002, B1008, B1017, B1037, B1039, B1053, B1056;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      860: goto B860;
      865: goto B865;
      872: goto B872;
      875: goto B875;
      877: goto B877;
      882: goto B882;
      890: goto B890;
      894: goto B894;
      900: goto B900;
      903: goto B903;
      911: goto B911;
      932: goto B932;
      940: goto B940;
      951: goto B951;
      971: goto B971;
      991: goto B991;
      994: goto B994;
      1002: goto B1002;
      1008: goto B1008;
      1017: goto B1017;
      1037: goto B1037;
      1039: goto B1039;
      1053: goto B1053;
      1056: goto B1056;
    else D.Trap('invalid continuation') end;
  B860:
    D.Reserve(7);
    v1 := D.Words[D.Global(11)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(875); goto B875 end end else begin D.Step(865); goto B865 end;
  B865:
    v1 := D.Words[D.Global(26)];
    v2 := D.Words[D.Global(27)];
    v3 := Ord(v1 >= v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(875); goto B875 end end else begin D.Step(872); goto B872 end;
  B872:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(875); goto B875 end;
  B875:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1056); goto B1056 end else begin D.Step(877); goto B877 end;
  B877:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(6)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(900); goto B900 end else begin D.Step(882); goto B882 end;
  B882:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Global(5)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(894); goto B894 end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(6)] := v1;
    begin D.Step(900); goto B900 end;
  B894:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(RolDWord(Cardinal(1),v1 and 31));
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Global(6)] := v3;
    begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Global(11)];
    if v1=0 then begin D.Step(911); goto B911 end else begin D.Step(903); goto B903 end;
  B903:
    D.Words[D.Global(4)] := 9;
    D.Words[D.Global(6)] := 511;
    D.Words[D.Global(11)] := 0;
    begin D.Step(911); goto B911 end;
  B911:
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
    if v8=0 then begin D.Step(940); goto B940 end else begin D.Step(932); goto B932 end;
  B932:
    v1 := D.Global(27);
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(1056); goto B1056 end;
  B940:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(971); goto B971 end else begin D.Step(951); goto B951 end;
  B951:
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
    if v11=0 then begin D.Step(951); goto B951 end else begin D.Step(971); goto B971 end;
  B971:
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
    if v6=0 then begin D.Step(994); goto B994 end else begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Words[D.Global(24)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(994); goto B994 end;
  B994:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1002;
    D.Invoke(D.Target(1),32);
    Exit;
  B1002:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1017); goto B1017 end else begin D.Step(1008); goto B1008 end;
  B1008:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    v2 := -(1);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  B1017:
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
    if v8=0 then begin D.Step(1039); goto B1039 end else begin D.Step(1037); goto B1037 end;
  B1037:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := D.Words[D.Global(4)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    v5 := D.Words[D.Global(4)];
    v6 := LongInt(Int64(v4) * (v5));
    D.Words[D.Global(27)] := v6;
    v7 := Ord(v6 <= 0);
    if v7=0 then begin D.Step(1056); goto B1056 end else begin D.Step(1053); goto B1053 end;
  B1053:
    v1 := -(1);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1056:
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
  label B1073, B1087, B1107, B1115, B1122, B1129, B1136, B1141, B1144, B1153, B1163;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1073: goto B1073;
      1087: goto B1087;
      1107: goto B1107;
      1115: goto B1115;
      1122: goto B1122;
      1129: goto B1129;
      1136: goto B1136;
      1141: goto B1141;
      1144: goto B1144;
      1153: goto B1153;
      1163: goto B1163;
    else D.Trap('invalid continuation') end;
  B1073:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := LongInt(Int64(v3) + (10000));
    D.Words[D.Global(13)] := v4;
    v5 := D.Words[D.Global(15)];
    D.ResultWord(v5);
    PC := 1087;
    D.Invoke(D.Target(1),17);
    Exit;
  B1087:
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
    if v9=0 then begin D.Step(1129); goto B1129 end else begin D.Step(1107); goto B1107 end;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := SarLongInt(v1,8 and 31);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1122); goto B1122 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1136); goto B1136 end;
  B1122:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    if v3=0 then D.Trap('division by zero');
    v4 := KronosDivide(v2,v3,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1136); goto B1136 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Words[D.Check(D.Frame^+6)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v3,v4,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(1136); goto B1136 end;
  B1136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1144); goto B1144 end else begin D.Step(1141); goto B1141 end;
  B1141:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(12)] := v1;
    D.ReturnFrame();
    Exit;
  B1144:
    D.Words[D.Global(12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(8)];
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1153;
    D.Invoke(D.Target(4),4);
    Exit;
  B1153:
    D.Words[D.Global(9)] := 257;
    D.Words[D.Global(11)] := 1;
    D.ResultWord(256);
    PC := 1163;
    D.Enter(14,D.Frame^);
    Exit;
  B1163:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1164, B1196, B1202, B1206, B1210, B1219, B1228, B1234, B1239, B1245, B1256, B1261, B1266, B1273, B1274, B1275, B1287, B1294, B1309, B1316, B1317, B1330, B1351, B1356, B1364, B1366, B1371, B1379, B1383, B1392, B1395, B1397, B1402, B1408, B1410, B1417, B1430, B1436, B1439, B1443, B1445, B1447, B1448;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1164: goto B1164;
      1196: goto B1196;
      1202: goto B1202;
      1206: goto B1206;
      1210: goto B1210;
      1219: goto B1219;
      1228: goto B1228;
      1234: goto B1234;
      1239: goto B1239;
      1245: goto B1245;
      1256: goto B1256;
      1261: goto B1261;
      1266: goto B1266;
      1273: goto B1273;
      1274: goto B1274;
      1275: goto B1275;
      1287: goto B1287;
      1294: goto B1294;
      1309: goto B1309;
      1316: goto B1316;
      1317: goto B1317;
      1330: goto B1330;
      1351: goto B1351;
      1356: goto B1356;
      1364: goto B1364;
      1366: goto B1366;
      1371: goto B1371;
      1379: goto B1379;
      1383: goto B1383;
      1392: goto B1392;
      1395: goto B1395;
      1397: goto B1397;
      1402: goto B1402;
      1408: goto B1408;
      1410: goto B1410;
      1417: goto B1417;
      1430: goto B1430;
      1436: goto B1436;
      1439: goto B1439;
      1443: goto B1443;
      1445: goto B1445;
      1447: goto B1447;
      1448: goto B1448;
    else D.Trap('invalid continuation') end;
  B1164:
    D.Reserve(10);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(4)] := 9;
    D.Words[D.Global(5)] := 16;
    D.Words[D.Global(12)] := 0;
    D.Words[D.Global(11)] := 0;
    D.Words[D.Global(13)] := 10000;
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(RolDWord(Cardinal(1),v3 and 31));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Global(6)] := v5;
    D.Words[D.Global(7)] := 65536;
    v6 := D.Words[D.Global(10)];
    if v6=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1196); goto B1196 end;
  B1196:
    D.Words[D.Global(9)] := 257;
    begin D.Step(1206); goto B1206 end;
  B1202:
    D.Words[D.Global(9)] := 256;
    begin D.Step(1206); goto B1206 end;
  B1206:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(1210); goto B1210 end;
  B1210:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 65536);
    if v2=0 then begin D.Step(1228); goto B1228 end else begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Check(D.Frame^+12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (v2));
    D.Words[D.Check(D.Frame^+6)] := v3;
    begin D.Step(1210); goto B1210 end;
  B1228:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := LongInt(Int64(8) - (v1));
    D.Words[D.Check(D.Frame^+12)] := v2;
    D.Words[D.Check(D.Frame^+13)] := 1;
    begin D.Step(1234); goto B1234 end;
  B1234:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1245); goto B1245 end else begin D.Step(1239); goto B1239 end;
  B1239:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    begin D.Step(1234); goto B1234 end;
  B1245:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Global(8)];
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1256;
    D.Invoke(D.Target(4),4);
    Exit;
  B1256:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Global(24)] := v2;
    PC := 1261;
    D.Enter(7,D.Frame^);
    Exit;
  B1261:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(10)];
    v4 := v2 or (v3);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 1266;
    D.Enter(9,D.Frame^);
    Exit;
  B1266:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1275); goto B1275 end else begin D.Step(1273); goto B1273 end;
  B1273:
    PC := 1274;
    D.Enter(13,D.Frame^);
    Exit;
  B1274:
    D.ReturnFrame();
    Exit;
  B1275:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Global(20);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v5)+9)] := 1;
    begin D.Step(1287); goto B1287 end;
  B1287:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Global(22)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1309); goto B1309 end else begin D.Step(1294); goto B1294 end;
  B1294:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Global(20);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (9));
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(1330); goto B1330 end;
  B1309:
    v1 := D.Words[D.Global(24)];
    v2 := Ord(v1 <= 0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1445); goto B1445 end else begin D.Step(1316); goto B1316 end;
  B1316:
    PC := 1317;
    D.Enter(7,D.Frame^);
    Exit;
  B1317:
    v1 := D.Words[D.Global(18)];
    v2 := D.Words[D.Global(20)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Global(20);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (9));
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(1330); goto B1330 end;
  B1330:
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
    if v15=0 then begin D.Step(1397); goto B1397 end else begin D.Step(1351); goto B1351 end;
  B1351:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1397); goto B1397 end else begin D.Step(1356); goto B1356 end;
  B1356:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1364); goto B1364 end;
  B1364:
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(1366); goto B1366 end;
  B1366:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1379); goto B1379 end else begin D.Step(1371); goto B1371 end;
  B1371:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Global(8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    Inc(D.Words[D.Check(v1)],v4);
    begin D.Step(1383); goto B1383 end;
  B1379:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+10)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(1383); goto B1383 end;
  B1383:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 = v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1395); goto B1395 end end else begin D.Step(1392); goto B1392 end;
  B1392:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 < 0);
    D.ResultWord(v2);
    begin D.Step(1395); goto B1395 end;
  B1395:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1366); goto B1366 end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1408); goto B1408 end else begin D.Step(1402); goto B1402 end;
  B1402:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+9)] := v3;
    begin D.Step(1287); goto B1287 end;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1410;
    D.Enter(14,D.Frame^);
    Exit;
  B1410:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(1430); goto B1430 end else begin D.Step(1417); goto B1417 end;
  B1417:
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
    begin D.Step(1287); goto B1287 end;
  B1430:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Global(13)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1436); goto B1436 end;
  B1436:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(1287); goto B1287 end else begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1443;
    D.Enter(16,v2);
    Exit;
  B1443:
    begin D.Step(1287); goto B1287 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1447;
    D.Enter(14,D.Frame^);
    Exit;
  B1447:
    PC := 1448;
    D.Enter(13,D.Frame^);
    Exit;
  B1448:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1449, B1458, B1460, B1465, B1474, B1479, B1484, B1486, B1499, B1504, B1511, B1517, B1520, B1525, B1528, B1530, B1535, B1548, B1549, B1550;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1449: goto B1449;
      1458: goto B1458;
      1460: goto B1460;
      1465: goto B1465;
      1474: goto B1474;
      1479: goto B1479;
      1484: goto B1484;
      1486: goto B1486;
      1499: goto B1499;
      1504: goto B1504;
      1511: goto B1511;
      1517: goto B1517;
      1520: goto B1520;
      1525: goto B1525;
      1528: goto B1528;
      1530: goto B1530;
      1535: goto B1535;
      1548: goto B1548;
      1549: goto B1549;
      1550: goto B1550;
    else D.Trap('invalid continuation') end;
  B1449:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    if v4=0 then begin D.Step(1484); goto B1484 end else begin D.Step(1458); goto B1458 end;
  B1458:
    D.Words[D.Check(D.Frame^+4)] := 5;
    begin D.Step(1460); goto B1460 end;
  B1460:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1465); goto B1465 end;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    v5 := Ord(v1 <= v4);
    if v5=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1460); goto B1460 end;
  B1479:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1486); goto B1486 end;
  B1484:
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1486); goto B1486 end;
  B1486:
    v1 := D.Pool()+8;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Global(8)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (10));
    v6 := D.Words[D.Global(8)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1499;
    D.Invoke(D.Target(5),4);
    Exit;
  B1499:
    v1 := D.ExternalWord(D.Target(5),2);
    if v1=0 then begin D.Step(1511); goto B1511 end else begin D.Step(1504); goto B1504 end;
  B1504:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1511;
    D.Invoke(D.Target(5),4);
    Exit;
  B1511:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1520); goto B1520 end else begin D.Step(1517); goto B1517 end;
  B1517:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1520); goto B1520 end;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1528); goto B1528 end end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.ExternalWord(D.Target(5),2);
    D.ResultWord(v1);
    begin D.Step(1528); goto B1528 end;
  B1528:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1486); goto B1486 end else begin D.Step(1530); goto B1530 end;
  B1530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1549); goto B1549 end else begin D.Step(1535); goto B1535 end;
  B1535:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := LongInt(Int64(v2) + (10));
    v4 := D.Words[D.Global(8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1548;
    D.Invoke(D.Target(5),5);
    Exit;
  B1548:
    D.ReturnFrame();
    Exit;
  B1549:
    PC := 1550;
    D.Enter(6,D.Frame^);
    Exit;
  B1550:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1551, B1572, B1580, B1586, B1594, B1597, B1601, B1604, B1606, B1612, B1618, B1619, B1623, B1630, B1637, B1641, B1646, B1652, B1653, B1656, B1664, B1665, B1672, B1679, B1691, B1711, B1715, B1728, B1735, B1739;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1551: goto B1551;
      1572: goto B1572;
      1580: goto B1580;
      1586: goto B1586;
      1594: goto B1594;
      1597: goto B1597;
      1601: goto B1601;
      1604: goto B1604;
      1606: goto B1606;
      1612: goto B1612;
      1618: goto B1618;
      1619: goto B1619;
      1623: goto B1623;
      1630: goto B1630;
      1637: goto B1637;
      1641: goto B1641;
      1646: goto B1646;
      1652: goto B1652;
      1653: goto B1653;
      1656: goto B1656;
      1664: goto B1664;
      1665: goto B1665;
      1672: goto B1672;
      1679: goto B1679;
      1691: goto B1691;
      1711: goto B1711;
      1715: goto B1715;
      1728: goto B1728;
      1735: goto B1735;
      1739: goto B1739;
    else D.Trap('invalid continuation') end;
  B1551:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+14)] := v1;
    D.Words[D.Global(2)] := 1;
    D.Words[D.Global(10)] := 128;
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Global(14)] := v2;
    D.ResultWord(v2);
    PC := 1572;
    D.Invoke(D.Target(1),17);
    Exit;
  B1572:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(15)] := v2;
    D.ResultWord(v2);
    PC := 1580;
    D.Invoke(D.Target(1),17);
    Exit;
  B1580:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    PC := 1586;
    D.Invoke(D.Target(1),18);
    Exit;
  B1586:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    PC := 1594;
    D.Enter(18,D.Frame^);
    Exit;
  B1594:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1601); goto B1601 end else begin D.Step(1597); goto B1597 end;
  B1597:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1601;
    D.Enter(17,D.Frame^);
    Exit;
  B1601:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1606); goto B1606 end else begin D.Step(1604); goto B1604 end;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1606;
    D.Enter(10,D.Frame^);
    Exit;
  B1606:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1612;
    D.Invoke(D.Target(5),5);
    Exit;
  B1612:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1618;
    D.Invoke(D.Target(5),5);
    Exit;
  B1618:
    PC := 1619;
    D.Enter(4,D.Frame^);
    Exit;
  B1619:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1653); goto B1653 end else begin D.Step(1623); goto B1623 end;
  B1623:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1630;
    D.Invoke(D.Target(1),16);
    Exit;
  B1630:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1637;
    D.Invoke(D.Target(1),16);
    Exit;
  B1637:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 1641;
    D.Invoke(D.Target(1),18);
    Exit;
  B1641:
    v1 := D.Words[D.Global(19)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(1652); goto B1652 end else begin D.Step(1646); goto B1646 end;
  B1646:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1652;
    D.Invoke(D.Target(1),19);
    Exit;
  B1652:
    D.ReturnFrame();
    Exit;
  B1653:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(1665); goto B1665 end else begin D.Step(1656); goto B1656 end;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (12));
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(1665); goto B1665 end else begin D.Step(1664); goto B1664 end;
  B1664:
    D.ReturnFrame();
    Exit;
  B1665:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1672;
    D.Invoke(D.Target(1),16);
    Exit;
  B1672:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1679;
    D.Invoke(D.Target(1),16);
    Exit;
  B1679:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Pool()+14;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+13)] := v3;
    D.Words[D.Check(D.Frame^+12)] := 4;
    D.Words[D.Check(D.Frame^+15)] := 7;
    begin D.Step(1691); goto B1691 end;
  B1691:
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
    if v10=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1711); goto B1711 end;
  B1711:
    D.Words[D.Check(D.Frame^+12)] := 8;
    D.Words[D.Check(D.Frame^+15)] := 11;
    begin D.Step(1715); goto B1715 end;
  B1715:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1715); goto B1715 end else begin D.Step(1728); goto B1728 end;
  B1728:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(12);
    PC := 1735;
    D.Invoke(D.Target(1),35);
    Exit;
  B1735:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1739;
    D.Enter(3,D.Frame^);
    Exit;
  B1739:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (12));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1745, B1761, B1766, B1772, B1781, B1798, B1801, B1807, B1811, B1812, B1821, B1822, B1838, B1839, B1845, B1852, B1855, B1862, B1869, B1876, B1877, B1884, B1893, B1900, B1915, B1926, B1936, B1937, B1957, B1964, B1976, B1979, B1982, B1983;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1745: goto B1745;
      1761: goto B1761;
      1766: goto B1766;
      1772: goto B1772;
      1781: goto B1781;
      1798: goto B1798;
      1801: goto B1801;
      1807: goto B1807;
      1811: goto B1811;
      1812: goto B1812;
      1821: goto B1821;
      1822: goto B1822;
      1838: goto B1838;
      1839: goto B1839;
      1845: goto B1845;
      1852: goto B1852;
      1855: goto B1855;
      1862: goto B1862;
      1869: goto B1869;
      1876: goto B1876;
      1877: goto B1877;
      1884: goto B1884;
      1893: goto B1893;
      1900: goto B1900;
      1915: goto B1915;
      1926: goto B1926;
      1936: goto B1936;
      1937: goto B1937;
      1957: goto B1957;
      1964: goto B1964;
      1976: goto B1976;
      1979: goto B1979;
      1982: goto B1982;
      1983: goto B1983;
    else D.Trap('invalid continuation') end;
  B1745:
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
    begin D.Step(1761); goto B1761 end;
  B1761:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1772); goto B1772 end else begin D.Step(1766); goto B1766 end;
  B1766:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (v1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(1761); goto B1761 end;
  B1772:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := SarLongInt(v1,1 and 31);
    D.Words[D.Check(D.Frame^+11)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 255;
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(1781); goto B1781 end;
  B1781:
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
    if v8=0 then begin D.Step(1781); goto B1781 end else begin D.Step(1798); goto B1798 end;
  B1798:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(1807); goto B1807 end else begin D.Step(1801); goto B1801 end;
  B1801:
    D.Words[D.Global(9)] := 257;
    begin D.Step(1811); goto B1811 end;
  B1807:
    D.Words[D.Global(9)] := 256;
    begin D.Step(1811); goto B1811 end;
  B1811:
    PC := 1812;
    D.Enter(15,D.Frame^);
    Exit;
  B1812:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := -(1);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(1822); goto B1822 end else begin D.Step(1821); goto B1821 end;
  B1821:
    D.ReturnFrame();
    Exit;
  B1822:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Global(23);
    Inc(D.Words[D.Check(v4)],1);
    D.Words[D.Check(D.Frame^+6)] := 65536;
    PC := 1838;
    D.Enter(15,D.Frame^);
    Exit;
  B1838:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1839); goto B1839 end;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := -(1);
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1982); goto B1982 end else begin D.Step(1845); goto B1845 end;
  B1845:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 256);
    if v2=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1852); goto B1852 end;
  B1852:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1855); goto B1855 end;
  B1855:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(256);
    PC := 1862;
    D.Invoke(D.Target(4),3);
    Exit;
  B1862:
    D.Words[D.Global(11)] := 1;
    D.Words[D.Global(9)] := 256;
    PC := 1869;
    D.Enter(15,D.Frame^);
    Exit;
  B1869:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1876); goto B1876 end;
  B1876:
    D.ReturnFrame();
    Exit;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Global(9)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1884); goto B1884 end;
  B1884:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(D.Frame^+8)] := v5;
    begin D.Step(1893); goto B1893 end;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 256);
    if v2=0 then begin D.Step(1915); goto B1915 end else begin D.Step(1900); goto B1900 end;
  B1900:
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
    begin D.Step(1893); goto B1893 end;
  B1915:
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
    begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Global(25)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1937); goto B1937 end else begin D.Step(1936); goto B1936 end;
  B1936:
    PC := 1937;
    D.Enter(8,D.Frame^);
    Exit;
  B1937:
    v1 := D.Words[D.Global(21)];
    v2 := D.Words[D.Global(23)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Global(23);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7 <= 65536);
    if v8=0 then begin D.Step(1926); goto B1926 end else begin D.Step(1957); goto B1957 end;
  B1957:
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1976); goto B1976 end else begin D.Step(1964); goto B1964 end;
  B1964:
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
    begin D.Step(1976); goto B1976 end;
  B1976:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 1979;
    D.Enter(15,D.Frame^);
    Exit;
  B1979:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(1839); goto B1839 end;
  B1982:
    PC := 1983;
    D.Enter(8,D.Frame^);
    Exit;
  B1983:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1984, B1993, B1999, B2005, B2012, B2018, B2024, B2025;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1984: goto B1984;
      1993: goto B1993;
      1999: goto B1999;
      2005: goto B2005;
      2012: goto B2012;
      2018: goto B2018;
      2024: goto B2024;
      2025: goto B2025;
    else D.Trap('invalid continuation') end;
  B1984:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (7));
    D.ResultWord(v2);
    D.ResultWord(18384);
    PC := 1993;
    D.Invoke(D.Target(5),4);
    Exit;
  B1993:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2005); goto B2005 end else begin D.Step(1999); goto B1999 end;
  B1999:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2012;
    D.Invoke(D.Target(5),4);
    Exit;
  B2012:
    v1 := D.ExternalWord(D.Target(5),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2018); goto B2018 end;
  B2018:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(5),3);
    D.Words[D.Global(3)] := v1;
    begin D.Step(2024); goto B2024 end;
  B2024:
    PC := 2025;
    D.Enter(6,D.Frame^);
    Exit;
  B2025:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B2026, B2043, B2051, B2057, B2065, B2069, B2070, B2074, B2079, B2084, B2090, B2093, B2097, B2103, B2108, B2114, B2122, B2123, B2127, B2134, B2141, B2145, B2150, B2156;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2026: goto B2026;
      2043: goto B2043;
      2051: goto B2051;
      2057: goto B2057;
      2065: goto B2065;
      2069: goto B2069;
      2070: goto B2070;
      2074: goto B2074;
      2079: goto B2079;
      2084: goto B2084;
      2090: goto B2090;
      2093: goto B2093;
      2097: goto B2097;
      2103: goto B2103;
      2108: goto B2108;
      2114: goto B2114;
      2122: goto B2122;
      2123: goto B2123;
      2127: goto B2127;
      2134: goto B2134;
      2141: goto B2141;
      2145: goto B2145;
      2150: goto B2150;
      2156: goto B2156;
    else D.Trap('invalid continuation') end;
  B2026:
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
    PC := 2043;
    D.Invoke(D.Target(1),17);
    Exit;
  B2043:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(15)] := v2;
    D.ResultWord(v2);
    PC := 2051;
    D.Invoke(D.Target(1),17);
    Exit;
  B2051:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    PC := 2057;
    D.Invoke(D.Target(1),18);
    Exit;
  B2057:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    D.Words[D.Global(23)] := 0;
    v2 := D.Global(8);
    D.ResultWord(v2);
    PC := 2065;
    D.Enter(11,D.Frame^);
    Exit;
  B2065:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2070); goto B2070 end else begin D.Step(2069); goto B2069 end;
  B2069:
    D.ReturnFrame();
    Exit;
  B2070:
    v1 := D.Words[D.Global(8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2084); goto B2084 end else begin D.Step(2074); goto B2074 end;
  B2074:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(15)];
    v3 := D.Words[D.Global(24)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2079;
    D.Enter(3,D.Frame^);
    Exit;
  B2079:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(24)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ReturnFrame();
    Exit;
  B2084:
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 2090;
    D.Enter(20,D.Frame^);
    Exit;
  B2090:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(2108); goto B2108 end else begin D.Step(2093); goto B2093 end;
  B2093:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2097;
    D.Enter(19,D.Frame^);
    Exit;
  B2097:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(15)];
    D.ResultWord(v2);
    PC := 2103;
    D.Invoke(D.Target(1),17);
    Exit;
  B2103:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(17)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+0)] := v4;
    begin D.Step(2108); goto B2108 end;
  B2108:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2114;
    D.Invoke(D.Target(5),5);
    Exit;
  B2114:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(18384);
    PC := 2122;
    D.Invoke(D.Target(5),5);
    Exit;
  B2122:
    PC := 2123;
    D.Enter(4,D.Frame^);
    Exit;
  B2123:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2156); goto B2156 end else begin D.Step(2127); goto B2127 end;
  B2127:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2134;
    D.Invoke(D.Target(1),16);
    Exit;
  B2134:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2141;
    D.Invoke(D.Target(1),16);
    Exit;
  B2141:
    v1 := D.Words[D.Global(15)];
    D.ResultWord(v1);
    PC := 2145;
    D.Invoke(D.Target(1),18);
    Exit;
  B2145:
    v1 := D.Words[D.Global(19)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(2156); goto B2156 end else begin D.Step(2150); goto B2150 end;
  B2150:
    v1 := D.Words[D.Global(15)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2156;
    D.Invoke(D.Target(1),19);
    Exit;
  B2156:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B2157, B2168, B2174, B2180, B2183, B2187, B2188, B2197, B2205, B2211, B2218, B2223, B2229, B2233, B2236, B2246, B2252, B2258, B2261, B2271, B2277, B2283, B2289, B2290, B2294, B2301, B2308, B2312, B2317, B2323;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2157: goto B2157;
      2168: goto B2168;
      2174: goto B2174;
      2180: goto B2180;
      2183: goto B2183;
      2187: goto B2187;
      2188: goto B2188;
      2197: goto B2197;
      2205: goto B2205;
      2211: goto B2211;
      2218: goto B2218;
      2223: goto B2223;
      2229: goto B2229;
      2233: goto B2233;
      2236: goto B2236;
      2246: goto B2246;
      2252: goto B2252;
      2258: goto B2258;
      2261: goto B2261;
      2271: goto B2271;
      2277: goto B2277;
      2283: goto B2283;
      2289: goto B2289;
      2290: goto B2290;
      2294: goto B2294;
      2301: goto B2301;
      2308: goto B2308;
      2312: goto B2312;
      2317: goto B2317;
      2323: goto B2323;
    else D.Trap('invalid continuation') end;
  B2157:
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
    PC := 2168;
    D.Invoke(D.Target(1),17);
    Exit;
  B2168:
    v1 := D.Argument();
    D.Words[D.Global(16)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 2174;
    D.Invoke(D.Target(1),17);
    Exit;
  B2174:
    v1 := D.Argument();
    D.Words[D.Global(17)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 2180;
    D.Invoke(D.Target(1),18);
    Exit;
  B2180:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    PC := 2183;
    D.Enter(5,D.Frame^);
    Exit;
  B2183:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2187); goto B2187 end;
  B2187:
    D.ReturnFrame();
    Exit;
  B2188:
    v1 := D.Words[D.Global(19)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(2218); goto B2218 end else begin D.Step(2197); goto B2197 end;
  B2197:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(17)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 2205;
    D.Invoke(D.Target(1),21);
    Exit;
  B2205:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2218); goto B2218 end else begin D.Step(2211); goto B2211 end;
  B2211:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    D.ReturnFrame();
    Exit;
  B2218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(2289); goto B2289 end else begin D.Step(2223); goto B2223 end;
  B2223:
    v1 := D.Words[D.Global(25)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(2233); goto B2233 end else begin D.Step(2229); goto B2229 end;
  B2229:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2236); goto B2236 end;
  B2233:
    v1 := D.Words[D.Global(25)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(2236); goto B2236 end;
  B2236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 2246;
    D.Invoke(D.Target(1),34);
    Exit;
  B2246:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2252); goto B2252 end;
  B2252:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(2258); goto B2258 end;
  B2258:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2261); goto B2261 end;
  B2261:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(18)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(2047);
    D.ResultWord(v3);
    PC := 2271;
    D.Invoke(D.Target(1),35);
    Exit;
  B2271:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2277); goto B2277 end;
  B2277:
    D.Words[D.Global(2)] := 0;
    v1 := D.ExternalWord(D.Target(1),9);
    D.Words[D.Global(3)] := v1;
    begin D.Step(2283); goto B2283 end;
  B2283:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(2218); goto B2218 end;
  B2289:
    PC := 2290;
    D.Enter(4,D.Frame^);
    Exit;
  B2290:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2323); goto B2323 end else begin D.Step(2294); goto B2294 end;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(16)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2301;
    D.Invoke(D.Target(1),16);
    Exit;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2308;
    D.Invoke(D.Target(1),16);
    Exit;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 2312;
    D.Invoke(D.Target(1),18);
    Exit;
  B2312:
    v1 := D.Words[D.Global(19)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(2323); goto B2323 end else begin D.Step(2317); goto B2317 end;
  B2317:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2323;
    D.Invoke(D.Target(1),19);
    Exit;
  B2323:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2324;
  begin
    case PC of
      2324: goto B2324;
    else D.Trap('invalid continuation') end;
  B2324:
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
    510..655: Routine11;
    672..709: Routine12;
    710..719: Routine13;
    720..851: Routine14;
    860..1056: Routine15;
    1073..1163: Routine16;
    1164..1448: Routine17;
    1449..1550: Routine18;
    1551..1739: Routine1;
    1745..1983: Routine19;
    1984..2025: Routine20;
    2026..2156: Routine2;
    2157..2323: Routine3;
    2324..2324: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
