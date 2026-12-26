unit ExAot211_inFPP;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86a/inFPP.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init211(var Image: TCodeModule);
procedure Run211(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init211(var Image: TCodeModule);
  const DataBytes: array[0..183] of Byte = (
    105,110,70,80,80,0,0,0,62,2,0,0,76,2,0,0,99,2,0,0,87,2,0,0,111,2,0,0,123,2,0,0,
    174,1,0,0,175,1,0,0,209,1,0,0,192,1,0,0,226,1,0,0,243,1,0,0,136,3,0,0,150,3,0,0,
    173,3,0,0,161,3,0,0,185,3,0,0,197,3,0,0,249,2,0,0,250,2,0,0,28,3,0,0,11,3,0,0,
    45,3,0,0,62,3,0,0,29,4,0,0,48,4,0,0,35,4,0,0,48,4,0,0,48,4,0,0,48,4,0,0,
    41,4,0,0,80,4,0,0,96,4,0,0,117,4,0,0,142,1,0,0,217,2,0,0,64,4,0,0,150,2,0,0,
    224,3,0,0,36,0,0,0,186,0,0,0,36,1,0,0,3,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inFPP'; Path := Name+'.pas';
    Pool := 35; Procs := 9; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 13; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 216;
    Imports[2].Target := 212;
    Imports[3].Target := 208;
    Imports[4].Target := 206;
    Imports[5].Target := 232;
    Imports[6].Target := 227;
    Imports[7].Target := 233;
  end end;

procedure Run211(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B36, B44, B54, B57, B60, B65, B71, B74, B76, B80, B83, B86, B90, B99, B104, B120, B126, B130, B131, B136, B140, B146, B147, B153, B158, B160, B168, B172, B173, B181, B185;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      36: goto B36;
      44: goto B44;
      54: goto B54;
      57: goto B57;
      60: goto B60;
      65: goto B65;
      71: goto B71;
      74: goto B74;
      76: goto B76;
      80: goto B80;
      83: goto B83;
      86: goto B86;
      90: goto B90;
      99: goto B99;
      104: goto B104;
      120: goto B120;
      126: goto B126;
      130: goto B130;
      131: goto B131;
      136: goto B136;
      140: goto B140;
      146: goto B146;
      147: goto B147;
      153: goto B153;
      158: goto B158;
      160: goto B160;
      168: goto B168;
      172: goto B172;
      173: goto B173;
      181: goto B181;
      185: goto B185;
    else D.Trap('invalid continuation') end;
  B36:
    D.SaveValues();
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(54); goto B54 end end else begin D.Step(44); goto B44 end;
  B44:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(65536) - (v3));
    v5 := Ord(v1 <= v4);
    D.ResultWord(v5);
    begin D.Step(54); goto B54 end;
  B54:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(60); goto B60 end else begin D.Step(57); goto B57 end;
  B57:
    D.Trap('TRAP 72');
    Exit;
  B60:
    D.ResultWord(155);
    PC := 65;
    D.Invoke(D.Target(3),1);
    Exit;
  B65:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(76) shr (v1 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(74); goto B74 end end else begin D.Step(71); goto B71 end;
  B71:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2);
    D.ResultWord(v2);
    begin D.Step(74); goto B74 end;
  B74:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(86); goto B86 end end else begin D.Step(76); goto B76 end;
  B76:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(435);
    begin D.Step(80); goto B80 end;
  B80:
    v1 := D.Argument();
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    if v3=0 then begin D.ResultWord(0); begin D.Step(86); goto B86 end end else begin D.Step(83); goto B83 end;
  B83:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 3);
    D.ResultWord(v2);
    begin D.Step(86); goto B86 end;
  B86:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(99); goto B99 end else begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Cardinal(v1) shl (3 and 31));
    v3 := LongInt(Int64(38) + (v2));
    D.ResultWord(v3);
    PC := 99;
    D.Invoke(D.Target(3),1);
    Exit;
  B99:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 104;
    D.Invoke(D.Target(3),1);
    Exit;
  B104:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (65535);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := SarLongInt(v4,8 and 31);
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := Ord(v6 = 8);
    if v7=0 then begin D.Step(131); goto B131 end else begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(6) + (v1));
    D.ResultWord(v2);
    PC := 126;
    D.Invoke(D.Target(3),1);
    Exit;
  B126:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 130;
    D.Invoke(D.Target(3),2);
    Exit;
  B130:
    D.ReturnFrame();
    Exit;
  B131:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 6);
    if v2=0 then begin D.Step(147); goto B147 end else begin D.Step(136); goto B136 end;
  B136:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(147); goto B147 end else begin D.Step(140); goto B140 end;
  B140:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    D.ResultWord(v3);
    PC := 146;
    D.Invoke(D.Target(3),1);
    Exit;
  B146:
    D.ReturnFrame();
    Exit;
  B147:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 128);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(158); goto B158 end end else begin D.Step(153); goto B153 end;
  B153:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 65408);
    D.ResultWord(v2);
    begin D.Step(158); goto B158 end;
  B158:
    v1 := D.Argument();
    if v1=0 then begin D.Step(173); goto B173 end else begin D.Step(160); goto B160 end;
  B160:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Check(Int64(v3)+64);
    D.ResultWord(v4);
    PC := 168;
    D.Invoke(D.Target(3),1);
    Exit;
  B168:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 172;
    D.Invoke(D.Target(3),1);
    Exit;
  B172:
    D.ReturnFrame();
    Exit;
  B173:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Check(Int64(v3)+128);
    D.ResultWord(v4);
    PC := 181;
    D.Invoke(D.Target(3),1);
    Exit;
  B181:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 185;
    D.Invoke(D.Target(3),2);
    Exit;
  B185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B186, B200, B207, B221, B250, B256, B262, B265, B271, B274, B286, B291;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      186: goto B186;
      200: goto B200;
      207: goto B207;
      221: goto B221;
      250: goto B250;
      256: goto B256;
      262: goto B262;
      265: goto B265;
      271: goto B271;
      274: goto B274;
      286: goto B286;
      291: goto B291;
    else D.Trap('invalid continuation') end;
  B186:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := 3+1;
    v5 := D.Reserve(v4);
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.CopyWords(v5,v3,v4);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 3);
    if v8=0 then begin D.Step(256); goto B256 end else begin D.Step(200); goto B200 end;
  B200:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ResultWord(v3);
    PC := 207;
    D.Invoke(D.Target(7),4);
    Exit;
  B207:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+2)] := v2;
    D.Words[D.Check(D.Frame^+9)] := 0;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(v5) - (1));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := Ord(v6 >= 0);
    if v7=0 then begin D.Step(250); goto B250 end else begin D.Step(221); goto B221 end;
  B221:
    v1 := D.ExternalWord(D.Target(7),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.Words[D.Check(D.Frame^+9)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.ExternalWord(D.Target(7),7);
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    D.Bytes[D.ByteIndex(v1,v5)] := Byte(v8);
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(RorDWord(Cardinal(v10),8 and 31));
    D.Words[D.Check(Int64(v9)+1)] := v11;
    v12 := D.Words[D.Check(D.Frame^+9)];
    v13 := LongInt(Int64(v12) + (1));
    D.Words[D.Check(D.Frame^+9)] := v13;
    v14 := D.Words[D.Check(D.Frame^+10)];
    v15 := Ord(v13 > v14);
    if v15=0 then begin D.Step(221); goto B221 end else begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := 0;
    begin D.Step(256); goto B256 end;
  B256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 8);
    if v3=0 then begin D.Step(265); goto B265 end else begin D.Step(262); goto B262 end;
  B262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(274); goto B274 end else begin D.Step(271); goto B271 end;
  B271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(274); goto B274 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+7);
    v6 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 286;
    D.Invoke(D.Target(4),3);
    Exit;
  B286:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 291;
    D.Enter(6,D.Frame^);
    Exit;
  B291:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B292, B304, B320, B324, B326, B331, B342, B366, B395;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      292: goto B292;
      304: goto B304;
      320: goto B320;
      324: goto B324;
      326: goto B326;
      331: goto B331;
      342: goto B342;
      366: goto B366;
      395: goto B395;
    else D.Trap('invalid continuation') end;
  B292:
    D.Reserve(6);
    v1 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Global(2);
    Dec(D.Words[D.Check(v2)],1);
    D.ResultWord(1);
    PC := 304;
    D.Invoke(D.Target(4),2);
    Exit;
  B304:
    v1 := D.ExternalWord(D.Target(4),5);
    v2 := D.ExternalWord(D.Target(4),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(324); goto B324 end else begin D.Step(320); goto B320 end;
  B320:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(326); goto B326 end;
  B324:
    D.Words[D.Check(D.Frame^+5)] := 1;
    begin D.Step(326); goto B326 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 331;
    D.Invoke(D.Target(5),2);
    Exit;
  B331:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    v4 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 342;
    D.Invoke(D.Target(4),3);
    Exit;
  B342:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(56);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := 155;
    D.Words[D.Check(Int64(v5)+1)] := 221;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 366;
    D.Invoke(D.Target(4),4);
    Exit;
  B366:
    D.Release(3);
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Store(v2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := LongInt(Cardinal(v6) shl (3 and 31));
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+0)] := 155;
    D.Words[D.Check(Int64(v8)+1)] := 138;
    D.RestoreValues(v8);
    D.ResultWord(1);
    PC := 395;
    D.Invoke(D.Target(4),4);
    Exit;
  B395:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B398, B421, B427, B430, B431, B436, B441, B446, B448, B453, B458, B463, B465, B470, B475, B480, B482, B487, B492, B497, B499, B504, B509, B514, B515, B517, B521, B525, B530, B535, B538, B543, B547, B551, B552, B560, B563, B571, B574, B588, B599, B611, B623, B635, B647, B651, B655, B660, B661;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      398: goto B398;
      421: goto B421;
      427: goto B427;
      430: goto B430;
      431: goto B431;
      436: goto B436;
      441: goto B441;
      446: goto B446;
      448: goto B448;
      453: goto B453;
      458: goto B458;
      463: goto B463;
      465: goto B465;
      470: goto B470;
      475: goto B475;
      480: goto B480;
      482: goto B482;
      487: goto B487;
      492: goto B492;
      497: goto B497;
      499: goto B499;
      504: goto B504;
      509: goto B509;
      514: goto B514;
      515: goto B515;
      517: goto B517;
      521: goto B521;
      525: goto B525;
      530: goto B530;
      535: goto B535;
      538: goto B538;
      543: goto B543;
      547: goto B547;
      551: goto B551;
      552: goto B552;
      560: goto B560;
      563: goto B563;
      571: goto B571;
      574: goto B574;
      588: goto B588;
      599: goto B599;
      611: goto B611;
      623: goto B623;
      635: goto B635;
      647: goto B647;
      651: goto B651;
      655: goto B655;
      660: goto B660;
      661: goto B661;
    else D.Trap('invalid continuation') end;
  B398:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Pool()+8;
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := 3+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10 = 1);
    if v11=0 then begin D.Step(525); goto B525 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(517); goto B517 end else begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B430:
    D.ReturnFrame();
    Exit;
  B431:
    D.ResultWord(155);
    PC := 436;
    D.Invoke(D.Target(3),1);
    Exit;
  B436:
    D.ResultWord(222);
    PC := 441;
    D.Invoke(D.Target(3),1);
    Exit;
  B441:
    D.ResultWord(193);
    PC := 446;
    D.Invoke(D.Target(3),1);
    Exit;
  B446:
    begin D.Step(521); goto B521 end;
  B448:
    D.ResultWord(155);
    PC := 453;
    D.Invoke(D.Target(3),1);
    Exit;
  B453:
    D.ResultWord(222);
    PC := 458;
    D.Invoke(D.Target(3),1);
    Exit;
  B458:
    D.ResultWord(201);
    PC := 463;
    D.Invoke(D.Target(3),1);
    Exit;
  B463:
    begin D.Step(521); goto B521 end;
  B465:
    D.ResultWord(155);
    PC := 470;
    D.Invoke(D.Target(3),1);
    Exit;
  B470:
    D.ResultWord(222);
    PC := 475;
    D.Invoke(D.Target(3),1);
    Exit;
  B475:
    D.ResultWord(233);
    PC := 480;
    D.Invoke(D.Target(3),1);
    Exit;
  B480:
    begin D.Step(521); goto B521 end;
  B482:
    D.ResultWord(155);
    PC := 487;
    D.Invoke(D.Target(3),1);
    Exit;
  B487:
    D.ResultWord(222);
    PC := 492;
    D.Invoke(D.Target(3),1);
    Exit;
  B492:
    D.ResultWord(249);
    PC := 497;
    D.Invoke(D.Target(3),1);
    Exit;
  B497:
    begin D.Step(521); goto B521 end;
  B499:
    D.ResultWord(155);
    PC := 504;
    D.Invoke(D.Target(3),1);
    Exit;
  B504:
    D.ResultWord(222);
    PC := 509;
    D.Invoke(D.Target(3),1);
    Exit;
  B509:
    D.ResultWord(217);
    PC := 514;
    D.Invoke(D.Target(3),1);
    Exit;
  B514:
    PC := 515;
    D.Enter(8,D.Frame^);
    Exit;
  B515:
    begin D.Step(521); goto B521 end;
  B517:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B521:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B525:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(552); goto B552 end else begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(538); goto B538 end else begin D.Step(535); goto B535 end;
  B535:
    D.Trap('TRAP 72');
    Exit;
  B538:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 543;
    D.Invoke(D.Target(5),2);
    Exit;
  B543:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 547;
    D.Invoke(D.Target(4),19);
    Exit;
  B547:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 551;
    D.Enter(1,D.Frame^);
    Exit;
  B551:
    D.ReturnFrame();
    Exit;
  B552:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(272) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(563); goto B563 end else begin D.Step(560); goto B560 end;
  B560:
    D.Trap('TRAP 72');
    Exit;
  B563:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(647); goto B647 end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B574:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(217) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Global(2);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(651); goto B651 end;
  B588:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(216) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(651); goto B651 end;
  B599:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(2264) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(651); goto B651 end;
  B611:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(8408) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(651); goto B651 end;
  B623:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(12504) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(651); goto B651 end;
  B635:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 8);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(6360) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(651); goto B651 end;
  B647:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B651:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 655;
    D.Enter(7,D.Frame^);
    Exit;
  B655:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(661); goto B661 end else begin D.Step(660); goto B660 end;
  B660:
    PC := 661;
    D.Enter(8,D.Frame^);
    Exit;
  B661:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B662, B676, B677, B682, B687, B690, B695, B698, B703, B704, B720, B728;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      662: goto B662;
      676: goto B676;
      677: goto B677;
      682: goto B682;
      687: goto B687;
      690: goto B690;
      695: goto B695;
      698: goto B698;
      703: goto B703;
      704: goto B704;
      720: goto B720;
      728: goto B728;
    else D.Trap('invalid continuation') end;
  B662:
    D.Reserve(4);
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
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(677); goto B677 end else begin D.Step(676); goto B676 end;
  B676:
    D.ReturnFrame();
    Exit;
  B677:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(704); goto B704 end else begin D.Step(682); goto B682 end;
  B682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(690); goto B690 end else begin D.Step(687); goto B687 end;
  B687:
    D.Trap('TRAP 72');
    Exit;
  B690:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 695;
    D.Invoke(D.Target(5),2);
    Exit;
  B695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 698;
    D.Enter(4,D.Frame^);
    Exit;
  B698:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 703;
    D.Invoke(D.Target(4),18);
    Exit;
  B703:
    D.ReturnFrame();
    Exit;
  B704:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 8);
    v4 := LongInt(Cardinal(v3) shl (2 and 31));
    v5 := LongInt(Int64(6361) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Check(D.Frame^+6);
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 720;
    D.Enter(7,D.Frame^);
    Exit;
  B720:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(155);
    PC := 728;
    D.Invoke(D.Target(3),1);
    Exit;
  B728:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B729, B752, B758, B761, B762, B767, B772, B777, B779, B784, B789, B794, B796, B801, B806, B811, B813, B818, B823, B828, B830, B835, B840, B845, B846, B848, B852, B856, B861, B866, B869, B874, B878, B882, B883, B890, B893, B901, B904, B918, B929, B941, B953, B965, B977, B981, B985, B990, B991;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      729: goto B729;
      752: goto B752;
      758: goto B758;
      761: goto B761;
      762: goto B762;
      767: goto B767;
      772: goto B772;
      777: goto B777;
      779: goto B779;
      784: goto B784;
      789: goto B789;
      794: goto B794;
      796: goto B796;
      801: goto B801;
      806: goto B806;
      811: goto B811;
      813: goto B813;
      818: goto B818;
      823: goto B823;
      828: goto B828;
      830: goto B830;
      835: goto B835;
      840: goto B840;
      845: goto B845;
      846: goto B846;
      848: goto B848;
      852: goto B852;
      856: goto B856;
      861: goto B861;
      866: goto B866;
      869: goto B869;
      874: goto B874;
      878: goto B878;
      882: goto B882;
      883: goto B883;
      890: goto B890;
      893: goto B893;
      901: goto B901;
      904: goto B904;
      918: goto B918;
      929: goto B929;
      941: goto B941;
      953: goto B953;
      965: goto B965;
      977: goto B977;
      981: goto B981;
      985: goto B985;
      990: goto B990;
      991: goto B991;
    else D.Trap('invalid continuation') end;
  B729:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+14;
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := D.Pool()+20;
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := 3+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v6,v7);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v10 = 1);
    if v11=0 then begin D.Step(856); goto B856 end else begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord((v1>=0) and (v1<=5));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(848); goto B848 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B761:
    D.ReturnFrame();
    Exit;
  B762:
    D.ResultWord(155);
    PC := 767;
    D.Invoke(D.Target(3),1);
    Exit;
  B767:
    D.ResultWord(222);
    PC := 772;
    D.Invoke(D.Target(3),1);
    Exit;
  B772:
    D.ResultWord(193);
    PC := 777;
    D.Invoke(D.Target(3),1);
    Exit;
  B777:
    begin D.Step(852); goto B852 end;
  B779:
    D.ResultWord(155);
    PC := 784;
    D.Invoke(D.Target(3),1);
    Exit;
  B784:
    D.ResultWord(222);
    PC := 789;
    D.Invoke(D.Target(3),1);
    Exit;
  B789:
    D.ResultWord(201);
    PC := 794;
    D.Invoke(D.Target(3),1);
    Exit;
  B794:
    begin D.Step(852); goto B852 end;
  B796:
    D.ResultWord(155);
    PC := 801;
    D.Invoke(D.Target(3),1);
    Exit;
  B801:
    D.ResultWord(222);
    PC := 806;
    D.Invoke(D.Target(3),1);
    Exit;
  B806:
    D.ResultWord(233);
    PC := 811;
    D.Invoke(D.Target(3),1);
    Exit;
  B811:
    begin D.Step(852); goto B852 end;
  B813:
    D.ResultWord(155);
    PC := 818;
    D.Invoke(D.Target(3),1);
    Exit;
  B818:
    D.ResultWord(222);
    PC := 823;
    D.Invoke(D.Target(3),1);
    Exit;
  B823:
    D.ResultWord(249);
    PC := 828;
    D.Invoke(D.Target(3),1);
    Exit;
  B828:
    begin D.Step(852); goto B852 end;
  B830:
    D.ResultWord(155);
    PC := 835;
    D.Invoke(D.Target(3),1);
    Exit;
  B835:
    D.ResultWord(222);
    PC := 840;
    D.Invoke(D.Target(3),1);
    Exit;
  B840:
    D.ResultWord(217);
    PC := 845;
    D.Invoke(D.Target(3),1);
    Exit;
  B845:
    PC := 846;
    D.Enter(8,D.Frame^);
    Exit;
  B846:
    begin D.Step(852); goto B852 end;
  B848:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B852:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B856:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(883); goto B883 end else begin D.Step(861); goto B861 end;
  B861:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(869); goto B869 end else begin D.Step(866); goto B866 end;
  B866:
    D.Trap('TRAP 72');
    Exit;
  B869:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 874;
    D.Invoke(D.Target(5),2);
    Exit;
  B874:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 878;
    D.Invoke(D.Target(4),19);
    Exit;
  B878:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 882;
    D.Enter(2,D.Frame^);
    Exit;
  B882:
    D.ReturnFrame();
    Exit;
  B883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(20) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(893); goto B893 end else begin D.Step(890); goto B890 end;
  B890:
    D.Trap('TRAP 72');
    Exit;
  B893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(977); goto B977 end else begin D.Step(901); goto B901 end;
  B901:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B904:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(219) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Global(2);
    Inc(D.Words[D.Check(v5)],1);
    begin D.Step(981); goto B981 end;
  B918:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(218) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(981); goto B981 end;
  B929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(2266) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(981); goto B981 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(8410) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(981); goto B981 end;
  B953:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(12506) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(981); goto B981 end;
  B965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    v4 := LongInt(Int64(6362) + (v3));
    D.Words[D.Check(D.Frame^+9)] := v4;
    begin D.Step(981); goto B981 end;
  B977:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B981:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 985;
    D.Enter(7,D.Frame^);
    Exit;
  B985:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(991); goto B991 end else begin D.Step(990); goto B990 end;
  B990:
    PC := 991;
    D.Enter(8,D.Frame^);
    Exit;
  B991:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B992, B1010, B1011, B1016, B1023, B1026, B1031, B1034, B1039, B1040, B1050, B1053, B1059, B1065, B1071, B1072, B1075, B1079, B1087;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      992: goto B992;
      1010: goto B1010;
      1011: goto B1011;
      1016: goto B1016;
      1023: goto B1023;
      1026: goto B1026;
      1031: goto B1031;
      1034: goto B1034;
      1039: goto B1039;
      1040: goto B1040;
      1050: goto B1050;
      1053: goto B1053;
      1059: goto B1059;
      1065: goto B1065;
      1071: goto B1071;
      1072: goto B1072;
      1075: goto B1075;
      1079: goto B1079;
      1087: goto B1087;
    else D.Trap('invalid continuation') end;
  B992:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+26;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := 3+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v4,v5);
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+0)];
    v9 := Ord(v8 = 1);
    if v9=0 then begin D.Step(1011); goto B1011 end else begin D.Step(1010); goto B1010 end;
  B1010:
    D.ReturnFrame();
    Exit;
  B1011:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1016); goto B1016 end;
  B1016:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(20) shr (v1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1023); goto B1023 end;
  B1023:
    D.Trap('TRAP 72');
    Exit;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1031;
    D.Invoke(D.Target(5),2);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1034;
    D.Enter(5,D.Frame^);
    Exit;
  B1034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1039;
    D.Invoke(D.Target(4),18);
    Exit;
  B1039:
    D.ReturnFrame();
    Exit;
  B1040:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (2));
    v4 := Ord((v3>=0) and (v3<=6));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1071); goto B1071 end else begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1053:
    D.Words[D.Check(D.Frame^+7)] := 6367;
    begin D.Step(1075); goto B1075 end;
  B1059:
    D.Words[D.Check(D.Frame^+7)] := 6363;
    begin D.Step(1075); goto B1075 end;
  B1065:
    D.Words[D.Check(D.Frame^+7)] := 14559;
    begin D.Step(1075); goto B1075 end;
  B1071:
    v1 := D.Argument();
    begin D.Step(1072); goto B1072 end;
  B1072:
    D.Trap('TRAP 69');
    Exit;
  B1075:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1079;
    D.Enter(7,D.Frame^);
    Exit;
  B1079:
    v1 := D.Global(2);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(155);
    PC := 1087;
    D.Invoke(D.Target(3),1);
    Exit;
  B1087:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1088, B1101, B1104, B1109, B1114, B1119, B1120, B1125, B1130, B1135, B1136, B1140;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1088: goto B1088;
      1101: goto B1101;
      1104: goto B1104;
      1109: goto B1109;
      1114: goto B1114;
      1119: goto B1119;
      1120: goto B1120;
      1125: goto B1125;
      1130: goto B1130;
      1135: goto B1135;
      1136: goto B1136;
      1140: goto B1140;
    else D.Trap('invalid continuation') end;
  B1088:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+33;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=1));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1136); goto B1136 end else begin D.Step(1101); goto B1101 end;
  B1101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1104:
    D.ResultWord(155);
    PC := 1109;
    D.Invoke(D.Target(3),1);
    Exit;
  B1109:
    D.ResultWord(217);
    PC := 1114;
    D.Invoke(D.Target(3),1);
    Exit;
  B1114:
    D.ResultWord(225);
    PC := 1119;
    D.Invoke(D.Target(3),1);
    Exit;
  B1119:
    D.ReturnFrame();
    Exit;
  B1120:
    D.ResultWord(155);
    PC := 1125;
    D.Invoke(D.Target(3),1);
    Exit;
  B1125:
    D.ResultWord(217);
    PC := 1130;
    D.Invoke(D.Target(3),1);
    Exit;
  B1130:
    D.ResultWord(224);
    PC := 1135;
    D.Invoke(D.Target(3),1);
    Exit;
  B1135:
    D.ReturnFrame();
    Exit;
  B1136:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B1140:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1141;
  var v1: LongInt;
  begin
    case PC of
      1141: goto B1141;
    else D.Trap('invalid continuation') end;
  B1141:
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    36..185: Routine6;
    186..291: Routine7;
    292..395: Routine8;
    398..661: Routine1;
    662..728: Routine4;
    729..991: Routine2;
    992..1087: Routine5;
    1088..1140: Routine3;
    1141..1141: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
