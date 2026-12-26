unit ExAot792_Chain;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from pwb/Chain.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init792(var Image: TCodeModule);
procedure Run792(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init792(var Image: TCodeModule);
  const DataBytes: array[0..703] of Byte = (
    67,104,97,105,110,0,0,0,37,115,0,0,32,32,42,42,42,42,42,32,76,105,110,101,32,37,51,100,32,37,50,100,
    46,32,37,115,92,110,0,0,37,115,92,110,0,0,0,0,69,114,114,111,114,32,114,101,97,100,105,110,103,32,99,111,
    109,109,97,110,100,32,102,105,108,101,58,32,32,37,37,115,92,110,0,0,69,114,114,111,114,32,105,110,32,112,119,98,
    87,111,114,108,100,58,32,32,37,37,115,92,110,0,0,0,37,115,0,0,37,52,100,92,114,0,0,0,78,101,115,116,
    105,110,103,32,109,97,99,114,111,46,0,0,78,101,115,116,105,110,103,32,109,97,99,114,111,46,0,0,85,110,107,110,
    111,119,110,32,99,104,97,114,46,0,0,0,83,2,0,0,139,2,0,0,77,2,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,77,2,0,0,77,2,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,17,3,0,0,
    17,3,0,0,17,3,0,0,17,3,0,0,77,2,0,0,77,2,0,0,17,3,0,0,77,2,0,0,37,115,46,112,
    107,103,0,0,0,0,0,0,32,42,42,42,32,32,67,114,101,97,116,101,100,32,110,101,119,32,99,104,105,112,58,32,
    0,0,0,0,32,42,42,42,32,32,67,114,101,97,116,101,100,32,110,101,119,32,115,105,103,110,97,108,58,32,0,0,
    73,108,108,101,103,97,108,32,99,104,105,112,32,110,97,109,101,46,0,0,73,108,108,101,103,97,108,32,99,104,105,112,
    32,116,121,112,101,46,0,0,73,108,108,101,103,97,108,32,99,111,45,111,114,100,105,110,97,116,101,115,46,0,0,0,
    73,108,108,101,103,97,108,32,99,111,45,111,114,100,105,110,97,116,101,115,46,0,0,0,73,108,108,101,103,97,108,32,
    114,111,116,97,116,105,111,110,46,0,0,0,73,108,108,101,103,97,108,32,118,97,108,117,101,46,0,0,77,117,115,116,
    32,98,101,32,112,105,110,32,110,117,109,98,101,114,46,0,77,117,115,116,32,98,101,32,45,32,46,0,77,117,115,116,
    32,98,101,32,115,105,103,110,97,108,32,110,97,109,101,46,0,0,0,0,73,108,108,101,103,97,108,32,112,105,110,32,
    110,111,46,0,37,100,0,0,77,111,100,101,108,32,37,115,92,110,0,0,114,0,0,0,73,108,108,101,103,97,108,32,
    99,111,45,111,100,105,110,97,116,101,115,46,0,0,0,0,73,108,108,101,103,97,108,32,99,111,45,111,100,105,110,97,
    116,101,115,46,0,0,0,0,110,7,0,0,187,6,0,0,48,0,0,0,113,0,0,0,217,0,0,0,242,0,0,0,
    11,1,0,0,45,2,0,0,51,4,0,0,126,4,0,0,241,4,0,0,42,5,0,0,22,0,0,0,8,0,0,0,
    13,0,0,0,210,0,0,0,12,0,0,0,251,0,0,0,5,0,0,0,64,0,0,0,2,0,0,0,88,1,0,0);

  begin with Image do begin
    Name := 'Chain'; Path := Name+'.pas';
    Pool := 154; Procs := 12; Code := Procs;
    Multi := 5; Extra := 877;
    Globals := 32; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 8;
    Imports[1].Target := 7;
    Imports[2].Target := 34;
    Imports[3].Target := 36;
    Imports[4].Target := 41;
    Imports[5].Target := 32;
    Imports[6].Target := 272;
  end end;

procedure Run792(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B48, B61, B96, B112;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      48: goto B48;
      61: goto B61;
      96: goto B96;
      112: goto B112;
    else D.Trap('invalid continuation') end;
  B48:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    v7 := D.Words[D.Global(3)];
    v8 := Ord(v7 <= 7);
    if v8=0 then begin D.Step(112); goto B112 end else begin D.Step(61); goto B61 end;
  B61:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(3)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(2);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Check(Int64(v6)+23);
    D.Words[D.Check(Int64(v5)+1)] := v7;
    D.Words[D.Check(Int64(v5)+0)] := 79;
    v8 := D.Pool()+2;
    D.ResultWord(v8);
    D.ResultWord(2);
    D.SaveValues();
    v9 := D.Words[D.Check(D.Frame^+7)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    D.RestoreValues(v9);
    D.ResultWord(0);
    PC := 96;
    D.Invoke(D.Target(5),4);
    Exit;
  B96:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(9)];
    D.Words[D.Check(Int64(v3)+2)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Global(4)] := 1;
    v7 := D.Global(3);
    Inc(D.Words[D.Check(v7)],1);
    begin D.Step(112); goto B112 end;
  B112:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B113, B126, B129, B158, B166, B169, B180, B205, B216;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      113: goto B113;
      126: goto B126;
      129: goto B129;
      158: goto B158;
      166: goto B166;
      169: goto B169;
      180: goto B180;
      205: goto B205;
      216: goto B216;
    else D.Trap('invalid continuation') end;
  B113:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(216); goto B216 end else begin D.Step(126); goto B126 end;
  B126:
    PC := 129;
    D.Invoke(D.Target(6),3);
    Exit;
  B129:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+3;
    v5 := D.Reserve(0);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Store(v7);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Store(v9);
    v10 := D.Words[D.Check(D.Frame^+6)];
    v11 := D.Check(Int64(v10)+23);
    D.Store(v11);
    D.ResultWord(v4);
    D.ResultWord(26);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 158;
    D.Invoke(D.Target(6),5);
    Exit;
  B158:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(169); goto B169 end else begin D.Step(166); goto B166 end;
  B166:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 0;
    begin D.Step(169); goto B169 end;
  B169:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.ResultWord(v2);
    D.ResultWord(79);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 180;
    D.Invoke(D.Target(5),8);
    Exit;
  B180:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    if (v4<0) or (v4>79) then D.Trap('range');
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(36);
    v5 := D.Pool()+10;
    v6 := D.Reserve(0);
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := LongInt(Int64(v7) + (3));
    D.Store(v8);
    D.ResultWord(v5);
    D.ResultWord(4);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 205;
    D.Invoke(D.Target(6),5);
    Exit;
  B205:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(126); goto B126 end else begin D.Step(216); goto B216 end;
  B216:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B217, B223, B237, B241;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      217: goto B217;
      223: goto B223;
      237: goto B237;
      241: goto B241;
    else D.Trap('invalid continuation') end;
  B217:
    v1 := D.ExternalWord(D.Target(4),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(241); goto B241 end else begin D.Step(223); goto B223 end;
  B223:
    v1 := D.ExternalWord(D.Target(4),9);
    v2 := D.Pool()+12;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(34);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 237;
    D.Invoke(D.Target(6),7);
    Exit;
  B237:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B241:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B242, B248, B262, B266;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      242: goto B242;
      248: goto B248;
      262: goto B262;
      266: goto B266;
    else D.Trap('invalid continuation') end;
  B242:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(266); goto B266 end else begin D.Step(248); goto B248 end;
  B248:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := D.Pool()+21;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(25);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 262;
    D.Invoke(D.Target(6),7);
    Exit;
  B262:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B266:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B267, B276, B282, B286, B288, B291, B309, B321, B333, B366, B368, B377, B379, B383, B388, B391, B400, B412, B414, B421, B446, B450, B468, B473, B480, B481, B490, B497, B503, B513, B518, B524, B528, B533, B540, B541, B545;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      267: goto B267;
      276: goto B276;
      282: goto B282;
      286: goto B286;
      288: goto B288;
      291: goto B291;
      309: goto B309;
      321: goto B321;
      333: goto B333;
      366: goto B366;
      368: goto B368;
      377: goto B377;
      379: goto B379;
      383: goto B383;
      388: goto B388;
      391: goto B391;
      400: goto B400;
      412: goto B412;
      414: goto B414;
      421: goto B421;
      446: goto B446;
      450: goto B450;
      468: goto B468;
      473: goto B473;
      480: goto B480;
      481: goto B481;
      490: goto B490;
      497: goto B497;
      503: goto B503;
      513: goto B513;
      518: goto B518;
      524: goto B524;
      528: goto B528;
      533: goto B533;
      540: goto B540;
      541: goto B541;
      545: goto B545;
    else D.Trap('invalid continuation') end;
  B267:
    D.Reserve(3);
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 30);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(286); goto B286 end end else begin D.Step(276); goto B276 end;
  B276:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(286); goto B286 end end else begin D.Step(282); goto B282 end;
  B282:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 13);
    D.ResultWord(v2);
    begin D.Step(286); goto B286 end;
  B286:
    v1 := D.Argument();
    if v1=0 then begin D.Step(414); goto B414 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Global(4)];
    if v1=0 then begin D.Step(379); goto B379 end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(8)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.Words[D.Check(D.Frame^+4)] := 0;
    v3 := D.Words[D.Global(3)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(377); goto B377 end else begin D.Step(309); goto B309 end;
  B309:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Global(6)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(368); goto B368 end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*43);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(7)];
    v6 := Ord(v4 = v5);
    if v6=0 then begin D.Step(368); goto B368 end else begin D.Step(333); goto B333 end;
  B333:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>7) then D.Trap('range');
    v5 := D.Check(Int64(v3)+Int64(v4)*43);
    v6 := LongInt(Int64(v5) + (3));
    D.Words[D.Check(Int64(v2)+1)] := v6;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v7 := D.Pool()+28;
    D.ResultWord(v7);
    D.ResultWord(2);
    D.SaveValues();
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Global(5)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    D.RestoreValues(v8);
    D.ResultWord(0);
    PC := 366;
    D.Invoke(D.Target(5),4);
    Exit;
  B366:
    D.Release(3);
    begin D.Step(368); goto B368 end;
  B368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(309); goto B309 end else begin D.Step(377); goto B377 end;
  B377:
    D.Words[D.Global(4)] := 0;
    begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(388); goto B388 end else begin D.Step(383); goto B383 end;
  B383:
    v1 := D.Global(7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(391); goto B391 end;
  B388:
    v1 := D.Global(6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(391); goto B391 end;
  B391:
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(6)];
    v3 := v2 and (15);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(414); goto B414 end else begin D.Step(400); goto B400 end;
  B400:
    v1 := D.Pool()+29;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(6)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 412;
    D.Invoke(D.Target(6),5);
    Exit;
  B412:
    D.Release(1);
    begin D.Step(414); goto B414 end;
  B414:
    D.Words[D.Global(20)] := 0;
    v1 := D.Words[D.Global(17)];
    if v1=0 then begin D.Step(446); goto B446 end else begin D.Step(421); goto B421 end;
  B421:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Global(15)];
    if (v4<0) or (v4>80) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Words[D.Global(20)] := v5;
    v6 := D.Global(15);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Global(20)];
    v8 := Ord(v7 <> 0);
    D.Words[D.Global(17)] := v8;
    begin D.Step(541); goto B541 end;
  B446:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(513); goto B513 end else begin D.Step(450); goto B450 end;
  B450:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(16)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Global(20)] := v3;
    v4 := D.Global(16);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Global(20)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(473); goto B473 end else begin D.Step(468); goto B468 end;
  B468:
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(7)] := 0;
    begin D.Step(473); goto B473 end;
  B473:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(541); goto B541 end else begin D.Step(480); goto B480 end;
  B480:
    PC := 481;
    D.Enter(6,D.Frame^);
    Exit;
  B481:
    D.Words[D.Global(14)] := 0;
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(503); goto B503 end else begin D.Step(490); goto B490 end;
  B490:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(503); goto B503 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Words[D.Global(20)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Global(14)] := v2;
    begin D.Step(503); goto B503 end;
  B503:
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(17)] := 1;
    begin D.Step(541); goto B541 end;
  B513:
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 518;
    D.Invoke(D.Target(4),17);
    Exit;
  B518:
    D.SaveValues();
    v1 := D.Words[D.Global(19)];
    D.ResultWord(v1);
    PC := 524;
    D.Invoke(D.Target(4),18);
    Exit;
  B524:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := Ord(v3 >= v2);
    if v4=0 then begin D.Step(533); goto B533 end else begin D.Step(528); goto B528 end;
  B528:
    D.Words[D.Global(20)] := 36;
    D.ReturnFrame();
    Exit;
  B533:
    v1 := D.Words[D.Global(19)];
    v2 := D.Global(20);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 540;
    D.Invoke(D.Target(4),36);
    Exit;
  B540:
    PC := 541;
    D.Enter(4,D.Frame^);
    Exit;
  B541:
    v1 := D.Words[D.Global(20)];
    if v1=0 then begin D.Step(414); goto B414 end else begin D.Step(545); goto B545 end;
  B545:
    v1 := D.Global(8);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Global(8)];
    if (v3<0) or (v3>255) then D.Trap('range');
    v4 := D.Words[D.Global(20)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B557, B563, B570, B571, B573, B586, B589, B594, B595, B599, B604, B607, B614, B627, B629, B649, B651, B655, B660, B664, B671, B672, B674, B681, B686, B693, B700, B718, B720, B733, B740, B741, B743, B754, B773, B782, B784, B785, B792, B797, B799, B806, B811, B813, B820, B827, B834, B839, B841, B846, B848, B853, B859, B871, B872, B879, B884, B886, B893, B898, B900, B907, B914, B921, B928, B935, B942, B949, B956, B963, B968, B970, B977, B982, B985, B994, B1001, B1008, B1014, B1027, B1034, B1039, B1042, B1043, B1050, B1056, B1060, B1062, B1063, B1066, B1071, B1072;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      557: goto B557;
      563: goto B563;
      570: goto B570;
      571: goto B571;
      573: goto B573;
      586: goto B586;
      589: goto B589;
      594: goto B594;
      595: goto B595;
      599: goto B599;
      604: goto B604;
      607: goto B607;
      614: goto B614;
      627: goto B627;
      629: goto B629;
      649: goto B649;
      651: goto B651;
      655: goto B655;
      660: goto B660;
      664: goto B664;
      671: goto B671;
      672: goto B672;
      674: goto B674;
      681: goto B681;
      686: goto B686;
      693: goto B693;
      700: goto B700;
      718: goto B718;
      720: goto B720;
      733: goto B733;
      740: goto B740;
      741: goto B741;
      743: goto B743;
      754: goto B754;
      773: goto B773;
      782: goto B782;
      784: goto B784;
      785: goto B785;
      792: goto B792;
      797: goto B797;
      799: goto B799;
      806: goto B806;
      811: goto B811;
      813: goto B813;
      820: goto B820;
      827: goto B827;
      834: goto B834;
      839: goto B839;
      841: goto B841;
      846: goto B846;
      848: goto B848;
      853: goto B853;
      859: goto B859;
      871: goto B871;
      872: goto B872;
      879: goto B879;
      884: goto B884;
      886: goto B886;
      893: goto B893;
      898: goto B898;
      900: goto B900;
      907: goto B907;
      914: goto B914;
      921: goto B921;
      928: goto B928;
      935: goto B935;
      942: goto B942;
      949: goto B949;
      956: goto B956;
      963: goto B963;
      968: goto B968;
      970: goto B970;
      977: goto B977;
      982: goto B982;
      985: goto B985;
      994: goto B994;
      1001: goto B1001;
      1008: goto B1008;
      1014: goto B1014;
      1027: goto B1027;
      1034: goto B1034;
      1039: goto B1039;
      1042: goto B1042;
      1043: goto B1043;
      1050: goto B1050;
      1056: goto B1056;
      1060: goto B1060;
      1062: goto B1062;
      1063: goto B1063;
      1066: goto B1066;
      1071: goto B1071;
      1072: goto B1072;
    else D.Trap('invalid continuation') end;
  B557:
    D.Reserve(4);
    v1 := D.Pool()+43;
    D.Words[D.Check(D.Frame^+6)] := v1;
    begin D.Step(563); goto B563 end;
  B563:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(573); goto B573 end else begin D.Step(570); goto B570 end;
  B570:
    PC := 571;
    D.Enter(6,D.Frame^);
    Exit;
  B571:
    begin D.Step(563); goto B563 end;
  B573:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(20)];
    v3 := LongInt(Int64(v2) - (34));
    v4 := Ord((v3>=0) and (v3<=27));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(784); goto B784 end else begin D.Step(586); goto B586 end;
  B586:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B589:
    v1 := D.Words[D.Global(20)];
    D.Words[D.Global(21)] := v1;
    PC := 594;
    D.Enter(6,D.Frame^);
    Exit;
  B594:
    D.ReturnFrame();
    Exit;
  B595:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(604); goto B604 end else begin D.Step(599); goto B599 end;
  B599:
    v1 := D.Pool()+31;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 604;
    D.Enter(2,D.Frame^);
    Exit;
  B604:
    D.Words[D.Check(D.Frame^+4)] := 0;
    PC := 607;
    D.Enter(6,D.Frame^);
    Exit;
  B607:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 34);
    if v2=0 then begin D.Step(629); goto B629 end else begin D.Step(614); goto B614 end;
  B614:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    v3 := D.Words[D.Global(20)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    PC := 627;
    D.Enter(6,D.Frame^);
    Exit;
  B627:
    begin D.Step(607); goto B607 end;
  B629:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(30);
    v3 := D.Words[D.Global(12)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v4) + (1));
    if (v5<0) or (v5>1000) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v5)] := Byte(0);
    PC := 649;
    D.Enter(6,D.Frame^);
    Exit;
  B649:
    begin D.Step(563); goto B563 end;
  B651:
    v1 := D.Words[D.Global(18)];
    if v1=0 then begin D.Step(660); goto B660 end else begin D.Step(655); goto B655 end;
  B655:
    v1 := D.Pool()+35;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 660;
    D.Enter(2,D.Frame^);
    Exit;
  B660:
    v1 := -(1);
    D.Words[D.Global(14)] := v1;
    PC := 664;
    D.Enter(6,D.Frame^);
    Exit;
  B664:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(674); goto B674 end else begin D.Step(671); goto B671 end;
  B671:
    PC := 672;
    D.Enter(6,D.Frame^);
    Exit;
  B672:
    begin D.Step(664); goto B664 end;
  B674:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(743); goto B743 end else begin D.Step(681); goto B681 end;
  B681:
    v1 := D.Global(14);
    Inc(D.Words[D.Check(v1)],1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(686); goto B686 end;
  B686:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 32);
    if v2=0 then begin D.Step(720); goto B720 end else begin D.Step(693); goto B693 end;
  B693:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <> 35);
    if v2=0 then begin D.Step(720); goto B720 end else begin D.Step(700); goto B700 end;
  B700:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>80) then D.Trap('range');
    v5 := D.Words[D.Global(20)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v5);
    v6 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v6)],1);
    PC := 718;
    D.Enter(6,D.Frame^);
    Exit;
  B718:
    begin D.Step(686); goto B686 end;
  B720:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>80) then D.Trap('range');
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(0);
    begin D.Step(733); goto B733 end;
  B733:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(674); goto B674 end else begin D.Step(740); goto B740 end;
  B740:
    PC := 741;
    D.Enter(6,D.Frame^);
    Exit;
  B741:
    begin D.Step(733); goto B733 end;
  B743:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 9;
    v3 := Ord(v2 <= 9);
    if v3=0 then begin D.Step(773); goto B773 end else begin D.Step(754); goto B754 end;
  B754:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>9) then D.Trap('range');
    v3 := D.Check(Int64(v1)+Int64(v2)*21);
    D.Bytes[D.ByteIndex(v3,0)] := Byte(0);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(754); goto B754 end else begin D.Step(773); goto B773 end;
  B773:
    D.Words[D.Global(14)] := 9;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(18)] := 1;
    PC := 782;
    D.Enter(6,D.Frame^);
    Exit;
  B782:
    begin D.Step(563); goto B563 end;
  B784:
    v1 := D.Argument();
    begin D.Step(785); goto B785 end;
  B785:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(797); goto B797 end end else begin D.Step(792); goto B792 end;
  B792:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(797); goto B797 end;
  B797:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(846); goto B846 end end else begin D.Step(799); goto B799 end;
  B799:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(811); goto B811 end end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(846); goto B846 end end else begin D.Step(813); goto B813 end;
  B813:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 94);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(846); goto B846 end end else begin D.Step(820); goto B820 end;
  B820:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(846); goto B846 end end else begin D.Step(827); goto B827 end;
  B827:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.ResultWord(0); begin D.Step(839); goto B839 end end else begin D.Step(834); goto B834 end;
  B834:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 254);
    D.ResultWord(v2);
    begin D.Step(839); goto B839 end;
  B839:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(846); goto B846 end end else begin D.Step(841); goto B841 end;
  B841:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 46);
    D.ResultWord(v2);
    begin D.Step(846); goto B846 end;
  B846:
    v1 := D.Argument();
    if v1=0 then begin D.Step(994); goto B994 end else begin D.Step(848); goto B848 end;
  B848:
    D.Words[D.Global(21)] := 1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(853); goto B853 end;
  B853:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 31);
    if v2=0 then begin D.Step(871); goto B871 end else begin D.Step(859); goto B859 end;
  B859:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    v3 := D.Words[D.Global(20)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v3);
    v4 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v4)],1);
    begin D.Step(871); goto B871 end;
  B871:
    PC := 872;
    D.Enter(6,D.Frame^);
    Exit;
  B872:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 65);
    if v2=0 then begin D.ResultWord(0); begin D.Step(884); goto B884 end end else begin D.Step(879); goto B879 end;
  B879:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 90);
    D.ResultWord(v2);
    begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(886); goto B886 end;
  B886:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(898); goto B898 end end else begin D.Step(893); goto B893 end;
  B893:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 122);
    D.ResultWord(v2);
    begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(900); goto B900 end;
  B900:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 43);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 41);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(914); goto B914 end;
  B914:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 46);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(921); goto B921 end;
  B921:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(928); goto B928 end;
  B928:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 94);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(935); goto B935 end;
  B935:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 47);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(942); goto B942 end;
  B942:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 95);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(949); goto B949 end;
  B949:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 40);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(956); goto B956 end;
  B956:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(968); goto B968 end end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(968); goto B968 end;
  B968:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(982); goto B982 end end else begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 128);
    if v2=0 then begin D.ResultWord(0); begin D.Step(982); goto B982 end end else begin D.Step(977); goto B977 end;
  B977:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 254);
    D.ResultWord(v2);
    begin D.Step(982); goto B982 end;
  B982:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(853); goto B853 end else begin D.Step(985); goto B985 end;
  B985:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>31) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  B994:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.Step(1043); goto B1043 end else begin D.Step(1001); goto B1001 end;
  B1001:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 57);
    if v2=0 then begin D.Step(1043); goto B1043 end else begin D.Step(1008); goto B1008 end;
  B1008:
    D.Words[D.Global(21)] := 2;
    D.Words[D.Global(23)] := 0;
    begin D.Step(1014); goto B1014 end;
  B1014:
    v1 := D.Words[D.Global(23)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Global(20)];
    v4 := LongInt(Int64(v3) - (48));
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Global(23)] := v5;
    PC := 1027;
    D.Enter(6,D.Frame^);
    Exit;
  B1027:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 >= 48);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1039); goto B1039 end end else begin D.Step(1034); goto B1034 end;
  B1034:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 <= 57);
    D.ResultWord(v2);
    begin D.Step(1039); goto B1039 end;
  B1039:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1014); goto B1014 end else begin D.Step(1042); goto B1042 end;
  B1042:
    D.ReturnFrame();
    Exit;
  B1043:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 30);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1060); goto B1060 end end else begin D.Step(1050); goto B1050 end;
  B1050:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 10);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1060); goto B1060 end end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Words[D.Global(20)];
    v2 := Ord(v1 = 13);
    D.ResultWord(v2);
    begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1062); goto B1062 end;
  B1062:
    PC := 1063;
    D.Enter(6,D.Frame^);
    Exit;
  B1063:
    begin D.Step(563); goto B563 end;
  B1066:
    v1 := D.Pool()+39;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 1071;
    D.Enter(2,D.Frame^);
    Exit;
  B1071:
    PC := 1072;
    D.Enter(6,D.Frame^);
    Exit;
  B1072:
    begin D.Step(563); goto B563 end;
  end;
  procedure Routine8;
  label B1075, B1097, B1104, B1106, B1131, B1141, B1142, B1147, B1148;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1075: goto B1075;
      1097: goto B1097;
      1104: goto B1104;
      1106: goto B1106;
      1131: goto B1131;
      1141: goto B1141;
      1142: goto B1142;
      1147: goto B1147;
      1148: goto B1148;
    else D.Trap('invalid continuation') end;
  B1075:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v7 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+7)] := v7;
    v8 := D.Check(D.Frame^+6);
    v9 := D.Words[D.Global(10)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v11);
    PC := 1097;
    D.Invoke(D.Target(1),9);
    Exit;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1106); goto B1106 end else begin D.Step(1104); goto B1104 end;
  B1104:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1106:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 79;
    v4 := D.Pool()+71;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1131;
    D.Invoke(D.Target(5),4);
    Exit;
  B1131:
    D.Release(3);
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1141;
    D.Invoke(D.Target(1),13);
    Exit;
  B1141:
    PC := 1142;
    D.Enter(5,D.Frame^);
    Exit;
  B1142:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1147;
    D.Invoke(D.Target(1),2);
    Exit;
  B1147:
    PC := 1148;
    D.Enter(5,D.Frame^);
    Exit;
  B1148:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1150, B1185, B1192, B1198, B1205, B1211, B1213, B1220, B1223, B1226, B1245, B1248, B1256, B1261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      1150: goto B1150;
      1185: goto B1185;
      1192: goto B1192;
      1198: goto B1198;
      1205: goto B1205;
      1211: goto B1211;
      1213: goto B1213;
      1220: goto B1220;
      1223: goto B1223;
      1226: goto B1226;
      1245: goto B1245;
      1248: goto B1248;
      1256: goto B1256;
      1261: goto B1261;
    else D.Trap('invalid continuation') end;
  B1150:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := v6 div 4+1;
    v8 := D.Reserve(v7);
    D.Words[D.Check(D.Frame^+5)] := v8;
    D.CopyWords(v8,v5,v7);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v9 := D.Reserve(20);
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Check(D.Frame^+8);
    v13 := D.Words[D.Global(10)];
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v12);
    D.ResultWord(v13);
    D.ResultWord(v14);
    D.ResultWord(v15);
    PC := 1185;
    D.Invoke(D.Target(1),20);
    Exit;
  B1185:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1192); goto B1192 end;
  B1192:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1198;
    D.Invoke(D.Target(1),19);
    Exit;
  B1198:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(79);
    PC := 1205;
    D.Invoke(D.Target(1),6);
    Exit;
  B1205:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    if v5=0 then begin D.Step(1213); goto B1213 end else begin D.Step(1211); goto B1211 end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1213:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1223); goto B1223 end else begin D.Step(1220); goto B1220 end;
  B1220:
    D.Trap('TRAP 72');
    Exit;
  B1223:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1226;
    D.Enter(8,D.Frame^);
    Exit;
  B1226:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Global(10)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Pool()+73;
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(0);
    PC := 1245;
    D.Invoke(D.Target(1),15);
    Exit;
  B1245:
    D.Release(2);
    PC := 1248;
    D.Enter(5,D.Frame^);
    Exit;
  B1248:
    v1 := D.Pool()+74;
    D.ResultWord(v1);
    D.ResultWord(24);
    PC := 1256;
    D.Invoke(D.Target(6),2);
    Exit;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1261;
    D.Invoke(D.Target(6),4);
    Exit;
  B1261:
    D.Words[D.Global(11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1265, B1283, B1290, B1292, B1303, B1313, B1318;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1265: goto B1265;
      1283: goto B1283;
      1290: goto B1290;
      1292: goto B1292;
      1303: goto B1303;
      1313: goto B1313;
      1318: goto B1318;
    else D.Trap('invalid continuation') end;
  B1265:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := v4 div 4+1;
    v6 := D.Reserve(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    D.CopyWords(v6,v3,v5);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v7 := D.Check(D.Frame^+6);
    v8 := D.Words[D.Global(10)];
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1283;
    D.Invoke(D.Target(1),29);
    Exit;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),4);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1292); goto B1292 end else begin D.Step(1290); goto B1290 end;
  B1290:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1292:
    v1 := D.Check(D.Frame^+6);
    D.Store(v1);
    v2 := D.Words[D.Global(10)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1303;
    D.Invoke(D.Target(1),23);
    Exit;
  B1303:
    D.Release(1);
    v1 := D.Pool()+81;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 1313;
    D.Invoke(D.Target(6),2);
    Exit;
  B1313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1318;
    D.Invoke(D.Target(6),4);
    Exit;
  B1318:
    D.Words[D.Global(11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B1322, B1346, B1352, B1353, B1354, B1360, B1380, B1387, B1394, B1399, B1401, B1408, B1409, B1415, B1421, B1423, B1428, B1429, B1431, B1438, B1439, B1445, B1451, B1453, B1464, B1465, B1471, B1477, B1479, B1490, B1491, B1497, B1503, B1505, B1508, B1509, B1511, B1518, B1519, B1525, B1530, B1532, B1535, B1536, B1538, B1542, B1549, B1550, B1557, B1564, B1565, B1571, B1577, B1578, B1584, B1585, B1589, B1596, B1601, B1607, B1608, B1610, B1611, B1617, B1623, B1629, B1634, B1635, B1639, B1643, B1649, B1654, B1656, B1681, B1691, B1692, B1694, B1698, B1703, B1708, B1714, B1721, B1722;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1322: goto B1322;
      1346: goto B1346;
      1352: goto B1352;
      1353: goto B1353;
      1354: goto B1354;
      1360: goto B1360;
      1380: goto B1380;
      1387: goto B1387;
      1394: goto B1394;
      1399: goto B1399;
      1401: goto B1401;
      1408: goto B1408;
      1409: goto B1409;
      1415: goto B1415;
      1421: goto B1421;
      1423: goto B1423;
      1428: goto B1428;
      1429: goto B1429;
      1431: goto B1431;
      1438: goto B1438;
      1439: goto B1439;
      1445: goto B1445;
      1451: goto B1451;
      1453: goto B1453;
      1464: goto B1464;
      1465: goto B1465;
      1471: goto B1471;
      1477: goto B1477;
      1479: goto B1479;
      1490: goto B1490;
      1491: goto B1491;
      1497: goto B1497;
      1503: goto B1503;
      1505: goto B1505;
      1508: goto B1508;
      1509: goto B1509;
      1511: goto B1511;
      1518: goto B1518;
      1519: goto B1519;
      1525: goto B1525;
      1530: goto B1530;
      1532: goto B1532;
      1535: goto B1535;
      1536: goto B1536;
      1538: goto B1538;
      1542: goto B1542;
      1549: goto B1549;
      1550: goto B1550;
      1557: goto B1557;
      1564: goto B1564;
      1565: goto B1565;
      1571: goto B1571;
      1577: goto B1577;
      1578: goto B1578;
      1584: goto B1584;
      1585: goto B1585;
      1589: goto B1589;
      1596: goto B1596;
      1601: goto B1601;
      1607: goto B1607;
      1608: goto B1608;
      1610: goto B1610;
      1611: goto B1611;
      1617: goto B1617;
      1623: goto B1623;
      1629: goto B1629;
      1634: goto B1634;
      1635: goto B1635;
      1639: goto B1639;
      1643: goto B1643;
      1649: goto B1649;
      1654: goto B1654;
      1656: goto B1656;
      1681: goto B1681;
      1691: goto B1691;
      1692: goto B1692;
      1694: goto B1694;
      1698: goto B1698;
      1703: goto B1703;
      1708: goto B1708;
      1714: goto B1714;
      1721: goto B1721;
      1722: goto B1722;
    else D.Trap('invalid continuation') end;
  B1322:
    D.Reserve(12);
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+14)] := v4;
    v5 := D.Words[D.Global(21)];
    v6 := Ord(v5 <> 1);
    if v6=0 then begin D.Step(1354); goto B1354 end else begin D.Step(1346); goto B1346 end;
  B1346:
    v1 := D.Pool()+88;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1352;
    D.Enter(2,D.Frame^);
    Exit;
  B1352:
    PC := 1353;
    D.Enter(7,D.Frame^);
    Exit;
  B1353:
    D.ReturnFrame();
    Exit;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,8);
    PC := 1360;
    D.Enter(7,D.Frame^);
    Exit;
  B1360:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := -(1);
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := -(1);
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := -(1);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.ExternalWord(D.Target(1),5);
    D.Words[D.Check(D.Frame^+7)] := v6;
    begin D.Step(1380); goto B1380 end;
  B1380:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 58);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1399); goto B1399 end end else begin D.Step(1387); goto B1387 end;
  B1387:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 45);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1399); goto B1399 end end else begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 61);
    D.ResultWord(v2);
    begin D.Step(1399); goto B1399 end;
  B1399:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1538); goto B1538 end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 45);
    if v2=0 then begin D.Step(1431); goto B1431 end else begin D.Step(1408); goto B1408 end;
  B1408:
    PC := 1409;
    D.Enter(7,D.Frame^);
    Exit;
  B1409:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1423); goto B1423 end else begin D.Step(1415); goto B1415 end;
  B1415:
    v1 := D.Pool()+93;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 1421;
    D.Enter(2,D.Frame^);
    Exit;
  B1421:
    begin D.Step(1428); goto B1428 end;
  B1423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,8);
    begin D.Step(1428); goto B1428 end;
  B1428:
    PC := 1429;
    D.Enter(7,D.Frame^);
    Exit;
  B1429:
    begin D.Step(1380); goto B1380 end;
  B1431:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1511); goto B1511 end else begin D.Step(1438); goto B1438 end;
  B1438:
    PC := 1439;
    D.Enter(7,D.Frame^);
    Exit;
  B1439:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1453); goto B1453 end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Pool()+98;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1451;
    D.Enter(2,D.Frame^);
    Exit;
  B1451:
    begin D.Step(1464); goto B1464 end;
  B1453:
    v1 := D.Words[D.Global(23)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(1464); goto B1464 end;
  B1464:
    PC := 1465;
    D.Enter(7,D.Frame^);
    Exit;
  B1465:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1479); goto B1479 end else begin D.Step(1471); goto B1471 end;
  B1471:
    v1 := D.Pool()+104;
    D.ResultWord(v1);
    D.ResultWord(21);
    PC := 1477;
    D.Enter(2,D.Frame^);
    Exit;
  B1477:
    begin D.Step(1490); goto B1490 end;
  B1479:
    v1 := D.Words[D.Global(23)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+11)] := v3;
    begin D.Step(1490); goto B1490 end;
  B1490:
    PC := 1491;
    D.Enter(7,D.Frame^);
    Exit;
  B1491:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1497); goto B1497 end;
  B1497:
    v1 := D.Pool()+110;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 1503;
    D.Enter(2,D.Frame^);
    Exit;
  B1503:
    begin D.Step(1508); goto B1508 end;
  B1505:
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+12)] := v1;
    begin D.Step(1508); goto B1508 end;
  B1508:
    PC := 1509;
    D.Enter(7,D.Frame^);
    Exit;
  B1509:
    begin D.Step(1380); goto B1380 end;
  B1511:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 61);
    if v2=0 then begin D.Step(1380); goto B1380 end else begin D.Step(1518); goto B1518 end;
  B1518:
    PC := 1519;
    D.Enter(7,D.Frame^);
    Exit;
  B1519:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1532); goto B1532 end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Pool()+115;
    D.ResultWord(v1);
    D.ResultWord(14);
    PC := 1530;
    D.Enter(2,D.Frame^);
    Exit;
  B1530:
    begin D.Step(1535); goto B1535 end;
  B1532:
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+13)] := v1;
    begin D.Step(1535); goto B1535 end;
  B1535:
    PC := 1536;
    D.Enter(7,D.Frame^);
    Exit;
  B1536:
    begin D.Step(1380); goto B1380 end;
  B1538:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1542); goto B1542 end;
  B1542:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(31);
    D.ResultWord(v2);
    D.ResultWord(31);
    PC := 1549;
    D.Enter(9,D.Frame^);
    Exit;
  B1549:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1550); goto B1550 end;
  B1550:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 59);
    if v2=0 then begin D.Step(1694); goto B1694 end else begin D.Step(1557); goto B1557 end;
  B1557:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 44);
    if v2=0 then begin D.Step(1565); goto B1565 end else begin D.Step(1564); goto B1564 end;
  B1564:
    PC := 1565;
    D.Enter(7,D.Frame^);
    Exit;
  B1565:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1571); goto B1571 end;
  B1571:
    v1 := D.Pool()+119;
    D.ResultWord(v1);
    D.ResultWord(19);
    PC := 1577;
    D.Enter(2,D.Frame^);
    Exit;
  B1577:
    PC := 1578;
    D.Enter(7,D.Frame^);
    Exit;
  B1578:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1585); goto B1585 end else begin D.Step(1584); goto B1584 end;
  B1584:
    D.ReturnFrame();
    Exit;
  B1585:
    v1 := D.Words[D.Global(23)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    PC := 1589;
    D.Enter(7,D.Frame^);
    Exit;
  B1589:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 45);
    if v2=0 then begin D.Step(1610); goto B1610 end else begin D.Step(1596); goto B1596 end;
  B1596:
    v1 := D.Pool()+124;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1601;
    D.Enter(2,D.Frame^);
    Exit;
  B1601:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1611); goto B1611 end else begin D.Step(1607); goto B1607 end;
  B1607:
    PC := 1608;
    D.Enter(7,D.Frame^);
    Exit;
  B1608:
    begin D.Step(1611); goto B1611 end;
  B1610:
    PC := 1611;
    D.Enter(7,D.Frame^);
    Exit;
  B1611:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(1629); goto B1629 end else begin D.Step(1617); goto B1617 end;
  B1617:
    v1 := D.Pool()+127;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1623;
    D.Enter(2,D.Frame^);
    Exit;
  B1623:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    begin D.Step(1634); goto B1634 end;
  B1629:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(22)];
    D.ForwardWords(v1,v2,8);
    begin D.Step(1634); goto B1634 end;
  B1634:
    PC := 1635;
    D.Enter(7,D.Frame^);
    Exit;
  B1635:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1550); goto B1550 end else begin D.Step(1639); goto B1639 end;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(31);
    PC := 1643;
    D.Enter(10,D.Frame^);
    Exit;
  B1643:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v2 < 1);
    if v3=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1649); goto B1649 end;
  B1649:
    v1 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(15);
    PC := 1654;
    D.Enter(2,D.Frame^);
    Exit;
  B1654:
    begin D.Step(1550); goto B1550 end;
  B1656:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 31;
    v4 := D.Pool()+137;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 1681;
    D.Invoke(D.Target(5),4);
    Exit;
  B1681:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(31);
    PC := 1691;
    D.Invoke(D.Target(1),35);
    Exit;
  B1691:
    PC := 1692;
    D.Enter(5,D.Frame^);
    Exit;
  B1692:
    begin D.Step(1550); goto B1550 end;
  B1694:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1703); goto B1703 end;
  B1703:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1708); goto B1708 end;
  B1708:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := -(1);
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(1721); goto B1721 end else begin D.Step(1714); goto B1714 end;
  B1714:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1721;
    D.Invoke(D.Target(1),21);
    Exit;
  B1721:
    PC := 1722;
    D.Enter(7,D.Frame^);
    Exit;
  B1722:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B1723, B1746, B1774, B1775, B1788, B1789, B1798, B1799, B1805, B1811, B1815, B1826, B1827, B1833, B1839, B1843, B1854, B1860, B1865, B1866, B1867, B1874, B1875, B1882, B1887, B1888, B1890, B1891, B1893, B1898, B1899, B1900;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1723: goto B1723;
      1746: goto B1746;
      1774: goto B1774;
      1775: goto B1775;
      1788: goto B1788;
      1789: goto B1789;
      1798: goto B1798;
      1799: goto B1799;
      1805: goto B1805;
      1811: goto B1811;
      1815: goto B1815;
      1826: goto B1826;
      1827: goto B1827;
      1833: goto B1833;
      1839: goto B1839;
      1843: goto B1843;
      1854: goto B1854;
      1860: goto B1860;
      1865: goto B1865;
      1866: goto B1866;
      1867: goto B1867;
      1874: goto B1874;
      1875: goto B1875;
      1882: goto B1882;
      1887: goto B1887;
      1888: goto B1888;
      1890: goto B1890;
      1891: goto B1891;
      1893: goto B1893;
      1898: goto B1898;
      1899: goto B1899;
      1900: goto B1900;
    else D.Trap('invalid continuation') end;
  B1723:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := v5 div 4+1;
    v7 := D.Reserve(v6);
    D.Words[D.Check(D.Frame^+5)] := v7;
    D.CopyWords(v7,v4,v6);
    v8 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(10)] := v8;
    v9 := D.Pool()+138;
    v10 := D.Reserve(0);
    v11 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v11);
    D.ResultWord(v9);
    D.ResultWord(10);
    D.ResultWord(v10);
    D.ResultWord(0);
    PC := 1746;
    D.Invoke(D.Target(6),5);
    Exit;
  B1746:
    D.Release(1);
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(16)] := 0;
    D.Words[D.Global(18)] := 0;
    D.Words[D.Global(17)] := 0;
    v1 := D.Words[D.Global(12)];
    D.Bytes[D.ByteIndex(v1,0)] := Byte(0);
    v2 := D.Global(19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+141;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(1);
    PC := 1774;
    D.Invoke(D.Target(4),1);
    Exit;
  B1774:
    PC := 1775;
    D.Enter(4,D.Frame^);
    Exit;
  B1775:
    D.Words[D.Global(6)] := 0;
    D.Words[D.Global(20)] := 0;
    D.Words[D.Global(7)] := 0;
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    D.Words[D.Global(3)] := 0;
    PC := 1788;
    D.Enter(6,D.Frame^);
    Exit;
  B1788:
    PC := 1789;
    D.Enter(7,D.Frame^);
    Exit;
  B1789:
    D.Words[D.Global(11)] := 0;
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 58);
    if v2=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1798); goto B1798 end;
  B1798:
    PC := 1799;
    D.Enter(7,D.Frame^);
    Exit;
  B1799:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1815); goto B1815 end else begin D.Step(1805); goto B1805 end;
  B1805:
    v1 := D.Pool()+142;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1811;
    D.Enter(2,D.Frame^);
    Exit;
  B1811:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1826); goto B1826 end;
  B1815:
    v1 := D.Words[D.Global(23)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+7)] := v3;
    begin D.Step(1826); goto B1826 end;
  B1826:
    PC := 1827;
    D.Enter(7,D.Frame^);
    Exit;
  B1827:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1843); goto B1843 end else begin D.Step(1833); goto B1833 end;
  B1833:
    v1 := D.Pool()+148;
    D.ResultWord(v1);
    D.ResultWord(20);
    PC := 1839;
    D.Enter(2,D.Frame^);
    Exit;
  B1839:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1854); goto B1854 end;
  B1843:
    v1 := D.Words[D.Global(23)];
    v2 := LongInt(Int64(v1) * (960));
    v3 := KronosDivide(v2,25000,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(1854); goto B1854 end;
  B1854:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1860;
    D.Invoke(D.Target(1),7);
    Exit;
  B1860:
    v1 := D.Words[D.Global(10)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1865;
    D.Invoke(D.Target(1),10);
    Exit;
  B1865:
    PC := 1866;
    D.Enter(5,D.Frame^);
    Exit;
  B1866:
    PC := 1867;
    D.Enter(7,D.Frame^);
    Exit;
  B1867:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 = 59);
    if v2=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1874); goto B1874 end;
  B1874:
    PC := 1875;
    D.Enter(7,D.Frame^);
    Exit;
  B1875:
    v1 := D.Words[D.Global(21)];
    v2 := Ord(v1 <> 36);
    if v2=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1882); goto B1882 end;
  B1882:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1 <= 7);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1888); goto B1888 end end else begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    begin D.Step(1888); goto B1888 end;
  B1888:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1890); goto B1890 end;
  B1890:
    PC := 1891;
    D.Enter(11,D.Frame^);
    Exit;
  B1891:
    begin D.Step(1875); goto B1875 end;
  B1893:
    v1 := D.Global(19);
    D.ResultWord(v1);
    PC := 1898;
    D.Invoke(D.Target(4),3);
    Exit;
  B1898:
    PC := 1899;
    D.Enter(4,D.Frame^);
    Exit;
  B1899:
    PC := 1900;
    D.Enter(3,D.Frame^);
    Exit;
  B1900:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1902;
  begin
    case PC of
      1902: goto B1902;
    else D.Trap('invalid continuation') end;
  B1902:
    D.Words[D.Global(10)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..112: Routine2;
    113..216: Routine3;
    217..241: Routine4;
    242..266: Routine5;
    267..545: Routine6;
    557..1072: Routine7;
    1075..1148: Routine8;
    1150..1261: Routine9;
    1265..1318: Routine10;
    1322..1722: Routine11;
    1723..1900: Routine1;
    1902..1902: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
