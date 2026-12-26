unit ExAot784_WMQuick;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from wordmaker/WMQuick.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init784(var Image: TCodeModule);
procedure Run784(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init784(var Image: TCodeModule);
  const DataBytes: array[0..567] of Byte = (
    87,77,81,117,105,99,107,0,243,4,0,0,14,5,0,0,14,5,0,0,12,5,0,0,14,5,0,0,14,5,0,0,
    14,5,0,0,14,5,0,0,14,5,0,0,14,5,0,0,14,5,0,0,252,4,0,0,167,5,0,0,167,5,0,0,
    167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,167,5,0,0,
    209,5,0,0,209,5,0,0,209,5,0,0,209,5,0,0,209,5,0,0,209,5,0,0,209,5,0,0,209,5,0,0,
    147,5,0,0,209,5,0,0,162,5,0,0,209,5,0,0,209,5,0,0,157,5,0,0,209,5,0,0,209,5,0,0,
    209,5,0,0,209,5,0,0,209,5,0,0,209,5,0,0,142,5,0,0,209,5,0,0,209,5,0,0,209,5,0,0,
    209,5,0,0,209,5,0,0,209,5,0,0,152,5,0,0,209,5,0,0,137,5,0,0,50,6,0,0,54,6,0,0,
    60,6,0,0,63,6,0,0,66,6,0,0,69,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,
    73,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,79,6,0,0,119,6,0,0,85,6,0,0,
    88,6,0,0,119,6,0,0,119,6,0,0,94,6,0,0,119,6,0,0,100,6,0,0,103,6,0,0,119,6,0,0,
    119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,106,6,0,0,122,6,0,0,119,6,0,0,119,6,0,0,
    119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,
    119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,119,6,0,0,109,6,0,0,109,6,0,0,109,6,0,0,
    109,6,0,0,109,6,0,0,109,6,0,0,109,6,0,0,109,6,0,0,109,6,0,0,109,6,0,0,32,79,78,0,
    79,70,70,0,49,8,0,0,22,6,0,0,192,3,0,0,184,7,0,0,108,0,0,0,133,0,0,0,160,0,0,0,
    185,0,0,0,213,0,0,0,242,0,0,0,33,1,0,0,106,1,0,0,127,1,0,0,5,2,0,0,142,2,0,0,
    88,3,0,0,158,3,0,0,36,5,0,0,58,5,0,0,229,5,0,0,245,5,0,0,254,5,0,0,127,6,0,0,
    134,6,0,0,163,6,0,0,204,6,0,0,222,6,0,0,2,0,0,0,50,0,0,0);

  begin with Image do begin
    Name := 'WMQuick'; Path := Name+'.pas';
    Pool := 113; Procs := 27; Code := Procs;
    Multi := 1; Extra := 50;
    Globals := 10; SetLength(Imports,6);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 867;
    Imports[1].Target := 872;
    Imports[2].Target := 847;
    Imports[3].Target := 785;
    Imports[4].Target := 781;
    Imports[5].Target := 783;
  end end;

procedure Run784(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B108, B111, B115, B122, B126, B128, B132;
  var v1, v2: LongInt;
  begin
    case PC of
      108: goto B108;
      111: goto B111;
      115: goto B115;
      122: goto B122;
      126: goto B126;
      128: goto B128;
      132: goto B132;
    else D.Trap('invalid continuation') end;
  B108:
    PC := 111;
    D.Invoke(D.Target(2),13);
    Exit;
  B111:
    D.ResultWord(11);
    PC := 115;
    D.Invoke(D.Target(2),1);
    Exit;
  B115:
    v1 := -(2);
    v2 := LongInt(RorDWord(Cardinal(v1),1 and 31));
    D.ResultWord(v2);
    PC := 122;
    D.Invoke(D.Target(2),17);
    Exit;
  B122:
    D.ResultWord(0);
    PC := 126;
    D.Invoke(D.Target(3),6);
    Exit;
  B126:
    v1 := D.Argument();
    if v1=0 then begin D.Step(132); goto B132 end else begin D.Step(128); goto B128 end;
  B128:
    D.ResultWord(3);
    PC := 132;
    D.Invoke(D.Target(3),14);
    Exit;
  B132:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B133, B136, B140, B148, B153, B155, B159;
  var v1, v2: LongInt;
  begin
    case PC of
      133: goto B133;
      136: goto B136;
      140: goto B140;
      148: goto B148;
      153: goto B153;
      155: goto B155;
      159: goto B159;
    else D.Trap('invalid continuation') end;
  B133:
    PC := 136;
    D.Invoke(D.Target(2),13);
    Exit;
  B136:
    D.ResultWord(11);
    PC := 140;
    D.Invoke(D.Target(2),1);
    Exit;
  B140:
    D.ResultWord(-2147483647);
    PC := 148;
    D.Invoke(D.Target(2),17);
    Exit;
  B148:
    v1 := D.Argument();
    v2 := -(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 153;
    D.Invoke(D.Target(3),6);
    Exit;
  B153:
    v1 := D.Argument();
    if v1=0 then begin D.Step(159); goto B159 end else begin D.Step(155); goto B155 end;
  B155:
    D.ResultWord(3);
    PC := 159;
    D.Invoke(D.Target(3),14);
    Exit;
  B159:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B160, B163, B165, B166, B178;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      160: goto B160;
      163: goto B163;
      165: goto B165;
      166: goto B166;
      178: goto B178;
    else D.Trap('invalid continuation') end;
  B160:
    PC := 163;
    D.Invoke(D.Target(2),12);
    Exit;
  B163:
    v1 := D.Argument();
    if v1=0 then begin D.Step(166); goto B166 end else begin D.Step(165); goto B165 end;
  B165:
    D.ReturnFrame();
    Exit;
  B166:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 178;
    D.Invoke(D.Target(6),1);
    Exit;
  B178:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(2),10)] := v1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B185, B188, B192, B203, B207, B209, B212;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      185: goto B185;
      188: goto B188;
      192: goto B192;
      203: goto B203;
      207: goto B207;
      209: goto B209;
      212: goto B212;
    else D.Trap('invalid continuation') end;
  B185:
    PC := 188;
    D.Invoke(D.Target(2),13);
    Exit;
  B188:
    D.ResultWord(11);
    PC := 192;
    D.Invoke(D.Target(2),1);
    Exit;
  B192:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(2),8);
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v4);
    PC := 203;
    D.Invoke(D.Target(2),17);
    Exit;
  B203:
    D.ResultWord(0);
    PC := 207;
    D.Invoke(D.Target(3),6);
    Exit;
  B207:
    v1 := D.Argument();
    if v1=0 then begin D.Step(212); goto B212 end else begin D.Step(209); goto B209 end;
  B209:
    D.Trap('TRAP 72');
    Exit;
  B212:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B213, B216, B220, B231, B236, B238, B241;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      213: goto B213;
      216: goto B216;
      220: goto B220;
      231: goto B231;
      236: goto B236;
      238: goto B238;
      241: goto B241;
    else D.Trap('invalid continuation') end;
  B213:
    PC := 216;
    D.Invoke(D.Target(2),13);
    Exit;
  B216:
    D.ResultWord(11);
    PC := 220;
    D.Invoke(D.Target(2),1);
    Exit;
  B220:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(2),8);
    v4 := LongInt(Int64(v2) - (v3));
    D.ResultWord(v4);
    PC := 231;
    D.Invoke(D.Target(2),17);
    Exit;
  B231:
    v1 := D.Argument();
    v2 := -(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 236;
    D.Invoke(D.Target(3),6);
    Exit;
  B236:
    v1 := D.Argument();
    if v1=0 then begin D.Step(241); goto B241 end else begin D.Step(238); goto B238 end;
  B238:
    D.Trap('TRAP 72');
    Exit;
  B241:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B242, B245, B247, B248, B259, B272, B288;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      242: goto B242;
      245: goto B245;
      247: goto B247;
      248: goto B248;
      259: goto B259;
      272: goto B272;
      288: goto B288;
    else D.Trap('invalid continuation') end;
  B242:
    PC := 245;
    D.Invoke(D.Target(2),12);
    Exit;
  B245:
    v1 := D.Argument();
    if v1=0 then begin D.Step(248); goto B248 end else begin D.Step(247); goto B247 end;
  B247:
    D.ReturnFrame();
    Exit;
  B248:
    v1 := D.ExternalWord(D.Target(2),10);
    v2 := D.ExternalWord(D.Target(2),13);
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 <= v3);
    if v4=0 then begin D.Step(288); goto B288 end else begin D.Step(259); goto B259 end;
  B259:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.ExternalWord(D.Target(2),10);
    v3 := LongInt(Int64(v2) - (1));
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    PC := 272;
    D.Invoke(D.Target(4),7);
    Exit;
  B272:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.ExternalWord(D.Target(2),9);
    v3 := D.ExternalWord(D.Target(2),6);
    v4 := D.ExternalWord(D.Target(2),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    PC := 288;
    D.Invoke(D.Target(3),2);
    Exit;
  B288:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B289, B292, B294, B295, B306, B319, B333, B344, B347, B361;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      289: goto B289;
      292: goto B292;
      294: goto B294;
      295: goto B295;
      306: goto B306;
      319: goto B319;
      333: goto B333;
      344: goto B344;
      347: goto B347;
      361: goto B361;
    else D.Trap('invalid continuation') end;
  B289:
    PC := 292;
    D.Invoke(D.Target(2),12);
    Exit;
  B292:
    v1 := D.Argument();
    if v1=0 then begin D.Step(295); goto B295 end else begin D.Step(294); goto B294 end;
  B294:
    D.ReturnFrame();
    Exit;
  B295:
    v1 := D.ExternalWord(D.Target(2),10);
    v2 := D.ExternalWord(D.Target(2),13);
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v1 > v3);
    if v4=0 then begin D.Step(319); goto B319 end else begin D.Step(306); goto B306 end;
  B306:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Words[D.ExternalAddress(D.Target(2),10)] := v3;
    begin D.Step(319); goto B319 end;
  B319:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.ExternalWord(D.Target(2),10);
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(1);
    D.ResultWord(v3);
    PC := 333;
    D.Invoke(D.Target(2),14);
    Exit;
  B333:
    D.Words[D.ExternalAddress(D.Target(2),10)] := 1;
    v1 := D.ExternalWord(D.Target(2),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 344;
    D.Invoke(D.Target(1),3);
    Exit;
  B344:
    PC := 347;
    D.Invoke(D.Target(4),7);
    Exit;
  B347:
    v1 := D.ExternalWord(D.Target(2),13);
    v2 := D.ExternalWord(D.Target(2),6);
    v3 := D.ExternalWord(D.Target(2),8);
    v4 := LongInt(Int64(v2) + (v3));
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v4);
    PC := 361;
    D.Invoke(D.Target(3),2);
    Exit;
  B361:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B362, B370, B376, B379;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      362: goto B362;
      370: goto B370;
      376: goto B376;
      379: goto B379;
    else D.Trap('invalid continuation') end;
  B362:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    if v4=0 then begin D.Step(379); goto B379 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 376;
    D.Invoke(D.Target(5),2);
    Exit;
  B376:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 = v2);
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B379:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B383, B386, B389, B395, B406, B409, B421, B423, B443, B445, B453, B464, B467, B476, B484, B488, B490, B503, B505, B513;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      383: goto B383;
      386: goto B386;
      389: goto B389;
      395: goto B395;
      406: goto B406;
      409: goto B409;
      421: goto B421;
      423: goto B423;
      443: goto B443;
      445: goto B445;
      453: goto B453;
      464: goto B464;
      467: goto B467;
      476: goto B476;
      484: goto B484;
      488: goto B488;
      490: goto B490;
      503: goto B503;
      505: goto B505;
      513: goto B513;
    else D.Trap('invalid continuation') end;
  B383:
    D.SaveValues();
    D.Reserve(1);
    begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(423); goto B423 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(423); goto B423 end else begin D.Step(395); goto B395 end;
  B395:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v1,v4)];
    D.ResultWord(v6);
    PC := 406;
    D.Invoke(D.Target(3),11);
    Exit;
  B406:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(423); goto B423 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,0)];
    v7 := Ord(v3 > v6);
    if v7=0 then begin D.Step(395); goto B395 end else begin D.Step(421); goto B421 end;
  B421:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B423:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v3) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^-2)];
    if (0<0) or (0>v9) then D.Trap('range');
    v10 := D.Bytes[D.ByteIndex(v8,0)];
    v11 := Ord(v7 < v10);
    if v11=0 then begin D.Step(445); goto B445 end else begin D.Step(443); goto B443 end;
  B443:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(453); goto B453 end;
  B453:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^-1)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,0)];
    v5 := Ord(v1 > v4);
    if v5=0 then begin D.Step(490); goto B490 end else begin D.Step(464); goto B464 end;
  B464:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(488); goto B488 end else begin D.Step(467); goto B467 end;
  B467:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,0)];
    v5 := Ord(v1 < v4);
    if v5=0 then begin D.Step(488); goto B488 end else begin D.Step(476); goto B476 end;
  B476:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v4);
    PC := 484;
    D.Invoke(D.Target(3),11);
    Exit;
  B484:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(513); goto B513 end else begin D.Step(488); goto B488 end;
  B488:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B490:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^-2)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.ResultWord(v4);
    D.ResultWord(v8);
    PC := 503;
    D.Enter(11,D.Frame^);
    Exit;
  B503:
    v1 := D.Argument();
    if v1=0 then begin D.Step(513); goto B513 end else begin D.Step(505); goto B505 end;
  B505:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(453); goto B453 end;
  B513:
    v1 := D.Words[D.Check(D.Frame^+6)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(386); goto B386 end;
  end;
  procedure Routine13;
  label B517, B531, B534, B536, B540, B562, B566, B570, B580, B583, B587, B591, B596, B601, B608, B610, B614, B623, B630, B634, B639, B642, B644, B652;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      517: goto B517;
      531: goto B531;
      534: goto B534;
      536: goto B536;
      540: goto B540;
      562: goto B562;
      566: goto B566;
      570: goto B570;
      580: goto B580;
      583: goto B583;
      587: goto B587;
      591: goto B591;
      596: goto B596;
      601: goto B601;
      608: goto B608;
      610: goto B610;
      614: goto B614;
      623: goto B623;
      630: goto B630;
      634: goto B634;
      639: goto B639;
      642: goto B642;
      644: goto B644;
      652: goto B652;
    else D.Trap('invalid continuation') end;
  B517:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    v3 := -(1);
    D.ResultWord(30);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 531;
    D.Invoke(D.Target(1),11);
    Exit;
  B531:
    PC := 534;
    D.Invoke(D.Target(1),13);
    Exit;
  B534:
    v1 := D.Argument();
    if v1=0 then begin D.Step(540); goto B540 end else begin D.Step(536); goto B536 end;
  B536:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(601); goto B601 end;
  B540:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.ExternalWord(D.Target(2),5);
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.ExternalAddress(D.Target(2),10);
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    D.ResultWord(v5);
    D.ResultWord(255);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 562;
    D.Enter(12,D.Frame^);
    Exit;
  B562:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(570); goto B570 end else begin D.Step(566); goto B566 end;
  B566:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(601); goto B601 end;
  B570:
    D.Words[D.ExternalAddress(D.Target(2),10)] := 1;
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    PC := 580;
    D.Invoke(D.Target(2),6);
    Exit;
  B580:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(587); goto B587 end else begin D.Step(583); goto B583 end;
  B583:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(601); goto B601 end;
  B587:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(596); goto B596 end else begin D.Step(591); goto B591 end;
  B591:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(531); goto B531 end;
  B596:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(531); goto B531 end;
  B601:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+3)];
    v4 := Ord(v3=0);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 608;
    D.Invoke(D.Target(3),6);
    Exit;
  B608:
    v1 := D.Argument();
    if v1=0 then begin D.Step(614); goto B614 end else begin D.Step(610); goto B610 end;
  B610:
    D.ResultWord(3);
    PC := 614;
    D.Invoke(D.Target(3),14);
    Exit;
  B614:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := D.ExternalWord(D.Target(2),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 623;
    D.Invoke(D.Target(1),3);
    Exit;
  B623:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(634); goto B634 end else begin D.Step(630); goto B630 end;
  B630:
    D.ResultWord(3);
    PC := 634;
    D.Invoke(D.Target(3),14);
    Exit;
  B634:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(644); goto B644 end else begin D.Step(639); goto B639 end;
  B639:
    PC := 642;
    D.Invoke(D.Target(3),15);
    Exit;
  B642:
    begin D.Step(652); goto B652 end;
  B644:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 652;
    D.Invoke(D.Target(3),16);
    Exit;
  B652:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B654, B675, B683, B690, B717, B747, B796, B818, B820, B826, B833, B836, B854;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      654: goto B654;
      675: goto B675;
      683: goto B683;
      690: goto B690;
      717: goto B717;
      747: goto B747;
      796: goto B796;
      818: goto B818;
      820: goto B820;
      826: goto B826;
      833: goto B833;
      836: goto B836;
      854: goto B854;
    else D.Trap('invalid continuation') end;
  B654:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := LongInt(Int64(v3) + (v5));
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+10)] := v8;
    v9 := Ord(v8 > 255);
    if v9=0 then begin D.Step(690); goto B690 end else begin D.Step(675); goto B675 end;
  B675:
    v1 := -(1);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 683;
    D.Invoke(D.Target(1),11);
    Exit;
  B683:
    v1 := D.ExternalAddress(D.Target(2),10);
    v2 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B690:
    v1 := D.Reserve(3);
    v2 := D.ExternalWord(D.Target(2),10);
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.Words[D.Check(Int64(v1)+1)] := 255;
    v5 := D.ExternalWord(D.Target(2),17);
    v6 := LongInt(Int64(v5) + (2));
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 717;
    D.Invoke(D.Target(2),16);
    Exit;
  B717:
    D.Release(3);
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+2)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+1)] := v6;
    v7 := D.ExternalWord(D.Target(2),17);
    v8 := LongInt(Int64(v7) + (2));
    v9 := D.ExternalWord(D.Target(2),10);
    D.ResultWord(v8);
    D.ResultWord(255);
    D.ResultWord(1);
    D.ResultWord(v9);
    PC := 747;
    D.Invoke(D.Target(2),16);
    Exit;
  B747:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,0)];
    v4 := D.ExternalWord(D.Target(2),10);
    v5 := LongInt(Int64(v3) + (v4));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Reserve(3);
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Bytes[D.ByteIndex(v7,0)];
    v9 := D.ExternalWord(D.Target(2),10);
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(Int64(v6)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+2)] := v14;
    D.Words[D.Check(Int64(v6)+1)] := 255;
    v15 := D.ExternalWord(D.Target(2),17);
    v16 := LongInt(Int64(v15) + (2));
    v17 := D.ExternalWord(D.Target(2),10);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Int64(v17) + (v18));
    v20 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v16);
    D.ResultWord(255);
    D.ResultWord(v19);
    D.ResultWord(v20);
    PC := 796;
    D.Invoke(D.Target(2),16);
    Exit;
  B796:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Bytes[D.ByteIndex(v2,0)] := Byte(v3);
    v4 := D.ExternalAddress(D.Target(2),10);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (0<0) or (0>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,0)];
    Inc(D.Words[D.Check(v4)],v7);
    PC := 818;
    D.Invoke(D.Target(2),9);
    Exit;
  B818:
    v1 := D.Argument();
    if v1=0 then begin D.Step(826); goto B826 end else begin D.Step(820); goto B820 end;
  B820:
    D.Words[D.ExternalAddress(D.Target(1),2)] := 1;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B826:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 833;
    D.Invoke(D.Target(1),3);
    Exit;
  B833:
    PC := 836;
    D.Invoke(D.Target(4),7);
    Exit;
  B836:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(2),9);
    v4 := D.ExternalWord(D.Target(2),6);
    v5 := D.ExternalWord(D.Target(2),8);
    v6 := LongInt(Int64(v4) + (v5));
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 854;
    D.Invoke(D.Target(3),2);
    Exit;
  B854:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B856, B860, B865, B868, B878, B882, B889, B892, B895, B902, B908, B912, B914, B918, B920, B924;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      856: goto B856;
      860: goto B860;
      865: goto B865;
      868: goto B868;
      878: goto B878;
      882: goto B882;
      889: goto B889;
      892: goto B892;
      895: goto B895;
      902: goto B902;
      908: goto B908;
      912: goto B912;
      914: goto B914;
      918: goto B918;
      920: goto B920;
      924: goto B924;
    else D.Trap('invalid continuation') end;
  B856:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(868); goto B868 end else begin D.Step(865); goto B865 end;
  B865:
    PC := 868;
    D.Invoke(D.Target(3),15);
    Exit;
  B868:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 878;
    D.Invoke(D.Target(1),3);
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 882;
    D.Invoke(D.Target(1),9);
    Exit;
  B882:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(2),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 889;
    D.Invoke(D.Target(1),3);
    Exit;
  B889:
    PC := 892;
    D.Invoke(D.Target(1),1);
    Exit;
  B892:
    PC := 895;
    D.Invoke(D.Target(1),8);
    Exit;
  B895:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := Ord(v1 = 89);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(912); goto B912 end end else begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 78);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(912); goto B912 end end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 81);
    D.ResultWord(v2);
    begin D.Step(912); goto B912 end;
  B912:
    v1 := D.Argument();
    if v1=0 then begin D.Step(920); goto B920 end else begin D.Step(914); goto B914 end;
  B914:
    D.ResultWord(1);
    PC := 918;
    D.Invoke(D.Target(3),14);
    Exit;
  B918:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B920:
    D.ResultWord(7);
    PC := 924;
    D.Invoke(D.Target(4),2);
    Exit;
  B924:
    begin D.Step(860); goto B860 end;
  end;
  procedure Routine16;
  label B926, B929, B936, B953;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      926: goto B926;
      929: goto B929;
      936: goto B936;
      953: goto B953;
    else D.Trap('invalid continuation') end;
  B926:
    D.SaveValues();
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(929); goto B929 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(953); goto B953 end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v8);
    v9 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(929); goto B929 end;
  B953:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B960, B981, B985, B989, B993, B1003, B1013, B1017, B1021, B1022, B1024, B1025, B1029, B1035, B1039, B1050, B1065, B1076, B1098, B1102, B1106, B1109, B1115, B1120, B1123, B1125, B1132, B1133, B1137, B1148, B1153, B1155, B1163, B1170, B1173, B1192, B1195, B1200, B1203, B1219, B1223, B1225, B1229, B1233, B1237, B1250, B1252, B1253, B1256, B1264, B1267, B1276, B1289, B1291, B1292, B1293, B1294, B1297, B1299, B1306, B1315;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      960: goto B960;
      981: goto B981;
      985: goto B985;
      989: goto B989;
      993: goto B993;
      1003: goto B1003;
      1013: goto B1013;
      1017: goto B1017;
      1021: goto B1021;
      1022: goto B1022;
      1024: goto B1024;
      1025: goto B1025;
      1029: goto B1029;
      1035: goto B1035;
      1039: goto B1039;
      1050: goto B1050;
      1065: goto B1065;
      1076: goto B1076;
      1098: goto B1098;
      1102: goto B1102;
      1106: goto B1106;
      1109: goto B1109;
      1115: goto B1115;
      1120: goto B1120;
      1123: goto B1123;
      1125: goto B1125;
      1132: goto B1132;
      1133: goto B1133;
      1137: goto B1137;
      1148: goto B1148;
      1153: goto B1153;
      1155: goto B1155;
      1163: goto B1163;
      1170: goto B1170;
      1173: goto B1173;
      1192: goto B1192;
      1195: goto B1195;
      1200: goto B1200;
      1203: goto B1203;
      1219: goto B1219;
      1223: goto B1223;
      1225: goto B1225;
      1229: goto B1229;
      1233: goto B1233;
      1237: goto B1237;
      1250: goto B1250;
      1252: goto B1252;
      1253: goto B1253;
      1256: goto B1256;
      1264: goto B1264;
      1267: goto B1267;
      1276: goto B1276;
      1289: goto B1289;
      1291: goto B1291;
      1292: goto B1292;
      1293: goto B1293;
      1294: goto B1294;
      1297: goto B1297;
      1299: goto B1299;
      1306: goto B1306;
      1315: goto B1315;
    else D.Trap('invalid continuation') end;
  B960:
    D.Reserve(8);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.Words[D.ExternalAddress(D.Target(2),2)] := 0;
    PC := 981;
    D.Invoke(D.Target(2),13);
    Exit;
  B981:
    D.ResultWord(11);
    PC := 985;
    D.Invoke(D.Target(2),1);
    Exit;
  B985:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(993); goto B993 end else begin D.Step(989); goto B989 end;
  B989:
    D.Words[D.ExternalAddress(D.Target(2),10)] := 1;
    begin D.Step(993); goto B993 end;
  B993:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 1003;
    D.Enter(16,D.Frame^);
    Exit;
  B1003:
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(Int64(v1)+29);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(80);
    D.ResultWord(v3);
    D.ResultWord(255);
    PC := 1013;
    D.Enter(16,D.Frame^);
    Exit;
  B1013:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    if v2=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1017); goto B1017 end;
  B1017:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.Step(1024); goto B1024 end else begin D.Step(1021); goto B1021 end;
  B1021:
    PC := 1022;
    D.Enter(4,D.Frame^);
    Exit;
  B1022:
    begin D.Step(1025); goto B1025 end;
  B1024:
    PC := 1025;
    D.Enter(5,D.Frame^);
    Exit;
  B1025:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1035); goto B1035 end else begin D.Step(1029); goto B1029 end;
  B1029:
    v1 := D.Words[D.Global(2)];
    v2 := -(2);
    v3 := LongInt(RorDWord(Cardinal(v2),1 and 31));
    D.Words[D.Check(Int64(v1)+7)] := v3;
    begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    if v2=0 then begin D.Step(1076); goto B1076 end else begin D.Step(1039); goto B1039 end;
  B1039:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1076); goto B1076 end else begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.ResultWord(v5);
    PC := 1065;
    D.Invoke(D.Target(5),2);
    Exit;
  B1065:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(v2);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(1050); goto B1050 end else begin D.Step(1076); goto B1076 end;
  B1076:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v3 := -(2);
    v4 := LongInt(RorDWord(Cardinal(v3),1 and 31));
    D.Words[D.Check(D.Frame^+9)] := v4;
    D.Words[D.Check(D.Frame^+6)] := 1;
    v5 := D.Words[D.Global(2)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 >= 1);
    if v7=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1098); goto B1098 end;
  B1098:
    D.ResultWord(10);
    PC := 1102;
    D.Invoke(D.Target(2),1);
    Exit;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1106;
    D.Enter(13,D.Frame^);
    Exit;
  B1106:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1133); goto B1133 end else begin D.Step(1109); goto B1109 end;
  B1109:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1123); goto B1123 end end else begin D.Step(1120); goto B1120 end;
  B1120:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1123); goto B1123 end;
  B1123:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1132); goto B1132 end else begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := -(1);
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1132;
    D.Invoke(D.Target(1),11);
    Exit;
  B1132:
    D.ReturnFrame();
    Exit;
  B1133:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1137); goto B1137 end;
  B1137:
    v1 := D.ExternalWord(D.Target(2),6);
    v2 := D.ExternalWord(D.Target(2),8);
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v3 <> v4);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(1153); goto B1153 end end else begin D.Step(1148); goto B1148 end;
  B1148:
    v1 := D.ExternalWord(D.Target(2),7);
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1153); goto B1153 end;
  B1153:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1155); goto B1155 end;
  B1155:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(2),11);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 = v3);
    if v4=0 then begin D.Step(1170); goto B1170 end else begin D.Step(1163); goto B1163 end;
  B1163:
    v1 := D.ExternalWord(D.Target(2),11);
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(1173); goto B1173 end;
  B1170:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1173); goto B1173 end;
  B1173:
    v1 := D.ExternalWord(D.Target(2),6);
    v2 := D.ExternalWord(D.Target(2),8);
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.ExternalWord(D.Target(2),7);
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.ResultWord(v6);
    D.ResultWord(1);
    PC := 1192;
    D.Invoke(D.Target(1),3);
    Exit;
  B1192:
    PC := 1195;
    D.Invoke(D.Target(4),7);
    Exit;
  B1195:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1200;
    D.Invoke(D.Target(1),3);
    Exit;
  B1200:
    PC := 1203;
    D.Invoke(D.Target(4),7);
    Exit;
  B1203:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(2),6);
    v4 := D.ExternalWord(D.Target(2),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 1219;
    D.Invoke(D.Target(3),2);
    Exit;
  B1219:
    D.ResultWord(3);
    PC := 1223;
    D.Invoke(D.Target(3),14);
    Exit;
  B1223:
    begin D.Step(1229); goto B1229 end;
  B1225:
    v1 := D.ExternalWord(D.Target(2),8);
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1229); goto B1229 end;
  B1229:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1299); goto B1299 end else begin D.Step(1233); goto B1233 end;
  B1233:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1253); goto B1253 end else begin D.Step(1237); goto B1237 end;
  B1237:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1250;
    D.Enter(14,D.Frame^);
    Exit;
  B1250:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1252); goto B1252 end;
  B1252:
    D.ReturnFrame();
    Exit;
  B1253:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 1256;
    D.Enter(15,D.Frame^);
    Exit;
  B1256:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (78));
    v3 := Ord((v2>=0) and (v2<=11));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1293); goto B1293 end else begin D.Step(1264); goto B1264 end;
  B1264:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1267:
    v1 := D.ExternalAddress(D.Target(2),10);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(1306); goto B1306 end;
  B1276:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Bytes[D.ByteIndex(v4,0)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(255);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1289;
    D.Enter(14,D.Frame^);
    Exit;
  B1289:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1306); goto B1306 end else begin D.Step(1291); goto B1291 end;
  B1291:
    D.ReturnFrame();
    Exit;
  B1292:
    D.ReturnFrame();
    Exit;
  B1293:
    v1 := D.Argument();
    begin D.Step(1294); goto B1294 end;
  B1294:
    D.Trap('TRAP 69');
    Exit;
  B1297:
    begin D.Step(1306); goto B1306 end;
  B1299:
    v1 := D.ExternalAddress(D.Target(2),10);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    Inc(D.Words[D.Check(v1)],v3);
    begin D.Step(1306); goto B1306 end;
  B1306:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1098); goto B1098 end else begin D.Step(1315); goto B1315 end;
  B1315:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1316;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1316: goto B1316;
    else D.Trap('invalid continuation') end;
  B1316:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+3)] := 0;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+4)] := 0;
    v5 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v5)+5)] := 0;
    v6 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v6)+7)] := 1;
    v7 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v7)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1338, B1352, B1359, B1365, B1374, B1378, B1380, B1386, B1396, B1405, B1414, B1417, B1422, B1427, B1432, B1437, B1442, B1447, B1450, B1465, B1480, B1483, B1488, B1489, B1496, B1500, B1505, B1508;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1338: goto B1338;
      1352: goto B1352;
      1359: goto B1359;
      1365: goto B1365;
      1374: goto B1374;
      1378: goto B1378;
      1380: goto B1380;
      1386: goto B1386;
      1396: goto B1396;
      1405: goto B1405;
      1414: goto B1414;
      1417: goto B1417;
      1422: goto B1422;
      1427: goto B1427;
      1432: goto B1432;
      1437: goto B1437;
      1442: goto B1442;
      1447: goto B1447;
      1450: goto B1450;
      1465: goto B1465;
      1480: goto B1480;
      1483: goto B1483;
      1488: goto B1488;
      1489: goto B1489;
      1496: goto B1496;
      1500: goto B1500;
      1505: goto B1505;
      1508: goto B1508;
    else D.Trap('invalid continuation') end;
  B1338:
    D.Reserve(4);
    v1 := D.Pool()+14;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    begin D.Step(1352); goto B1352 end;
  B1352:
    v1 := -(1);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1359;
    D.Invoke(D.Target(1),11);
    Exit;
  B1359:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1365;
    D.Invoke(D.Target(5),5);
    Exit;
  B1365:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 63);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1380); goto B1380 end else begin D.Step(1374); goto B1374 end;
  B1374:
    D.ResultWord(0);
    PC := 1378;
    D.Invoke(D.Target(1),16);
    Exit;
  B1378:
    begin D.Step(1352); goto B1352 end;
  B1380:
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 1;
    PC := 1386;
    D.Enter(17,D.Frame^);
    Exit;
  B1386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3=0);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1396); goto B1396 end;
  B1396:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 1405;
    D.Invoke(D.Target(1),8);
    Exit;
  B1405:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((v2>=0) and (v2<=39));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1488); goto B1488 end else begin D.Step(1414); goto B1414 end;
  B1414:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1417:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    begin D.Step(1500); goto B1500 end;
  B1422:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+2)] := 1;
    begin D.Step(1500); goto B1500 end;
  B1427:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+3)] := 1;
    begin D.Step(1500); goto B1500 end;
  B1432:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+5)] := 1;
    begin D.Step(1500); goto B1500 end;
  B1437:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+4)] := 1;
    begin D.Step(1500); goto B1500 end;
  B1442:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+6)] := 1;
    begin D.Step(1500); goto B1500 end;
  B1447:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+7)] := 0;
    begin D.Step(1450); goto B1450 end;
  B1450:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := LongInt(Int64(v2) * (10));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>255) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v4,v5)];
    D.ResultWord(v6);
    PC := 1465;
    D.Invoke(D.Target(5),3);
    Exit;
  B1465:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Argument();
    D.Words[D.Check(Int64(v5)+7)] := v4;
    v6 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    if (v8<0) or (v8>255) then D.Trap('range');
    v9 := D.Bytes[D.ByteIndex(v7,v8)];
    D.ResultWord(v9);
    PC := 1480;
    D.Invoke(D.Target(5),4);
    Exit;
  B1480:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1450); goto B1450 end else begin D.Step(1483); goto B1483 end;
  B1483:
    v1 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1500); goto B1500 end;
  B1488:
    v1 := D.Argument();
    begin D.Step(1489); goto B1489 end;
  B1489:
    v1 := -(1);
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1496;
    D.Invoke(D.Target(1),11);
    Exit;
  B1496:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(1505); goto B1505 end;
  B1500:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1386); goto B1386 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1508); goto B1508 end;
  B1508:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1509, B1516, B1524;
  var v1, v2: LongInt;
  begin
    case PC of
      1509: goto B1509;
      1516: goto B1516;
      1524: goto B1524;
    else D.Trap('invalid continuation') end;
  B1509:
    v1 := -(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1516;
    D.Invoke(D.Target(1),11);
    Exit;
  B1516:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (8));
    D.ResultWord(v2);
    D.ResultWord(80);
    PC := 1524;
    D.Invoke(D.Target(5),5);
    Exit;
  B1524:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1525, B1527, B1532, B1533;
  var v1: LongInt;
  begin
    case PC of
      1525: goto B1525;
      1527: goto B1527;
      1532: goto B1532;
      1533: goto B1533;
    else D.Trap('invalid continuation') end;
  B1525:
    PC := 1527;
    D.Enter(19,D.Frame^);
    Exit;
  B1527:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    PC := 1532;
    D.Enter(18,D.Frame^);
    Exit;
  B1532:
    PC := 1533;
    D.Enter(2,D.Frame^);
    Exit;
  B1533:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1534, B1536, B1546, B1554, B1556, B1557;
  var v1, v2: LongInt;
  begin
    case PC of
      1534: goto B1534;
      1536: goto B1536;
      1546: goto B1546;
      1554: goto B1554;
      1556: goto B1556;
      1557: goto B1557;
    else D.Trap('invalid continuation') end;
  B1534:
    PC := 1536;
    D.Enter(19,D.Frame^);
    Exit;
  B1536:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    v2 := -(1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1546;
    D.Invoke(D.Target(1),11);
    Exit;
  B1546:
    v1 := D.Words[D.Global(2)];
    v2 := D.Check(Int64(v1)+29);
    D.ResultWord(v2);
    D.ResultWord(80);
    PC := 1554;
    D.Invoke(D.Target(5),5);
    Exit;
  B1554:
    PC := 1556;
    D.Enter(18,D.Frame^);
    Exit;
  B1556:
    PC := 1557;
    D.Enter(2,D.Frame^);
    Exit;
  B1557:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1558, B1567, B1570, B1573, B1583, B1586, B1588, B1590, B1594, B1596, B1597, B1599, B1600, B1602, B1603, B1605, B1607, B1609, B1613, B1615, B1619, B1621, B1622, B1624, B1630, B1634, B1636, B1637, B1639, B1640, B1642, B1643, B1645, B1652, B1654, B1655, B1658;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1558: goto B1558;
      1567: goto B1567;
      1570: goto B1570;
      1573: goto B1573;
      1583: goto B1583;
      1586: goto B1586;
      1588: goto B1588;
      1590: goto B1590;
      1594: goto B1594;
      1596: goto B1596;
      1597: goto B1597;
      1599: goto B1599;
      1600: goto B1600;
      1602: goto B1602;
      1603: goto B1603;
      1605: goto B1605;
      1607: goto B1607;
      1609: goto B1609;
      1613: goto B1613;
      1615: goto B1615;
      1619: goto B1619;
      1621: goto B1621;
      1622: goto B1622;
      1624: goto B1624;
      1630: goto B1630;
      1634: goto B1634;
      1636: goto B1636;
      1637: goto B1637;
      1639: goto B1639;
      1640: goto B1640;
      1642: goto B1642;
      1643: goto B1643;
      1645: goto B1645;
      1652: goto B1652;
      1654: goto B1654;
      1655: goto B1655;
      1658: goto B1658;
    else D.Trap('invalid continuation') end;
  B1558:
    D.Reserve(2);
    v1 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1567;
    D.Invoke(D.Target(1),15);
    Exit;
  B1567:
    PC := 1570;
    D.Invoke(D.Target(1),1);
    Exit;
  B1570:
    PC := 1573;
    D.Invoke(D.Target(1),7);
    Exit;
  B1573:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=56));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1654); goto B1654 end else begin D.Step(1583); goto B1583 end;
  B1583:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1586:
    PC := 1588;
    D.Enter(21,D.Frame^);
    Exit;
  B1588:
    begin D.Step(1658); goto B1658 end;
  B1590:
    D.ResultWord(13);
    PC := 1594;
    D.Invoke(D.Target(3),9);
    Exit;
  B1594:
    begin D.Step(1658); goto B1658 end;
  B1596:
    PC := 1597;
    D.Enter(4,D.Frame^);
    Exit;
  B1597:
    begin D.Step(1658); goto B1658 end;
  B1599:
    PC := 1600;
    D.Enter(6,D.Frame^);
    Exit;
  B1600:
    begin D.Step(1658); goto B1658 end;
  B1602:
    PC := 1603;
    D.Enter(8,D.Frame^);
    Exit;
  B1603:
    begin D.Step(1658); goto B1658 end;
  B1605:
    PC := 1607;
    D.Enter(20,D.Frame^);
    Exit;
  B1607:
    begin D.Step(1658); goto B1658 end;
  B1609:
    D.ResultWord(12);
    PC := 1613;
    D.Invoke(D.Target(3),9);
    Exit;
  B1613:
    begin D.Step(1658); goto B1658 end;
  B1615:
    D.ResultWord(11);
    PC := 1619;
    D.Invoke(D.Target(3),9);
    Exit;
  B1619:
    begin D.Step(1658); goto B1658 end;
  B1621:
    PC := 1622;
    D.Enter(5,D.Frame^);
    Exit;
  B1622:
    begin D.Step(1658); goto B1658 end;
  B1624:
    D.Words[D.ExternalAddress(D.Target(2),10)] := 1;
    begin D.Step(1658); goto B1658 end;
  B1630:
    D.ResultWord(10);
    PC := 1634;
    D.Invoke(D.Target(3),9);
    Exit;
  B1634:
    begin D.Step(1658); goto B1658 end;
  B1636:
    PC := 1637;
    D.Enter(7,D.Frame^);
    Exit;
  B1637:
    begin D.Step(1658); goto B1658 end;
  B1639:
    PC := 1640;
    D.Enter(9,D.Frame^);
    Exit;
  B1640:
    begin D.Step(1658); goto B1658 end;
  B1642:
    PC := 1643;
    D.Enter(10,D.Frame^);
    Exit;
  B1643:
    begin D.Step(1658); goto B1658 end;
  B1645:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (48));
    D.ResultWord(v2);
    PC := 1652;
    D.Invoke(D.Target(3),9);
    Exit;
  B1652:
    begin D.Step(1658); goto B1658 end;
  B1654:
    v1 := D.Argument();
    begin D.Step(1655); goto B1655 end;
  B1655:
    PC := 1658;
    D.Invoke(D.Target(1),10);
    Exit;
  B1658:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1663;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1663: goto B1663;
    else D.Trap('invalid continuation') end;
  B1663:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1670, B1680, B1683, B1690, B1691, B1698;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1670: goto B1670;
      1680: goto B1680;
      1683: goto B1683;
      1690: goto B1690;
      1691: goto B1691;
      1698: goto B1698;
    else D.Trap('invalid continuation') end;
  B1670:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(54);
    PC := 1680;
    D.Invoke(D.Target(1),3);
    Exit;
  B1680:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(1691); goto B1691 end else begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Pool()+111;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1690;
    D.Invoke(D.Target(4),4);
    Exit;
  B1690:
    D.ReturnFrame();
    Exit;
  B1691:
    v1 := D.Pool()+112;
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1698;
    D.Invoke(D.Target(4),4);
    Exit;
  B1698:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1699, B1705, B1712, B1714, B1715, B1721, B1727, B1733, B1739;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1699: goto B1699;
      1705: goto B1705;
      1712: goto B1712;
      1714: goto B1714;
      1715: goto B1715;
      1721: goto B1721;
      1727: goto B1727;
      1733: goto B1733;
      1739: goto B1739;
    else D.Trap('invalid continuation') end;
  B1699:
    v1 := D.ExternalWord(D.Target(2),23);
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1712); goto B1712 end end else begin D.Step(1705); goto B1705 end;
  B1705:
    v1 := D.ExternalWord(D.Target(2),19);
    v2 := D.ExternalWord(D.Target(2),2);
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1712); goto B1712 end;
  B1712:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1715); goto B1715 end else begin D.Step(1714); goto B1714 end;
  B1714:
    D.ReturnFrame();
    Exit;
  B1715:
    v1 := D.ExternalWord(D.Target(2),25);
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 1721;
    D.Enter(23,D.Frame^);
    Exit;
  B1721:
    v1 := D.ExternalWord(D.Target(2),24);
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 1727;
    D.Enter(23,D.Frame^);
    Exit;
  B1727:
    v1 := D.ExternalWord(D.Target(2),21);
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 1733;
    D.Enter(23,D.Frame^);
    Exit;
  B1733:
    v1 := D.ExternalWord(D.Target(2),22);
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 1739;
    D.Enter(23,D.Frame^);
    Exit;
  B1739:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B1740, B1755;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1740: goto B1740;
      1755: goto B1755;
    else D.Trap('invalid continuation') end;
  B1740:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.ExternalWord(D.Target(2),7);
    v4 := D.ExternalWord(D.Target(2),9);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 1755;
    D.Invoke(D.Target(6),1);
    Exit;
  B1755:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1758, B1763, B1773, B1774, B1782, B1818, B1825, B1832, B1843, B1864, B1887, B1895, B1896, B1923, B1946, B1948, B1949, B1956, B1959, B1975;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1758: goto B1758;
      1763: goto B1763;
      1773: goto B1773;
      1774: goto B1774;
      1782: goto B1782;
      1818: goto B1818;
      1825: goto B1825;
      1832: goto B1832;
      1843: goto B1843;
      1864: goto B1864;
      1887: goto B1887;
      1895: goto B1895;
      1896: goto B1896;
      1923: goto B1923;
      1946: goto B1946;
      1948: goto B1948;
      1949: goto B1949;
      1956: goto B1956;
      1959: goto B1959;
      1975: goto B1975;
    else D.Trap('invalid continuation') end;
  B1758:
    D.Reserve(5);
    PC := 1763;
    D.Invoke(D.Target(2),13);
    Exit;
  B1763:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1774); goto B1774 end else begin D.Step(1773); goto B1773 end;
  B1773:
    D.ReturnFrame();
    Exit;
  B1774:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 1782;
    D.Invoke(D.Target(3),8);
    Exit;
  B1782:
    v1 := D.Argument();
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := LongInt(Int64(v2) + (2));
    v4 := D.Bytes[D.ByteIndex(v3,0)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) + (1));
    if (v7<0) or (v7>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.ExternalWord(D.Target(2),26);
    v9 := D.ExternalWord(D.Target(2),27);
    v10 := LongInt(Int64(v8) - (v9));
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := LongInt(Int64(v10) - (v11));
    v13 := SarLongInt(v12,1 and 31);
    D.Words[D.Check(D.Frame^+6)] := v13;
    v14 := Ord(v13 > 0);
    if v14=0 then begin D.Step(1825); goto B1825 end else begin D.Step(1818); goto B1818 end;
  B1818:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1832); goto B1832 end;
  B1825:
    v1 := D.ExternalWord(D.Target(2),27);
    if (v1<0) or (v1>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1832); goto B1832 end;
  B1832:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1864); goto B1864 end else begin D.Step(1843); goto B1843 end;
  B1843:
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v3<0) or (v3>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(32);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1864); goto B1864 end;
  B1864:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Bytes[D.ByteIndex(v2,0)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(v5) + (1));
    if (v6<0) or (v6>255) then D.Trap('range');
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := Ord(v9 > 255);
    if v10=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := -(1);
    D.ResultWord(20);
    D.ResultWord(v1);
    D.ResultWord(3);
    PC := 1895;
    D.Invoke(D.Target(1),11);
    Exit;
  B1895:
    D.ReturnFrame();
    Exit;
  B1896:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := LongInt(Int64(v3) + (2));
    D.Words[D.Check(Int64(v1)+2)] := v4;
    D.Words[D.Check(Int64(v1)+1)] := 255;
    v5 := D.ExternalWord(D.Target(2),17);
    v6 := LongInt(Int64(v5) + (2));
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(255);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1923;
    D.Invoke(D.Target(2),16);
    Exit;
  B1923:
    D.Release(3);
    v1 := D.ExternalWord(D.Target(2),17);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.ExternalWord(D.Target(2),5);
    v5 := LongInt(Int64(v4) + (2));
    v6 := D.Bytes[D.ByteIndex(v5,0)];
    v7 := LongInt(Int64(v3) + (v6));
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) - (v8));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(v9);
    PC := 1946;
    D.Invoke(D.Target(2),9);
    Exit;
  B1946:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1949); goto B1949 end else begin D.Step(1948); goto B1948 end;
  B1948:
    D.ReturnFrame();
    Exit;
  B1949:
    v1 := D.ExternalWord(D.Target(2),8);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1956;
    D.Invoke(D.Target(1),3);
    Exit;
  B1956:
    PC := 1959;
    D.Invoke(D.Target(4),7);
    Exit;
  B1959:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.ExternalWord(D.Target(2),6);
    v4 := D.ExternalWord(D.Target(2),8);
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(v5);
    PC := 1975;
    D.Invoke(D.Target(3),2);
    Exit;
  B1975:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1976, B1981, B1983, B1992, B1995, B1998, B2005, B2010, B2012, B2017, B2022, B2024, B2029, B2034, B2036, B2041, B2046, B2048, B2053, B2058, B2060, B2066, B2071, B2073, B2078, B2080, B2082, B2089, B2092;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1976: goto B1976;
      1981: goto B1981;
      1983: goto B1983;
      1992: goto B1992;
      1995: goto B1995;
      1998: goto B1998;
      2005: goto B2005;
      2010: goto B2010;
      2012: goto B2012;
      2017: goto B2017;
      2022: goto B2022;
      2024: goto B2024;
      2029: goto B2029;
      2034: goto B2034;
      2036: goto B2036;
      2041: goto B2041;
      2046: goto B2046;
      2048: goto B2048;
      2053: goto B2053;
      2058: goto B2058;
      2060: goto B2060;
      2066: goto B2066;
      2071: goto B2071;
      2073: goto B2073;
      2078: goto B2078;
      2080: goto B2080;
      2082: goto B2082;
      2089: goto B2089;
      2092: goto B2092;
    else D.Trap('invalid continuation') end;
  B1976:
    D.Reserve(1);
    PC := 1981;
    D.Invoke(D.Target(1),15);
    Exit;
  B1981:
    PC := 1983;
    D.Enter(24,D.Frame^);
    Exit;
  B1983:
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := D.ExternalWord(D.Target(2),9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1992;
    D.Invoke(D.Target(1),3);
    Exit;
  B1992:
    PC := 1995;
    D.Invoke(D.Target(1),1);
    Exit;
  B1995:
    PC := 1998;
    D.Invoke(D.Target(1),7);
    Exit;
  B1998:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 = 23);
    if v2=0 then begin D.Step(2012); goto B2012 end else begin D.Step(2005); goto B2005 end;
  B2005:
    v1 := D.ExternalAddress(D.Target(2),24);
    D.ResultWord(v1);
    PC := 2010;
    D.Enter(22,D.Frame^);
    Exit;
  B2010:
    begin D.Step(2092); goto B2092 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 9);
    if v2=0 then begin D.Step(2024); goto B2024 end else begin D.Step(2017); goto B2017 end;
  B2017:
    v1 := D.ExternalAddress(D.Target(2),21);
    D.ResultWord(v1);
    PC := 2022;
    D.Enter(22,D.Frame^);
    Exit;
  B2022:
    begin D.Step(2092); goto B2092 end;
  B2024:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 10);
    if v2=0 then begin D.Step(2036); goto B2036 end else begin D.Step(2029); goto B2029 end;
  B2029:
    v1 := D.ExternalAddress(D.Target(2),25);
    D.ResultWord(v1);
    PC := 2034;
    D.Enter(22,D.Frame^);
    Exit;
  B2034:
    begin D.Step(2092); goto B2092 end;
  B2036:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(2048); goto B2048 end else begin D.Step(2041); goto B2041 end;
  B2041:
    v1 := D.ExternalAddress(D.Target(2),22);
    D.ResultWord(v1);
    PC := 2046;
    D.Enter(22,D.Frame^);
    Exit;
  B2046:
    begin D.Step(2092); goto B2092 end;
  B2048:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 12);
    if v2=0 then begin D.Step(2060); goto B2060 end else begin D.Step(2053); goto B2053 end;
  B2053:
    v1 := D.ExternalAddress(D.Target(2),27);
    D.ResultWord(v1);
    PC := 2058;
    D.Enter(25,D.Frame^);
    Exit;
  B2058:
    begin D.Step(2092); goto B2092 end;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 18);
    if v2=0 then begin D.Step(2073); goto B2073 end else begin D.Step(2066); goto B2066 end;
  B2066:
    v1 := D.ExternalAddress(D.Target(2),26);
    D.ResultWord(v1);
    PC := 2071;
    D.Enter(25,D.Frame^);
    Exit;
  B2071:
    begin D.Step(2092); goto B2092 end;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(2082); goto B2082 end else begin D.Step(2078); goto B2078 end;
  B2078:
    PC := 2080;
    D.Enter(26,D.Frame^);
    Exit;
  B2080:
    begin D.Step(2092); goto B2092 end;
  B2082:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 32);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2092); goto B2092 end else begin D.Step(2089); goto B2089 end;
  B2089:
    PC := 2092;
    D.Invoke(D.Target(1),10);
    Exit;
  B2092:
    D.Words[D.ExternalAddress(D.Target(2),2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B2097, B2099;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2097: goto B2097;
      2099: goto B2099;
    else D.Trap('invalid continuation') end;
  B2097:
    PC := 2099;
    D.Enter(17,D.Frame^);
    Exit;
  B2099:
    v1 := D.Words[D.Global(2)];
    v2 := LongInt(Int64(v1) + (8));
    D.Bytes[D.ByteIndex(v2,0)] := Byte(0);
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+0)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    108..132: Routine4;
    133..159: Routine5;
    160..178: Routine6;
    185..212: Routine7;
    213..241: Routine8;
    242..288: Routine9;
    289..361: Routine10;
    362..379: Routine11;
    383..513: Routine12;
    517..652: Routine13;
    654..854: Routine14;
    856..924: Routine15;
    926..953: Routine16;
    960..1315: Routine2;
    1316..1316: Routine17;
    1338..1508: Routine18;
    1509..1524: Routine19;
    1525..1533: Routine20;
    1534..1557: Routine21;
    1558..1658: Routine1;
    1663..1663: Routine22;
    1670..1698: Routine23;
    1699..1739: Routine24;
    1740..1755: Routine25;
    1758..1975: Routine26;
    1976..2092: Routine3;
    2097..2099: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
