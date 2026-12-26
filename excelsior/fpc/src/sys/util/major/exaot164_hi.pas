unit ExAot164_hi;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from major/hi.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init164(var Image: TCodeModule);
procedure Run164(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init164(var Image: TCodeModule);
  const DataBytes: array[0..371] of Byte = (
    104,105,0,0,37,45,49,54,46,49,54,115,124,32,0,0,37,115,32,37,37,115,92,110,0,0,0,0,37,45,49,54,
    115,124,32,0,32,32,32,0,92,110,0,0,37,45,49,54,115,124,32,0,32,32,32,0,37,115,32,37,115,32,60,45,
    32,0,0,0,92,110,0,0,66,69,71,73,78,0,0,0,58,37,100,46,37,100,0,0,91,37,36,52,35,104,93,0,
    92,110,37,45,49,54,115,124,32,0,0,0,32,32,0,0,37,115,32,60,45,32,0,0,92,110,0,0,32,34,37,37,
    115,34,0,0,37,115,92,110,0,0,0,0,85,4,0,0,91,4,0,0,102,4,0,0,35,110,111,32,109,101,109,111,
    114,121,0,0,35,110,111,32,109,101,109,111,114,121,0,0,110,111,32,115,117,99,104,32,116,97,115,107,32,37,100,92,
    110,0,0,0,105,108,108,101,103,97,108,32,115,116,97,116,101,92,110,0,32,32,32,34,104,105,34,32,32,32,104,105,
    115,116,111,114,121,32,117,116,105,108,105,116,121,32,112,114,111,103,114,97,109,32,32,32,32,40,99,41,32,75,82,79,
    78,79,83,92,110,117,115,97,103,101,58,92,110,32,32,32,32,104,105,32,91,116,97,115,107,95,110,111,93,32,91,45,
    104,93,92,110,0,0,0,0,72,73,83,84,79,82,89,0,78,111,32,104,105,115,116,111,114,121,0,0,90,5,0,0,
    48,0,0,0,151,0,0,0,218,0,0,0,71,3,0,0,100,3,0,0,219,3,0,0,69,4,0,0,103,4,0,0,
    115,4,0,0,5,5,0,0,78,5,0,0,2,0,0,0,0,1,0,0);

  begin with Image do begin
    Name := 'hi'; Path := Name+'.pas';
    Pool := 79; Procs := 12; Code := Procs;
    Multi := 1; Extra := 256;
    Globals := 25; SetLength(Imports,13);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 6;
    Imports[1].Target := 73;
    Imports[2].Target := 38;
    Imports[3].Target := 46;
    Imports[4].Target := 36;
    Imports[5].Target := 41;
    Imports[6].Target := 34;
    Imports[7].Target := 39;
    Imports[8].Target := 59;
    Imports[9].Target := 42;
    Imports[10].Target := 45;
    Imports[11].Target := 53;
    Imports[12].Target := 24;
  end end;

procedure Run164(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B48, B58, B59, B64, B74, B79, B90, B92, B97, B104, B114, B132, B143, B150;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      48: goto B48;
      58: goto B58;
      59: goto B59;
      64: goto B64;
      74: goto B74;
      79: goto B79;
      90: goto B90;
      92: goto B92;
      97: goto B97;
      104: goto B104;
      114: goto B114;
      132: goto B132;
      143: goto B143;
      150: goto B150;
    else D.Trap('invalid continuation') end;
  B48:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 58;
    D.Invoke(D.Target(7),1);
    Exit;
  B58:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    begin D.Step(59); goto B59 end;
  B59:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(79); goto B79 end else begin D.Step(64); goto B64 end;
  B64:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 32);
    if v5=0 then begin D.Step(79); goto B79 end else begin D.Step(74); goto B74 end;
  B74:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(59); goto B59 end;
  B79:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) + (v2));
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(92); goto B92 end else begin D.Step(90); goto B90 end;
  B90:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(D.Frame^+11)] := v1;
    begin D.Step(92); goto B92 end;
  B92:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(132); goto B132 end else begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(132); goto B132 end else begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 <> 32);
    if v5=0 then begin D.Step(132); goto B132 end else begin D.Step(114); goto B114 end;
  B114:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v5<0) or (v5>v6) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v4,v5)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v9)],1);
    begin D.Step(92); goto B92 end;
  B132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4 > 0);
    if v5=0 then begin D.Step(150); goto B150 end else begin D.Step(143); goto B143 end;
  B143:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 150;
    D.Invoke(D.Target(7),7);
    Exit;
  B150:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B151, B162, B167, B177, B189, B195, B199, B201, B208, B217;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      151: goto B151;
      162: goto B162;
      167: goto B167;
      177: goto B177;
      189: goto B189;
      195: goto B195;
      199: goto B199;
      201: goto B201;
      208: goto B208;
      217: goto B217;
    else D.Trap('invalid continuation') end;
  B151:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(1023);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 162;
    D.Enter(1,D.Frame^);
    Exit;
  B162:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 167;
    D.Invoke(D.Target(7),1);
    Exit;
  B167:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(217); goto B217 end else begin D.Step(177); goto B177 end;
  B177:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := Ord(v4 <= 31);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(199); goto B199 end end else begin D.Step(189); goto B189 end;
  B189:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 127);
    if v2=0 then begin D.Step(208); goto B208 end else begin D.Step(195); goto B195 end;
  B195:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 159);
    D.ResultWord(v2);
    begin D.Step(199); goto B199 end;
  B199:
    v1 := D.Argument();
    if v1=0 then begin D.Step(208); goto B208 end else begin D.Step(201); goto B201 end;
  B201:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 208;
    D.Invoke(D.Target(7),7);
    Exit;
  B208:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(177); goto B177 end else begin D.Step(217); goto B217 end;
  B217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B218, B237, B241, B247, B252, B263, B265, B269, B271, B292, B309, B315, B336, B352, B357, B361, B369, B373, B376, B380, B389, B397, B408, B418, B432, B446, B454, B459, B473, B477, B487, B492, B496, B504, B508, B512, B516, B524, B532, B544, B552, B560, B583, B587, B592, B595, B610, B613, B626, B636, B638, B654, B659, B670, B684, B689, B719, B723, B750, B752, B761, B771, B785, B799, B803, B815, B820, B830, B834;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      218: goto B218;
      237: goto B237;
      241: goto B241;
      247: goto B247;
      252: goto B252;
      263: goto B263;
      265: goto B265;
      269: goto B269;
      271: goto B271;
      292: goto B292;
      309: goto B309;
      315: goto B315;
      336: goto B336;
      352: goto B352;
      357: goto B357;
      361: goto B361;
      369: goto B369;
      373: goto B373;
      376: goto B376;
      380: goto B380;
      389: goto B389;
      397: goto B397;
      408: goto B408;
      418: goto B418;
      432: goto B432;
      446: goto B446;
      454: goto B454;
      459: goto B459;
      473: goto B473;
      477: goto B477;
      487: goto B487;
      492: goto B492;
      496: goto B496;
      504: goto B504;
      508: goto B508;
      512: goto B512;
      516: goto B516;
      524: goto B524;
      532: goto B532;
      544: goto B544;
      552: goto B552;
      560: goto B560;
      583: goto B583;
      587: goto B587;
      592: goto B592;
      595: goto B595;
      610: goto B610;
      613: goto B613;
      626: goto B626;
      636: goto B636;
      638: goto B638;
      654: goto B654;
      659: goto B659;
      670: goto B670;
      684: goto B684;
      689: goto B689;
      719: goto B719;
      723: goto B723;
      750: goto B750;
      752: goto B752;
      761: goto B761;
      771: goto B771;
      785: goto B785;
      799: goto B799;
      803: goto B803;
      815: goto B815;
      820: goto B820;
      830: goto B830;
      834: goto B834;
    else D.Trap('invalid continuation') end;
  B218:
    D.Reserve(15);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+12)] := v4;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    begin D.Step(237); goto B237 end;
  B237:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 241;
    D.Enter(2,D.Frame^);
    Exit;
  B241:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 247;
    D.Invoke(D.Target(7),1);
    Exit;
  B247:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(263); goto B263 end end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v3)];
    v5 := Ord(v4 = 58);
    D.ResultWord(v5);
    begin D.Step(263); goto B263 end;
  B263:
    v1 := D.Argument();
    if v1=0 then begin D.Step(237); goto B237 end else begin D.Step(265); goto B265 end;
  B265:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(271); goto B271 end else begin D.Step(269); goto B269 end;
  B269:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B271:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    v4 := D.Pool()+1;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Store(v6);
    D.ResultWord(v4);
    D.ResultWord(10);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 292;
    D.Invoke(D.Target(8),12);
    Exit;
  B292:
    D.Release(1);
    D.Words[D.Check(D.Frame^+7)] := 18;
    v1 := D.ExternalAddress(D.Target(1),5);
    v2 := D.Check(D.Frame^+15);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(1);
    PC := 309;
    D.Invoke(D.Target(1),3);
    Exit;
  B309:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(492); goto B492 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Pool()+4;
    v3 := D.Reserve(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(8);
    D.SaveValues();
    D.Store(v3);
    v4 := D.Take();
    v5 := D.ExternalWord(D.Target(1),4);
    D.Words[D.Check(Int64(v4)+0)] := v5;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 336;
    D.Invoke(D.Target(8),13);
    Exit;
  B336:
    D.Release(1);
    v1 := D.Pool()+7;
    v2 := D.Reserve(0);
    v3 := D.Pool()+9;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 352;
    D.Invoke(D.Target(8),12);
    Exit;
  B352:
    D.Release(1);
    D.Words[D.Check(D.Frame^+7)] := 18;
    begin D.Step(357); goto B357 end;
  B357:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 361;
    D.Enter(2,D.Frame^);
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 123);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(373); goto B373 end end else begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(373); goto B373 end;
  B373:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(477); goto B477 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 380;
    D.Enter(2,D.Frame^);
    Exit;
  B380:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 389;
    D.Invoke(D.Target(7),1);
    Exit;
  B389:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 397;
    D.Invoke(D.Target(7),1);
    Exit;
  B397:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Argument();
    Inc(D.Words[D.Check(v6)],v5);
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := Ord(v7 >= 78);
    if v8=0 then begin D.Step(459); goto B459 end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.Pool()+10;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 418;
    D.Invoke(D.Target(8),12);
    Exit;
  B418:
    v1 := D.Pool()+11;
    v2 := D.Reserve(0);
    v3 := D.Pool()+13;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 432;
    D.Invoke(D.Target(8),12);
    Exit;
  B432:
    D.Release(1);
    D.Words[D.Check(D.Frame^+7)] := 18;
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 446;
    D.Invoke(D.Target(7),1);
    Exit;
  B446:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 454;
    D.Invoke(D.Target(7),1);
    Exit;
  B454:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := LongInt(Int64(v4) + (4));
    v6 := D.Argument();
    Inc(D.Words[D.Check(v6)],v5);
    begin D.Step(459); goto B459 end;
  B459:
    v1 := D.Pool()+14;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 473;
    D.Invoke(D.Target(8),12);
    Exit;
  B473:
    D.Release(2);
    begin D.Step(357); goto B357 end;
  B477:
    v1 := D.Pool()+17;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 487;
    D.Invoke(D.Target(8),12);
    Exit;
  B487:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  B492:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 496;
    D.Enter(2,D.Frame^);
    Exit;
  B496:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 123);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(508); goto B508 end end else begin D.Step(504); goto B504 end;
  B504:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(508); goto B508 end;
  B508:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(820); goto B820 end else begin D.Step(512); goto B512 end;
  B512:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 516;
    D.Enter(2,D.Frame^);
    Exit;
  B516:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 91);
    if v3=0 then begin D.Step(592); goto B592 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 532;
    D.Invoke(D.Target(7),1);
    Exit;
  B532:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Argument();
    v5 := D.Bytes[D.ByteIndex(v4,v3)];
    v6 := Ord(v5 = 93);
    if v6=0 then begin D.Step(592); goto B592 end else begin D.Step(544); goto B544 end;
  B544:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 552;
    D.Invoke(D.Target(7),7);
    Exit;
  B552:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 560;
    D.Invoke(D.Target(7),1);
    Exit;
  B560:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(0);
    D.Words[D.Check(D.Frame^+17)] := 0;
    v5 := D.Check(D.Frame^+8);
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := D.Check(D.Frame^+17);
    v8 := D.Check(D.Frame^+14);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 583;
    D.Invoke(D.Target(7),15);
    Exit;
  B583:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(595); goto B595 end else begin D.Step(587); goto B587 end;
  B587:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(595); goto B595 end;
  B592:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(595); goto B595 end;
  B595:
    D.Words[D.Check(D.Frame^+17)] := 0;
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Check(D.Frame^+17);
    v4 := D.Check(D.Frame^+14);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(31);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 610;
    D.Invoke(D.Target(7),15);
    Exit;
  B610:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(752); goto B752 end else begin D.Step(613); goto B613 end;
  B613:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.Words[D.Check(D.Frame^+16)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := Ord(v7=0);
    if v8=0 then begin D.Step(638); goto B638 end else begin D.Step(626); goto B626 end;
  B626:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 636;
    D.Invoke(D.Target(7),3);
    Exit;
  B636:
    begin D.Step(654); goto B654 end;
  B638:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(Int64(v1)+12)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    if v4=$7FFFFF80 then D.Trap('NIL');
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(31);
    PC := 654;
    D.Invoke(D.Target(1),7);
    Exit;
  B654:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(752); goto B752 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := -(1);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+16)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(684); goto B684 end else begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+6)];
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Check(D.Frame^+5);
    v6 := D.Check(D.Frame^+13);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 684;
    D.Invoke(D.Target(1),6);
    Exit;
  B684:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(723); goto B723 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+20;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.RestoreValues(v5);
    D.ResultWord(1);
    PC := 719;
    D.Invoke(D.Target(7),5);
    Exit;
  B719:
    D.Release(4);
    begin D.Step(752); goto B752 end;
  B723:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+18)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+22;
    D.ResultWord(v4);
    D.ResultWord(7);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 750;
    D.Invoke(D.Target(7),5);
    Exit;
  B750:
    D.Release(3);
    begin D.Step(752); goto B752 end;
  B752:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 761;
    D.Invoke(D.Target(7),1);
    Exit;
  B761:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Argument();
    Inc(D.Words[D.Check(v4)],v3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord(v5 >= 77);
    if v6=0 then begin D.Step(803); goto B803 end else begin D.Step(771); goto B771 end;
  B771:
    v1 := D.Pool()+24;
    v2 := D.Reserve(0);
    v3 := D.Pool()+27;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 785;
    D.Invoke(D.Target(8),12);
    Exit;
  B785:
    D.Release(1);
    D.Words[D.Check(D.Frame^+7)] := 18;
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 799;
    D.Invoke(D.Target(7),1);
    Exit;
  B799:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (3));
    v4 := D.Argument();
    Inc(D.Words[D.Check(v4)],v3);
    begin D.Step(803); goto B803 end;
  B803:
    v1 := D.Pool()+28;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 815;
    D.Invoke(D.Target(8),12);
    Exit;
  B815:
    D.Release(1);
    begin D.Step(492); goto B492 end;
  B820:
    v1 := D.Pool()+30;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 830;
    D.Invoke(D.Target(8),12);
    Exit;
  B830:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 834;
    D.Invoke(D.Target(1),5);
    Exit;
  B834:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B839, B856, B867;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      839: goto B839;
      856: goto B856;
      867: goto B867;
    else D.Trap('invalid continuation') end;
  B839:
    D.SaveValues();
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^-1)];
    v5 := D.Words[D.Check(D.Frame^-2)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 856;
    D.Invoke(D.Target(7),9);
    Exit;
  B856:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(D.Frame^-2)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 867;
    D.Invoke(D.Target(7),7);
    Exit;
  B867:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B868, B881, B884, B892, B900, B902, B906, B907, B915, B923, B931, B933, B940, B941, B952, B956, B957, B976, B986;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      868: goto B868;
      881: goto B881;
      884: goto B884;
      892: goto B892;
      900: goto B900;
      902: goto B902;
      906: goto B906;
      907: goto B907;
      915: goto B915;
      923: goto B923;
      931: goto B931;
      933: goto B933;
      940: goto B940;
      941: goto B941;
      952: goto B952;
      956: goto B956;
      957: goto B957;
      976: goto B976;
      986: goto B986;
    else D.Trap('invalid continuation') end;
  B868:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 881;
    D.Invoke(D.Target(7),1);
    Exit;
  B881:
    v1 := D.Argument();
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(900); goto B900 end end else begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 93);
    D.ResultWord(v5);
    begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Argument();
    if v1=0 then begin D.Step(884); goto B884 end else begin D.Step(902); goto B902 end;
  B902:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(907); goto B907 end else begin D.Step(906); goto B906 end;
  B906:
    D.ReturnFrame();
    Exit;
  B907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(0);
    begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(931); goto B931 end end else begin D.Step(923); goto B923 end;
  B923:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := Ord(v4 = 91);
    D.ResultWord(v5);
    begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Argument();
    if v1=0 then begin D.Step(915); goto B915 end else begin D.Step(933); goto B933 end;
  B933:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(941); goto B941 end else begin D.Step(940); goto B940 end;
  B940:
    D.ReturnFrame();
    Exit;
  B941:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(D.Frame^+6);
    v5 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 952;
    D.Invoke(D.Target(7),15);
    Exit;
  B952:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(957); goto B957 end else begin D.Step(956); goto B956 end;
  B956:
    D.ReturnFrame();
    Exit;
  B957:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Pool()+31;
    v5 := -(1);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(6);
    D.ResultWord(2147483520);
    D.ResultWord(v5);
    PC := 976;
    D.Invoke(D.Target(11),6);
    Exit;
  B976:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(63);
    PC := 986;
    D.Invoke(D.Target(7),2);
    Exit;
  B986:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B987, B997, B1006, B1010, B1022, B1027, B1042, B1048, B1060, B1071, B1080, B1089, B1090, B1092;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      987: goto B987;
      997: goto B997;
      1006: goto B1006;
      1010: goto B1010;
      1022: goto B1022;
      1027: goto B1027;
      1042: goto B1042;
      1048: goto B1048;
      1060: goto B1060;
      1071: goto B1071;
      1080: goto B1080;
      1089: goto B1089;
      1090: goto B1090;
      1092: goto B1092;
    else D.Trap('invalid continuation') end;
  B987:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+7)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(997); goto B997 end;
  B997:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(1023);
    PC := 1006;
    D.Invoke(D.Target(7),1);
    Exit;
  B1006:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 < v2);
    if v4=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    v4 := Ord(v3 <> 35);
    if v4=0 then begin D.Step(1027); goto B1027 end else begin D.Step(1022); goto B1022 end;
  B1022:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(997); goto B997 end;
  B1027:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 1023;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(255);
    PC := 1042;
    D.Enter(4,D.Frame^);
    Exit;
  B1042:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 1048;
    D.Enter(5,D.Frame^);
    Exit;
  B1048:
    v1 := D.Pool()+33;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1060;
    D.Invoke(D.Target(8),12);
    Exit;
  B1060:
    D.Release(1);
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    D.ResultWord(0);
    D.ResultWord(1);
    PC := 1071;
    D.Invoke(D.Target(7),7);
    Exit;
  B1071:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v2);
    D.ResultWord(1023);
    PC := 1080;
    D.Invoke(D.Target(7),1);
    Exit;
  B1080:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>1023) then D.Trap('range');
    v4 := D.Argument();
    D.Bytes[D.ByteIndex(v4,v3)] := Byte(0);
    begin D.Step(1089); goto B1089 end;
  B1089:
    PC := 1090;
    D.Enter(3,D.Frame^);
    Exit;
  B1090:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1089); goto B1089 end else begin D.Step(1092); goto B1092 end;
  B1092:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B1093, B1106, B1109, B1113, B1114, B1115, B1122, B1126;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1093: goto B1093;
      1106: goto B1106;
      1109: goto B1109;
      1113: goto B1113;
      1114: goto B1114;
      1115: goto B1115;
      1122: goto B1122;
      1126: goto B1126;
    else D.Trap('invalid continuation') end;
  B1093:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+35;
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=2));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1114); goto B1114 end else begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1109:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1113;
    D.Invoke(D.Target(6),3);
    Exit;
  B1113:
    D.ReturnFrame();
    Exit;
  B1114:
    v1 := D.Argument();
    begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.Words[D.Global(3)];
    v2 := D.Token(0,7);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1126); goto B1126 end else begin D.Step(1122); goto B1122 end;
  B1122:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1126;
    D.IndirectCall();
    Exit;
  B1126:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1127, B1134, B1138;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1127: goto B1127;
      1134: goto B1134;
      1138: goto B1138;
    else D.Trap('invalid continuation') end;
  B1127:
    v1 := D.Words[D.Global(3)];
    v2 := D.Token(0,7);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1138); goto B1138 end else begin D.Step(1134); goto B1134 end;
  B1134:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 1138;
    D.Invoke(D.Target(13),10);
    Exit;
  B1138:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1139, B1154, B1158, B1168, B1172, B1183, B1189, B1193, B1206, B1210, B1212, B1217, B1219, B1226, B1238, B1244, B1264, B1270, B1280, B1284;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1139: goto B1139;
      1154: goto B1154;
      1158: goto B1158;
      1168: goto B1168;
      1172: goto B1172;
      1183: goto B1183;
      1189: goto B1189;
      1193: goto B1193;
      1206: goto B1206;
      1210: goto B1210;
      1212: goto B1212;
      1217: goto B1217;
      1219: goto B1219;
      1226: goto B1226;
      1238: goto B1238;
      1244: goto B1244;
      1264: goto B1264;
      1270: goto B1270;
      1280: goto B1280;
      1284: goto B1284;
    else D.Trap('invalid continuation') end;
  B1139:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Global(4);
    v3 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1154;
    D.Invoke(D.Target(6),1);
    Exit;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1172); goto B1172 end else begin D.Step(1158); goto B1158 end;
  B1158:
    v1 := D.Pool()+38;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1168;
    D.Invoke(D.Target(8),12);
    Exit;
  B1168:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1172:
    v1 := D.ExternalWord(D.Target(10),1);
    v2 := D.Check(Int64(v1)+25);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 1183;
    D.Invoke(D.Target(10),1);
    Exit;
  B1183:
    v1 := D.ExternalWord(D.Target(10),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1193); goto B1193 end else begin D.Step(1189); goto B1189 end;
  B1189:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(1212); goto B1212 end;
  B1193:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Check(D.Frame^+5);
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1206;
    D.Invoke(D.Target(7),15);
    Exit;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1212); goto B1212 end else begin D.Step(1210); goto B1210 end;
  B1210:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(1212); goto B1212 end;
  B1212:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 2);
    if v2=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1217); goto B1217 end;
  B1217:
    D.Words[D.Check(D.Frame^+6)] := 2;
    begin D.Step(1219); goto B1219 end;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Cardinal(v1) shl (8 and 31));
    D.Words[D.Check(D.Frame^+6)] := v2;
    PC := 1226;
    D.Invoke(D.Target(13),21);
    Exit;
  B1226:
    v1 := D.ExternalWord(D.Target(13),4);
    if v1=$7FFFFF80 then D.Trap('NIL');
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Global(3)] := v2;
    v3 := D.Token(0,8);
    D.ResultWord(v3);
    PC := 1238;
    D.Invoke(D.Target(10),6);
    Exit;
  B1238:
    v1 := D.Token(0,7);
    D.ResultWord(v1);
    PC := 1244;
    D.Invoke(D.Target(13),10);
    Exit;
  B1244:
    v1 := D.Reserve(2);
    v2 := D.Global(5);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Token(0,6);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Global(4)];
    v6 := D.Check(D.Frame^+4);
    v7 := -(1);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(2147483520);
    D.ResultWord(v7);
    PC := 1264;
    D.Invoke(D.Target(12),2);
    Exit;
  B1264:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1284); goto B1284 end else begin D.Step(1270); goto B1270 end;
  B1270:
    v1 := D.Pool()+41;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1280;
    D.Invoke(D.Target(8),12);
    Exit;
  B1280:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1284:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1285, B1299, B1305, B1318, B1323, B1333, B1339, B1349, B1352, B1357;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1285: goto B1285;
      1299: goto B1299;
      1305: goto B1305;
      1318: goto B1318;
      1323: goto B1323;
      1333: goto B1333;
      1339: goto B1339;
      1349: goto B1349;
      1352: goto B1352;
      1357: goto B1357;
    else D.Trap('invalid continuation') end;
  B1285:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Check(D.Frame^+5);
    v3 := D.ExternalWord(D.Target(4),7);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1299;
    D.Invoke(D.Target(4),5);
    Exit;
  B1299:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1323); goto B1323 end else begin D.Step(1305); goto B1305 end;
  B1305:
    v1 := D.Pool()+44;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1318;
    D.Invoke(D.Target(8),12);
    Exit;
  B1318:
    D.Release(1);
    D.Finished^ := True;
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(1023);
    PC := 1333;
    D.Invoke(D.Target(4),16);
    Exit;
  B1333:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1352); goto B1352 end else begin D.Step(1339); goto B1339 end;
  B1339:
    v1 := D.Pool()+49;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1349;
    D.Invoke(D.Target(8),12);
    Exit;
  B1349:
    D.Finished^ := True;
    Exit;
  B1352:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    PC := 1357;
    D.Invoke(D.Target(4),6);
    Exit;
  B1357:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1358, B1369;
  var v1, v2: LongInt;
  begin
    case PC of
      1358: goto B1358;
      1369: goto B1369;
    else D.Trap('invalid continuation') end;
  B1358:
    v1 := D.Pool()+53;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1369;
    D.Invoke(D.Target(8),12);
    Exit;
  B1369:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1370, B1386, B1388, B1389, B1392, B1399, B1408, B1413, B1422, B1424, B1434, B1437, B1439, B1466, B1469, B1471, B1473, B1474, B1477, B1478, B1482, B1488, B1494, B1497, B1501;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1370: goto B1370;
      1386: goto B1386;
      1388: goto B1388;
      1389: goto B1389;
      1392: goto B1392;
      1399: goto B1399;
      1408: goto B1408;
      1413: goto B1413;
      1422: goto B1422;
      1424: goto B1424;
      1434: goto B1434;
      1437: goto B1437;
      1439: goto B1439;
      1466: goto B1466;
      1469: goto B1469;
      1471: goto B1471;
      1473: goto B1473;
      1474: goto B1474;
      1477: goto B1477;
      1478: goto B1478;
      1482: goto B1482;
      1488: goto B1488;
      1494: goto B1494;
      1497: goto B1497;
      1501: goto B1501;
    else D.Trap('invalid continuation') end;
  B1370:
    D.Words[D.Global(4)] := 2147483520;
    D.Words[D.Global(5)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(10)] := v1;
    D.ResultWord(45);
    D.ResultWord(104);
    PC := 1386;
    D.Invoke(D.Target(3),3);
    Exit;
  B1386:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1392); goto B1392 end else begin D.Step(1388); goto B1388 end;
  B1388:
    PC := 1389;
    D.Enter(11,D.Frame^);
    Exit;
  B1389:
    D.Finished^ := True;
    Exit;
  B1392:
    v1 := D.ExternalWord(D.Target(3),3);
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1439); goto B1439 end else begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Pool()+74;
    v2 := D.Global(9);
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    PC := 1408;
    D.Invoke(D.Target(10),1);
    Exit;
  B1408:
    v1 := D.ExternalWord(D.Target(10),3);
    if v1=0 then begin D.Step(1424); goto B1424 end else begin D.Step(1413); goto B1413 end;
  B1413:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(1023);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1422;
    D.Invoke(D.Target(7),3);
    Exit;
  B1422:
    begin D.Step(1477); goto B1477 end;
  B1424:
    v1 := D.Pool()+76;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1434;
    D.Invoke(D.Target(8),12);
    Exit;
  B1434:
    D.Finished^ := True;
    Exit;
  B1437:
    begin D.Step(1477); goto B1477 end;
  B1439:
    D.Words[D.Global(8)] := 0;
    v1 := D.Global(7);
    v2 := D.ExternalWord(D.Target(3),2);
    if v2=$7FFFFF80 then D.Trap('NIL');
    v3 := D.ExternalWord(D.Target(3),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    v8 := D.Global(8);
    v9 := D.Global(6);
    D.ResultWord(v1);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1466;
    D.Invoke(D.Target(7),15);
    Exit;
  B1466:
    v1 := D.Words[D.Global(6)];
    if v1=0 then begin D.Step(1473); goto B1473 end else begin D.Step(1469); goto B1469 end;
  B1469:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 1471;
    D.Enter(10,D.Frame^);
    Exit;
  B1471:
    begin D.Step(1477); goto B1477 end;
  B1473:
    PC := 1474;
    D.Enter(11,D.Frame^);
    Exit;
  B1474:
    D.Finished^ := True;
    Exit;
  B1477:
    PC := 1478;
    D.Enter(9,D.Frame^);
    Exit;
  B1478:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 1482;
    D.Invoke(D.Target(6),4);
    Exit;
  B1482:
    v1 := D.Words[D.Global(5)];
    v2 := D.Global(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1488;
    D.Invoke(D.Target(12),7);
    Exit;
  B1488:
    v1 := D.Words[D.Global(7)];
    v2 := Ord(v1 <> 71);
    if v2=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1494); goto B1494 end;
  B1494:
    v1 := D.Words[D.Global(7)];
    if v1=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B1501:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..150: Routine1;
    151..217: Routine2;
    218..834: Routine3;
    839..867: Routine4;
    868..986: Routine5;
    987..1092: Routine6;
    1093..1126: Routine7;
    1127..1138: Routine8;
    1139..1284: Routine9;
    1285..1357: Routine10;
    1358..1369: Routine11;
    1370..1501: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
