unit ExAot559_ModelMisc;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from cds/ModelMisc.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init559(var Image: TCodeModule);
procedure Run559(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init559(var Image: TCodeModule);
  const DataBytes: array[0..175] of Byte = (
    77,111,100,101,108,77,105,115,99,0,0,0,68,97,110,103,101,33,32,67,114,97,115,104,32,105,110,32,109,111,100,101,
    108,58,32,0,99,104,105,112,32,119,105,116,104,111,117,116,32,112,105,110,46,0,0,0,112,105,110,32,119,105,116,104,
    111,117,116,32,99,104,105,112,46,0,0,0,117,110,107,110,111,119,110,32,99,104,105,112,46,0,0,0,105,108,108,101,
    103,97,108,32,99,104,105,112,32,116,121,112,101,46,0,0,205,0,0,0,218,0,0,0,231,0,0,0,244,0,0,0,
    99,4,0,0,84,0,0,0,146,2,0,0,168,2,0,0,206,2,0,0,215,3,0,0,68,4,0,0,84,3,0,0,
    243,3,0,0,6,1,0,0,242,1,0,0,48,0,0,0);

  begin with Image do begin
    Name := 'ModelMisc'; Path := Name+'.pas';
    Pool := 32; Procs := 12; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 25; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 853;
    Imports[1].Target := 852;
    Imports[2].Target := 851;
    Imports[3].Target := 850;
    Imports[4].Target := 854;
    Imports[5].Target := 55;
    Imports[6].Target := 556;
  end end;

procedure Run559(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B48, B69, B79, B83;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      48: goto B48;
      69: goto B69;
      79: goto B79;
      83: goto B83;
    else D.Trap('invalid continuation') end;
  B48:
    D.Reserve(2);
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
    v7 := D.ExternalWord(D.Target(4),2);
    v8 := D.Pool()+3;
    D.ResultWord(v7);
    D.ResultWord(80);
    D.ResultWord(v8);
    D.ResultWord(23);
    PC := 69;
    D.Invoke(D.Target(6),3);
    Exit;
  B69:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(80);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 79;
    D.Invoke(D.Target(6),5);
    Exit;
  B79:
    D.ResultWord(6);
    PC := 83;
    D.Invoke(D.Target(4),4);
    Exit;
  B83:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B84, B100, B104, B106, B108, B114, B126, B132, B141, B145, B147, B149, B154, B174, B180, B184, B186, B188, B194, B202, B205, B218, B231, B244, B257, B261;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      84: goto B84;
      100: goto B100;
      104: goto B104;
      106: goto B106;
      108: goto B108;
      114: goto B114;
      126: goto B126;
      132: goto B132;
      141: goto B141;
      145: goto B145;
      147: goto B147;
      149: goto B149;
      154: goto B154;
      174: goto B174;
      180: goto B180;
      184: goto B184;
      186: goto B186;
      188: goto B188;
      194: goto B194;
      202: goto B202;
      205: goto B205;
      218: goto B218;
      231: goto B231;
      244: goto B244;
      257: goto B257;
      261: goto B261;
    else D.Trap('invalid continuation') end;
  B84:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+28;
    D.Words[D.Check(D.Frame^+11)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v5 = 2147483520);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(106); goto B106 end end else begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 104;
    D.Invoke(D.Target(1),1);
    Exit;
  B104:
    v1 := D.Argument();
    v2 := Ord(v1 <> 1);
    D.ResultWord(v2);
    begin D.Step(106); goto B106 end;
  B106:
    v1 := D.Argument();
    if v1=0 then begin D.Step(114); goto B114 end else begin D.Step(108); goto B108 end;
  B108:
    v1 := D.Pool()+9;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 114;
    D.Enter(11,D.Frame^);
    Exit;
  B114:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(132); goto B132 end else begin D.Step(126); goto B126 end;
  B126:
    v1 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(17);
    PC := 132;
    D.Enter(11,D.Frame^);
    Exit;
  B132:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(147); goto B147 end end else begin D.Step(141); goto B141 end;
  B141:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 145;
    D.Invoke(D.Target(1),1);
    Exit;
  B145:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    D.ResultWord(v2);
    begin D.Step(147); goto B147 end;
  B147:
    v1 := D.Argument();
    if v1=0 then begin D.Step(154); goto B154 end else begin D.Step(149); goto B149 end;
  B149:
    v1 := D.Pool()+19;
    D.ResultWord(v1);
    D.ResultWord(13);
    PC := 154;
    D.Enter(11,D.Frame^);
    Exit;
  B154:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+3)];
    v9 := D.Words[D.Check(Int64(v8)+6)];
    D.Words[D.Check(D.Frame^+10)] := v9;
    v10 := D.Words[D.Check(D.Frame^+7)];
    v11 := LongInt(Int64(v10) + (3));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+1)];
    D.ResultWord(v11);
    D.ResultWord(v13);
    PC := 174;
    D.Invoke(D.Target(1),11);
    Exit;
  B174:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 = 2147483520);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(186); goto B186 end end else begin D.Step(180); goto B180 end;
  B180:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 184;
    D.Invoke(D.Target(1),1);
    Exit;
  B184:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    D.ResultWord(v2);
    begin D.Step(186); goto B186 end;
  B186:
    v1 := D.Argument();
    if v1=0 then begin D.Step(194); goto B194 end else begin D.Step(188); goto B188 end;
  B188:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(18);
    PC := 194;
    D.Enter(11,D.Frame^);
    Exit;
  B194:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := v1 and (3);
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(257); goto B257 end else begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B205:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B218:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B231:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := LongInt(Int64(v7) - (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B244:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := LongInt(Int64(v2) - (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(Int64(v6)+0)] := v10;
    D.ReturnFrame();
    Exit;
  B257:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B261:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B262, B275, B288, B304, B314, B327, B337, B351, B380, B382, B387, B389, B394, B396, B401, B403, B410, B414, B421, B425, B432, B436, B443, B447, B451, B457, B460, B466;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      262: goto B262;
      275: goto B275;
      288: goto B288;
      304: goto B304;
      314: goto B314;
      327: goto B327;
      337: goto B337;
      351: goto B351;
      380: goto B380;
      382: goto B382;
      387: goto B387;
      389: goto B389;
      394: goto B394;
      396: goto B396;
      401: goto B401;
      403: goto B403;
      410: goto B410;
      414: goto B414;
      421: goto B421;
      425: goto B425;
      432: goto B432;
      436: goto B436;
      443: goto B443;
      447: goto B447;
      451: goto B451;
      457: goto B457;
      460: goto B460;
      466: goto B466;
    else D.Trap('invalid continuation') end;
  B262:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.Words[D.Check(Int64(v2)+2)] := 0;
    v3 := D.Words[D.Global(2)];
    v4 := D.Words[D.Global(3)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(314); goto B314 end else begin D.Step(275); goto B275 end;
  B275:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Global(5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(304); goto B304 end else begin D.Step(288); goto B288 end;
  B288:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := v8 or (2);
    D.Words[D.Check(Int64(v7)+2)] := v9;
    begin D.Step(351); goto B351 end;
  B304:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(351); goto B351 end;
  B314:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Global(4)];
    v8 := D.Words[D.Global(5)];
    v9 := Ord(v7 > v8);
    if v9=0 then begin D.Step(337); goto B337 end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(4)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    begin D.Step(351); goto B351 end;
  B337:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Global(6)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(5)];
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(D.Frame^+8)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := D.Words[D.Check(Int64(v7)+2)];
    v9 := v8 or (2);
    D.Words[D.Check(Int64(v7)+2)] := v9;
    begin D.Step(351); goto B351 end;
  B351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (32768));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (32768));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (32768));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := LongInt(Int64(v7) + (32768));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := Ord(v9 < 0);
    if v10=0 then begin D.Step(382); goto B382 end else begin D.Step(380); goto B380 end;
  B380:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(382); goto B382 end;
  B382:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(389); goto B389 end else begin D.Step(387); goto B387 end;
  B387:
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(396); goto B396 end else begin D.Step(394); goto B394 end;
  B394:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(396); goto B396 end;
  B396:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(403); goto B403 end else begin D.Step(401); goto B401 end;
  B401:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(403); goto B403 end;
  B403:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(414); goto B414 end else begin D.Step(410); goto B410 end;
  B410:
    D.Words[D.Check(D.Frame^+5)] := 65535;
    begin D.Step(414); goto B414 end;
  B414:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(425); goto B425 end else begin D.Step(421); goto B421 end;
  B421:
    D.Words[D.Check(D.Frame^+6)] := 65535;
    begin D.Step(425); goto B425 end;
  B425:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(436); goto B436 end else begin D.Step(432); goto B432 end;
  B432:
    D.Words[D.Check(D.Frame^+7)] := 65535;
    begin D.Step(436); goto B436 end;
  B436:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 65535);
    if v2=0 then begin D.Step(447); goto B447 end else begin D.Step(443); goto B443 end;
  B443:
    D.Words[D.Check(D.Frame^+8)] := 65535;
    begin D.Step(447); goto B447 end;
  B447:
    v1 := D.Words[D.Global(16)];
    if v1=0 then begin D.Step(457); goto B457 end else begin D.Step(451); goto B451 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 or (4);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(457); goto B457 end;
  B457:
    v1 := D.Words[D.Global(9)];
    if v1=0 then begin D.Step(466); goto B466 end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := v2 or (1);
    D.Words[D.Check(Int64(v1)+2)] := v3;
    begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(RorDWord(Cardinal(v3),12 and 31));
    v5 := D.Words[D.Global(8)];
    v6 := LongInt(RolDWord(Cardinal(v5),12 and 31));
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Global(7)];
    v9 := LongInt(RolDWord(Cardinal(v8),4 and 31));
    v10 := LongInt(Int64(v7) + (v9));
    Inc(D.Words[D.Check(v2)],v10);
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := LongInt(RorDWord(Cardinal(v13),16 and 31));
    v15 := LongInt(Int64(v12) + (v14));
    D.Words[D.Check(Int64(v11)+0)] := v15;
    v16 := D.Words[D.Check(D.Frame^+9)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(D.Frame^+8)];
    v19 := LongInt(RorDWord(Cardinal(v18),16 and 31));
    v20 := LongInt(Int64(v17) + (v19));
    D.Words[D.Check(Int64(v16)+1)] := v20;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B498, B508, B511, B526, B578, B628;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30: LongInt;
  begin
    case PC of
      498: goto B498;
      508: goto B508;
      511: goto B511;
      526: goto B526;
      578: goto B578;
      628: goto B628;
    else D.Trap('invalid continuation') end;
  B498:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(511); goto B511 end else begin D.Step(508); goto B508 end;
  B508:
    D.Words[D.Global(11)] := 1;
    D.ReturnFrame();
    Exit;
  B511:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(RolDWord(Cardinal(v2),12 and 31));
    v4 := v3 and (4095);
    D.Words[D.Global(6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := Ord((Cardinal(1)<32) and Odd(Cardinal(v6) shr (1 and 31)));
    if v7=0 then begin D.Step(578); goto B578 end else begin D.Step(526); goto B526 end;
  B526:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(15)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (32768));
    D.Words[D.Global(2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(RorDWord(Cardinal(v9),16 and 31));
    v11 := D.Words[D.Global(15)];
    v12 := v10 and (v11);
    v13 := D.Words[D.Global(6)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := LongInt(Int64(v14) - (32768));
    D.Words[D.Global(4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Global(15)];
    v19 := v17 and (v18);
    v20 := D.Words[D.Global(6)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v21) - (32768));
    D.Words[D.Global(3)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(RorDWord(Cardinal(v24),16 and 31));
    v26 := D.Words[D.Global(15)];
    v27 := v25 and (v26);
    v28 := D.Words[D.Global(6)];
    v29 := LongInt(Int64(v27) - (v28));
    v30 := LongInt(Int64(v29) - (32768));
    D.Words[D.Global(5)] := v30;
    begin D.Step(628); goto B628 end;
  B578:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Global(15)];
    v4 := v2 and (v3);
    v5 := D.Words[D.Global(6)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := LongInt(Int64(v6) - (32768));
    D.Words[D.Global(2)] := v7;
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := LongInt(RorDWord(Cardinal(v9),16 and 31));
    v11 := D.Words[D.Global(15)];
    v12 := v10 and (v11);
    v13 := D.Words[D.Global(6)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := LongInt(Int64(v14) - (32768));
    D.Words[D.Global(5)] := v15;
    v16 := D.Words[D.Check(D.Frame^+5)];
    v17 := D.Words[D.Check(Int64(v16)+1)];
    v18 := D.Words[D.Global(15)];
    v19 := v17 and (v18);
    v20 := D.Words[D.Global(6)];
    v21 := LongInt(Int64(v19) - (v20));
    v22 := LongInt(Int64(v21) - (32768));
    D.Words[D.Global(3)] := v22;
    v23 := D.Words[D.Check(D.Frame^+5)];
    v24 := D.Words[D.Check(Int64(v23)+1)];
    v25 := LongInt(RorDWord(Cardinal(v24),16 and 31));
    v26 := D.Words[D.Global(15)];
    v27 := v25 and (v26);
    v28 := D.Words[D.Global(6)];
    v29 := LongInt(Int64(v27) - (v28));
    v30 := LongInt(Int64(v29) - (32768));
    D.Words[D.Global(4)] := v30;
    begin D.Step(628); goto B628 end;
  B628:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(RorDWord(Cardinal(v2),12 and 31));
    v4 := v3 and (255);
    D.Words[D.Global(8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(RorDWord(Cardinal(v6),4 and 31));
    v8 := v7 and (255);
    D.Words[D.Global(7)] := v8;
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(Int64(v9)+2)];
    v11 := Ord((Cardinal(0)<32) and Odd(Cardinal(v10) shr (0 and 31)));
    D.Words[D.Global(9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+5)];
    v13 := D.Words[D.Check(Int64(v12)+2)];
    v14 := Ord((Cardinal(2)<32) and Odd(Cardinal(v13) shr (2 and 31)));
    D.Words[D.Global(16)] := v14;
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B658, B663, B665, B668, B679;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      658: goto B658;
      663: goto B663;
      665: goto B665;
      668: goto B668;
      679: goto B679;
    else D.Trap('invalid continuation') end;
  B658:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 663;
    D.Invoke(D.Target(1),1);
    Exit;
  B663:
    v1 := D.Argument();
    if v1=0 then begin D.Step(668); goto B668 end else begin D.Step(665); goto B665 end;
  B665:
    D.Trap('TRAP 72');
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Global(14)] := v3;
    v4 := -(1);
    D.Words[D.Global(12)] := v4;
    D.Words[D.Global(10)] := 0;
    PC := 679;
    D.Enter(3,D.Frame^);
    Exit;
  B679:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B680, B683, B684, B692, B696, B698, B704, B713, B717;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      680: goto B680;
      683: goto B683;
      684: goto B684;
      692: goto B692;
      696: goto B696;
      698: goto B698;
      704: goto B704;
      713: goto B713;
      717: goto B717;
    else D.Trap('invalid continuation') end;
  B680:
    v1 := D.Words[D.Global(10)];
    if v1=0 then begin D.Step(684); goto B684 end else begin D.Step(683); goto B683 end;
  B683:
    D.ReturnFrame();
    Exit;
  B684:
    v1 := D.Global(12);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(696); goto B696 end end else begin D.Step(692); goto B692 end;
  B692:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(696); goto B696 end;
  B696:
    v1 := D.Argument();
    if v1=0 then begin D.Step(704); goto B704 end else begin D.Step(698); goto B698 end;
  B698:
    D.Words[D.Global(10)] := 1;
    D.Words[D.Global(11)] := 1;
    begin D.Step(713); goto B713 end;
  B704:
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ResultWord(v4);
    PC := 713;
    D.Enter(10,D.Frame^);
    Exit;
  B713:
    v1 := D.Words[D.Global(11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(680); goto B680 end else begin D.Step(717); goto B717 end;
  B717:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B718, B727, B733, B741, B752, B757, B761, B763, B765, B767, B777, B781, B793, B809, B820, B838, B840, B847;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      718: goto B718;
      727: goto B727;
      733: goto B733;
      741: goto B741;
      752: goto B752;
      757: goto B757;
      761: goto B761;
      763: goto B763;
      765: goto B765;
      767: goto B767;
      777: goto B777;
      781: goto B781;
      793: goto B793;
      809: goto B809;
      820: goto B820;
      838: goto B838;
      840: goto B840;
      847: goto B847;
    else D.Trap('invalid continuation') end;
  B718:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(752); goto B752 end else begin D.Step(727); goto B727 end;
  B727:
    v1 := D.Global(14);
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 733;
    D.Invoke(D.Target(3),1);
    Exit;
  B733:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(14)];
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 741;
    D.Invoke(D.Target(1),2);
    Exit;
  B741:
    v1 := D.Words[D.Global(14)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    D.Words[D.Global(12)] := 0;
    v2 := D.ExternalAddress(D.Target(1),5);
    Inc(D.Words[D.Check(v2)],1);
    begin D.Step(840); goto B840 end;
  B752:
    v1 := D.Words[D.Global(12)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(761); goto B761 end end else begin D.Step(757); goto B757 end;
  B757:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(761); goto B761 end;
  B761:
    v1 := D.Argument();
    if v1=0 then begin D.Step(765); goto B765 end else begin D.Step(763); goto B763 end;
  B763:
    D.Words[D.Global(12)] := 0;
    begin D.Step(765); goto B765 end;
  B765:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(767); goto B767 end;
  B767:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(781); goto B781 end else begin D.Step(777); goto B777 end;
  B777:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(12)] := v1;
    begin D.Step(840); goto B840 end;
  B781:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    if v4=0 then D.Trap('division by zero');
    v5 := KronosDivide(v2,v4,kdMod);
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := D.Words[D.Global(12)];
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(767); goto B767 end else begin D.Step(793); goto B793 end;
  B793:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Check(D.Frame^+4);
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) + (1));
    v7 := LongInt(Int64(3) * (v6));
    v8 := LongInt(Int64(3) + (v7));
    D.ResultWord(v3);
    D.ResultWord(v8);
    PC := 809;
    D.Invoke(D.Target(3),1);
    Exit;
  B809:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(3) * (v4));
    v6 := LongInt(Int64(3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 820;
    D.Invoke(D.Target(7),1);
    Exit;
  B820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(13)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+4)] := v4;
    v5 := D.Global(14);
    v6 := D.Words[D.Global(14)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(3) * (v7));
    v9 := LongInt(Int64(3) + (v8));
    D.ResultWord(v5);
    D.ResultWord(v9);
    PC := 838;
    D.Invoke(D.Target(3),3);
    Exit;
  B838:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v1;
    begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ResultWord(v4);
    PC := 847;
    D.Enter(9,D.Frame^);
    Exit;
  B847:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Global(11)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B852, B862, B868, B869, B879, B884, B895, B907, B924, B935, B937, B948, B965, B969, B977, B982;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      852: goto B852;
      862: goto B862;
      868: goto B868;
      869: goto B869;
      879: goto B879;
      884: goto B884;
      895: goto B895;
      907: goto B907;
      924: goto B924;
      935: goto B935;
      937: goto B937;
      948: goto B948;
      965: goto B965;
      969: goto B969;
      977: goto B977;
      982: goto B982;
    else D.Trap('invalid continuation') end;
  B852:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Global(14)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(869); goto B869 end else begin D.Step(862); goto B862 end;
  B862:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(869); goto B869 end else begin D.Step(868); goto B868 end;
  B868:
    D.ReturnFrame();
    Exit;
  B869:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(3) * (v2));
    v4 := LongInt(Int64(3) + (v3));
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 879;
    D.Invoke(D.Target(3),1);
    Exit;
  B879:
    v1 := D.Words[D.Global(14)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(937); goto B937 end else begin D.Step(884); goto B884 end;
  B884:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Global(14)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(3) + (v5));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 895;
    D.Invoke(D.Target(7),1);
    Exit;
  B895:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v2 <= v4);
    if v5=0 then begin D.Step(924); goto B924 end else begin D.Step(907); goto B907 end;
  B907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(907); goto B907 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Global(14);
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(3) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 935;
    D.Invoke(D.Target(3),3);
    Exit;
  B935:
    begin D.Step(969); goto B969 end;
  B937:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(965); goto B965 end else begin D.Step(948); goto B948 end;
  B948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(Int64(v4)+2)] := 0;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+6)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(948); goto B948 end else begin D.Step(965); goto B965 end;
  B965:
    v1 := D.ExternalAddress(D.Target(1),5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(969); goto B969 end;
  B969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(5);
    PC := 977;
    D.Invoke(D.Target(1),2);
    Exit;
  B977:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Global(13)];
    D.ResultWord(v3);
    PC := 982;
    D.Enter(2,D.Frame^);
    Exit;
  B982:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B983, B988, B989, B991, B992;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      983: goto B983;
      988: goto B988;
      989: goto B989;
      991: goto B991;
      992: goto B992;
    else D.Trap('invalid continuation') end;
  B983:
    D.Reserve(1);
    v1 := D.Words[D.Global(10)];
    if v1<>0 then begin D.ResultWord(1); begin D.Step(989); goto B989 end end else begin D.Step(988); goto B988 end;
  B988:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    begin D.Step(989); goto B989 end;
  B989:
    v1 := D.Argument();
    if v1=0 then begin D.Step(992); goto B992 end else begin D.Step(991); goto B991 end;
  B991:
    D.ReturnFrame();
    Exit;
  B992:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+2)] := 0;
    D.Words[D.Global(11)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1011, B1020, B1025, B1035, B1040, B1052, B1070, B1076, B1086, B1091;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1011: goto B1011;
      1020: goto B1020;
      1025: goto B1025;
      1035: goto B1035;
      1040: goto B1040;
      1052: goto B1052;
      1070: goto B1070;
      1076: goto B1076;
      1086: goto B1086;
      1091: goto B1091;
    else D.Trap('invalid continuation') end;
  B1011:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+4)] := v3;
    begin D.Step(1020); goto B1020 end;
  B1020:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1025); goto B1025 end;
  B1025:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1040); goto B1040 end else begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1020); goto B1020 end;
  B1040:
    v1 := D.Words[D.Global(14)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+5)] := v5;
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1091); goto B1091 end else begin D.Step(1052); goto B1052 end;
  B1052:
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Global(14)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) * (3));
    v7 := LongInt(Int64(3) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Check(D.Frame^+7);
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1070;
    D.Invoke(D.Target(3),1);
    Exit;
  B1070:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1076;
    D.Invoke(D.Target(7),1);
    Exit;
  B1076:
    v1 := D.Global(14);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) * (3));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 1086;
    D.Invoke(D.Target(3),3);
    Exit;
  B1086:
    v1 := D.Words[D.Global(13)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Global(14)] := v3;
    begin D.Step(1091); goto B1091 end;
  B1091:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B1092, B1102, B1106, B1108, B1113, B1122;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1092: goto B1092;
      1102: goto B1102;
      1106: goto B1106;
      1108: goto B1108;
      1113: goto B1113;
      1122: goto B1122;
    else D.Trap('invalid continuation') end;
  B1092:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(12)] := v2;
    v3 := D.Words[D.Global(14)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1106); goto B1106 end end else begin D.Step(1102); goto B1102 end;
  B1102:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Global(14)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 >= v3);
    D.ResultWord(v4);
    begin D.Step(1106); goto B1106 end;
  B1106:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1113); goto B1113 end else begin D.Step(1108); goto B1108 end;
  B1108:
    D.Words[D.Global(10)] := 1;
    D.Words[D.Global(11)] := 1;
    D.ReturnFrame();
    Exit;
  B1113:
    D.Words[D.Global(10)] := 0;
    v1 := D.Words[D.Global(14)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(12)];
    v4 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ResultWord(v4);
    PC := 1122;
    D.Enter(10,D.Frame^);
    Exit;
  B1122:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1123;
  begin
    case PC of
      1123: goto B1123;
    else D.Trap('invalid continuation') end;
  B1123:
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.Words[D.Global(10)] := 1;
    D.Words[D.Global(15)] := 65535;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    48..83: Routine11;
    84..261: Routine1;
    262..466: Routine9;
    498..628: Routine10;
    658..679: Routine2;
    680..717: Routine3;
    718..847: Routine4;
    852..982: Routine7;
    983..992: Routine5;
    1011..1091: Routine8;
    1092..1122: Routine6;
    1123..1123: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
