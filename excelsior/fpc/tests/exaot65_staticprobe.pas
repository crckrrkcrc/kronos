unit ExAot65_StaticProbe;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from tests/StaticProbe.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init65(var Image: TCodeModule);
procedure Run65(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init65(var Image: TCodeModule);
  const DataBytes: array[0..683] of Byte = (
    83,116,97,116,105,99,80,114,111,98,101,0,97,0,0,0,98,0,0,0,97,0,0,0,65,0,0,0,97,66,0,0,
    65,98,0,0,75,2,0,0,89,2,0,0,103,2,0,0,114,2,0,0,120,121,122,0,32,32,120,121,122,0,0,0,
    97,98,115,101,110,116,0,0,116,116,121,48,0,0,0,0,97,98,99,0,120,99,111,110,115,121,0,0,111,108,0,0,
    37,100,0,0,97,98,115,101,110,116,0,0,107,101,121,48,0,0,0,0,119,97,105,116,105,110,103,0,107,101,121,98,
    111,97,114,100,32,79,75,0,116,116,121,48,0,0,0,0,83,89,83,76,79,71,48,0,107,101,121,48,0,0,0,0,
    120,115,101,114,105,97,108,0,97,98,115,101,110,116,80,114,111,98,101,0,0,0,0,0,0,0,0,0,0,0,0,0,
    112,114,111,98,101,0,0,0,97,99,116,105,118,101,0,0,112,114,111,98,101,0,0,0,97,99,116,105,118,101,0,0,
    112,114,111,98,101,0,0,0,98,105,110,0,109,120,46,99,111,100,0,0,47,98,105,110,47,42,0,0,109,120,46,99,
    111,100,0,0,114,0,0,0,47,98,105,110,47,109,120,46,99,111,100,0,114,0,0,0,116,101,115,116,0,0,0,0,
    0,0,0,0,116,101,115,116,0,0,0,0,116,101,115,116,0,0,0,0,115,116,97,116,105,99,32,115,101,114,118,105,
    99,101,115,32,79,75,92,110,0,0,0,0,47,98,105,110,47,42,0,0,78,79,95,69,78,84,82,89,95,80,82,79,
    66,69,0,0,97,98,0,0,99,100,0,0,97,100,0,0,98,99,0,0,97,98,99,100,0,0,0,0,98,99,0,0,
    98,99,0,0,37,100,0,0,37,115,0,0,120,121,0,0,49,50,51,120,121,0,0,0,45,37,100,0,49,50,51,45,
    52,53,0,0,45,52,53,0,111,111,112,115,0,0,0,0,118,61,37,100,0,0,0,0,118,61,49,50,51,0,0,0,
    97,98,99,0,120,97,98,99,0,0,0,0,111,110,101,32,116,119,111,32,45,97,32,120,61,49,55,0,45,0,0,0,
    0,0,0,0,120,0,0,0,112,114,101,102,105,120,0,0,115,116,97,116,105,99,32,101,100,105,116,111,114,32,97,110,
    100,32,98,105,116,109,97,112,32,79,75,92,110,0,0,0,48,17,0,0,54,17,0,0,48,17,0,0,54,17,0,0,
    48,17,0,0,54,17,0,0,48,17,0,0,54,17,0,0,48,17,0,0,54,17,0,0,152,16,0,0,76,0,0,0,
    188,0,0,0,163,1,0,0,223,1,0,0,231,1,0,0,1,2,0,0,38,2,0,0,226,2,0,0,109,3,0,0,
    172,3,0,0,191,3,0,0,201,3,0,0,216,3,0,0,215,6,0,0,241,8,0,0,58,12,0,0,153,12,0,0,
    10,13,0,0,12,0,0,0,5,0,0,0,10,0,0,0,16,0,0,0,8,0,0,0,10,0,0,0,7,0,0,0,
    14,0,0,0,6,0,0,0,16,0,0,0);

  begin with Image do begin
    Name := 'StaticProbe'; Path := Name+'.pas';
    Pool := 142; Procs := 19; Code := Procs;
    Multi := 5; Extra := 61;
    Globals := 50; SetLength(Imports,31);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 77;
    Imports[1].Target := 67;
    Imports[2].Target := 66;
    Imports[3].Target := 68;
    Imports[4].Target := 128;
    Imports[5].Target := 43;
    Imports[6].Target := 33;
    Imports[7].Target := 34;
    Imports[8].Target := 45;
    Imports[9].Target := 64;
    Imports[10].Target := 72;
    Imports[11].Target := 63;
    Imports[12].Target := 62;
    Imports[13].Target := 61;
    Imports[14].Target := 75;
    Imports[15].Target := 48;
    Imports[16].Target := 46;
    Imports[17].Target := 37;
    Imports[18].Target := 73;
    Imports[19].Target := 39;
    Imports[20].Target := 59;
    Imports[21].Target := 42;
    Imports[22].Target := 50;
    Imports[23].Target := 76;
    Imports[24].Target := 47;
    Imports[25].Target := 58;
    Imports[26].Target := 36;
    Imports[27].Target := 41;
    Imports[28].Target := 8;
    Imports[29].Target := 6;
    Imports[30].Target := 7;
  end end;

procedure Run65(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B76, B97, B101, B106, B109, B110, B119, B120, B121, B127, B130, B133, B141, B148, B151, B154, B162, B165, B184, B187;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      76: goto B76;
      97: goto B97;
      101: goto B101;
      106: goto B106;
      109: goto B109;
      110: goto B110;
      119: goto B119;
      120: goto B120;
      121: goto B121;
      127: goto B127;
      130: goto B130;
      133: goto B133;
      141: goto B141;
      148: goto B148;
      151: goto B151;
      154: goto B154;
      162: goto B162;
      165: goto B165;
      184: goto B184;
      187: goto B187;
    else D.Trap('invalid continuation') end;
  B76:
    D.Reserve(1);
    v1 := D.Words[D.Global(6)];
    v2 := -(1);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Global(6)];
    v4 := LongInt(RorDWord(Cardinal(1),1 and 31));
    D.Words[D.Check(Int64(v3)+1)] := v4;
    v5 := D.Words[D.Global(6)];
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.ResultWord(v5);
    D.ResultWord(29);
    D.ResultWord(6);
    D.ResultWord(42);
    D.BitField(True);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    begin D.Step(97); goto B97 end;
  B97:
    D.ResultWord(29);
    D.ResultWord(6);
    D.BitField(False);
    begin D.Step(101); goto B101 end;
  B101:
    v1 := D.Argument();
    v2 := Ord(v1 <> 42);
    if v2=0 then begin D.Step(109); goto B109 end else begin D.Step(106); goto B106 end;
  B106:
    D.Trap('TRAP 72');
    Exit;
  B109:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1610612735);
    if v3=0 then begin D.ResultWord(0); begin D.Step(127); goto B127 end end else begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    begin D.Step(120); goto B120 end;
  B120:
    v1 := D.Argument();
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    begin D.Step(121); goto B121 end;
  B121:
    v1 := D.Argument();
    v2 := Ord(v1 = -2147483643);
    D.ResultWord(v2);
    begin D.Step(127); goto B127 end;
  B127:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(133); goto B133 end else begin D.Step(130); goto B130 end;
  B130:
    D.Trap('TRAP 72');
    Exit;
  B133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v1)+(34) div 32)]) shr (34 and 31)));
    if v2=0 then begin D.ResultWord(0); begin D.Step(148); goto B148 end end else begin D.Step(141); goto B141 end;
  B141:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(0=0);
    D.ResultWord(v2);
    begin D.Step(148); goto B148 end;
  B148:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(154); goto B154 end else begin D.Step(151); goto B151 end;
  B151:
    D.Trap('TRAP 72');
    Exit;
  B154:
    v1 := -(1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := 0;
    if (v1>=0) and (v1<35) then v3 := Ord(Odd(Cardinal(D.Words[D.Check(Int64(v2)+(v1) div 32)]) shr (v1 and 31)));
    if v3=0 then begin D.Step(165); goto B165 end else begin D.Step(162); goto B162 end;
  B162:
    D.Trap('TRAP 72');
    Exit;
  B165:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(32);
    D.ResultWord(32);
    D.ResultWord(v2);
    D.BitField(True);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(32);
    D.ResultWord(32);
    D.BitField(False);
    v4 := -(1);
    v5 := D.Argument();
    v6 := Ord(v5 <> v4);
    if v6=0 then begin D.Step(187); goto B187 end else begin D.Step(184); goto B184 end;
  B184:
    D.Trap('TRAP 72');
    Exit;
  B187:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B188, B242, B257, B269, B281, B285, B288, B291, B306, B318, B322, B325, B328, B340, B346, B358, B361, B370, B380, B386, B397, B400, B409, B415, B418;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      188: goto B188;
      242: goto B242;
      257: goto B257;
      269: goto B269;
      281: goto B281;
      285: goto B285;
      288: goto B288;
      291: goto B291;
      306: goto B306;
      318: goto B318;
      322: goto B322;
      325: goto B325;
      328: goto B328;
      340: goto B340;
      346: goto B346;
      358: goto B358;
      361: goto B361;
      370: goto B370;
      380: goto B380;
      386: goto B386;
      397: goto B397;
      400: goto B400;
      409: goto B409;
      415: goto B415;
      418: goto B418;
    else D.Trap('invalid continuation') end;
  B188:
    D.Reserve(2);
    v1 := D.Words[D.Global(7)];
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v2)+0)] := 64;
    v3 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v3)+1)] := 8;
    v4 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v4)+2)] := 2;
    v5 := D.Words[D.Global(7)];
    D.Words[D.Check(Int64(v5)+5)] := 1;
    v6 := D.Words[D.Global(7)];
    v7 := LongInt(Int64(v6) + (6));
    v8 := D.Words[D.Global(6)];
    D.Words[D.Check(Int64(v7)+0)] := v8;
    v9 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v9)+0)] := 0;
    v10 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v10)+1)] := 1;
    v11 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v11)+2)] := 1;
    v12 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v12)+4)] := 0;
    v13 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v13)+5)] := 0;
    v14 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v14)+6)] := 64;
    v15 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v15)+7)] := 8;
    v16 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v16)+8)] := 0;
    v17 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v17)+9)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 15;
    begin D.Step(242); goto B242 end;
  B242:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>15) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+4)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(242); goto B242 end else begin D.Step(257); goto B257 end;
  B257:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(30);
    D.ResultWord(7);
    D.ResultWord(34);
    D.ResultWord(7);
    PC := 269;
    D.Invoke(D.Target(27),8);
    Exit;
  B269:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = -1073741824);
    if v3=0 then begin D.ResultWord(0); begin D.Step(285); goto B285 end end else begin D.Step(281); goto B281 end;
  B281:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 7);
    D.ResultWord(v3);
    begin D.Step(285); goto B285 end;
  B285:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(291); goto B291 end else begin D.Step(288); goto B288 end;
  B288:
    D.Trap('TRAP 72');
    Exit;
  B291:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    v2 := D.Words[D.Global(9)];
    D.Store(v2);
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v3);
    D.ResultWord(31);
    D.ResultWord(7);
    D.ResultWord(33);
    D.ResultWord(7);
    PC := 306;
    D.Invoke(D.Target(27),8);
    Exit;
  B306:
    D.Release(1);
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1073741824);
    if v3=0 then begin D.ResultWord(0); begin D.Step(322); goto B322 end end else begin D.Step(318); goto B318 end;
  B318:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    begin D.Step(322); goto B322 end;
  B322:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(328); goto B328 end else begin D.Step(325); goto B325 end;
  B325:
    D.Trap('TRAP 72');
    Exit;
  B328:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    v3 := -(4);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(18);
    PC := 340;
    D.Invoke(D.Target(27),8);
    Exit;
  B340:
    D.Release(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 7;
    begin D.Step(346); goto B346 end;
  B346:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (v2));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord((Cardinal(2)<32) and Odd(Cardinal(v4) shr (2 and 31)));
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(361); goto B361 end else begin D.Step(358); goto B358 end;
  B358:
    D.Trap('TRAP 72');
    Exit;
  B361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(346); goto B346 end else begin D.Step(370); goto B370 end;
  B370:
    v1 := D.Words[D.Global(9)];
    D.Store(v1);
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(0);
    D.ResultWord(2);
    D.ResultWord(7);
    PC := 380;
    D.Invoke(D.Target(27),8);
    Exit;
  B380:
    D.Release(1);
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 7;
    begin D.Step(386); goto B386 end;
  B386:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (v2));
    if (v3<0) or (v3>15) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord((Cardinal(2)<32) and Odd(Cardinal(v4) shr (2 and 31)));
    if v5=0 then begin D.Step(400); goto B400 end else begin D.Step(397); goto B397 end;
  B397:
    D.Trap('TRAP 72');
    Exit;
  B400:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(386); goto B386 end else begin D.Step(409); goto B409 end;
  B409:
    v1 := D.ExternalWord(D.Target(31),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(418); goto B418 end else begin D.Step(415); goto B415 end;
  B415:
    D.Trap('TRAP 72');
    Exit;
  B418:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B419, B432, B435, B446, B471;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      419: goto B419;
      432: goto B432;
      435: goto B435;
      446: goto B446;
      471: goto B471;
    else D.Trap('invalid continuation') end;
  B419:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 27);
    if v6=0 then begin D.Step(435); goto B435 end else begin D.Step(432); goto B432 end;
  B432:
    D.Trap('TRAP 72');
    Exit;
  B435:
    D.Words[D.Check(D.Frame^+9)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(471); goto B471 end else begin D.Step(446); goto B446 end;
  B446:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>63) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Bytes[D.ByteIndex(v3,v6)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v8);
    v9 := D.Global(11);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+9)];
    v11 := LongInt(Int64(v10) + (1));
    D.Words[D.Check(D.Frame^+9)] := v11;
    v12 := D.Words[D.Check(D.Frame^+10)];
    v13 := Ord(v11 > v12);
    if v13=0 then begin D.Step(446); goto B446 end else begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Global(10)];
    v2 := D.Words[D.Global(11)];
    if (v2<0) or (v2>63) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B479;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      479: goto B479;
    else D.Trap('invalid continuation') end;
  B479:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := LongInt(Int64(v3) - (v4));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B487, B498, B501;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      487: goto B487;
      498: goto B498;
      501: goto B501;
    else D.Trap('invalid continuation') end;
  B487:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 27);
    if v5=0 then begin D.Step(501); goto B501 end else begin D.Step(498); goto B498 end;
  B498:
    D.Trap('TRAP 72');
    Exit;
  B501:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>4) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    if (v5<0) or (v5>4) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    v7 := LongInt(Int64(v3) - (v6));
    D.ResultWord(v7);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B513, B524, B527;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      513: goto B513;
      524: goto B524;
      527: goto B527;
    else D.Trap('invalid continuation') end;
  B513:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 <> 27);
    if v5=0 then begin D.Step(527); goto B527 end else begin D.Step(524); goto B524 end;
  B524:
    D.Trap('TRAP 72');
    Exit;
  B527:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>4) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Global(12)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    if (v5<0) or (v5>4) then D.Trap('range');
    v6 := D.Words[D.Global(12)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (v7<0) or (v7>4) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v6)+(v7))];
    D.Words[D.Check(Int64(v4)+(v5))] := v8;
    v9 := D.Words[D.Global(12)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    if (v10<0) or (v10>4) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v9)+(v10))] := v11;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B550, B560, B584, B587, B599, B601, B613, B615, B624, B626, B635, B637, B641, B648, B654, B660, B666, B670, B673, B676, B685, B696, B700, B703, B714, B718, B721, B732, B734, B737;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      550: goto B550;
      560: goto B560;
      584: goto B584;
      587: goto B587;
      599: goto B599;
      601: goto B601;
      613: goto B613;
      615: goto B615;
      624: goto B624;
      626: goto B626;
      635: goto B635;
      637: goto B637;
      641: goto B641;
      648: goto B648;
      654: goto B654;
      660: goto B660;
      666: goto B666;
      670: goto B670;
      673: goto B673;
      676: goto B676;
      685: goto B685;
      696: goto B696;
      700: goto B700;
      703: goto B703;
      714: goto B714;
      718: goto B718;
      721: goto B721;
      732: goto B732;
      734: goto B734;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B550:
    D.Reserve(3);
    v1 := D.Pool()+9;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 1;
    D.Words[D.Check(D.Frame^+5)] := 4;
    begin D.Step(560); goto B560 end;
  B560:
    v1 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v1)+0)] := 9;
    v2 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v2)+1)] := 3;
    v3 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v3)+2)] := 3;
    v4 := D.Words[D.Global(12)];
    v5 := -(5);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Global(12)];
    D.Words[D.Check(Int64(v6)+4)] := 2;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := Ord((v8>=0) and (v8<=3));
    D.ResultWord(v8);
    if v9=0 then begin D.Step(637); goto B637 end else begin D.Step(584); goto B584 end;
  B584:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B587:
    v1 := D.Token(0,5);
    v2 := D.Token(0,6);
    D.ResultWord(27);
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 599;
    D.Invoke(D.Target(17),1);
    Exit;
  B599:
    begin D.Step(641); goto B641 end;
  B601:
    v1 := D.Token(0,5);
    v2 := D.Token(0,6);
    D.ResultWord(27);
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 613;
    D.Invoke(D.Target(17),2);
    Exit;
  B613:
    begin D.Step(641); goto B641 end;
  B615:
    v1 := D.Words[D.Global(12)];
    v2 := D.Token(0,4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 624;
    D.Invoke(D.Target(17),3);
    Exit;
  B624:
    begin D.Step(641); goto B641 end;
  B626:
    v1 := D.Words[D.Global(12)];
    v2 := D.Token(0,4);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 635;
    D.Invoke(D.Target(17),4);
    Exit;
  B635:
    begin D.Step(641); goto B641 end;
  B637:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B641:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := -(5);
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.ResultWord(0); begin D.Step(670); goto B670 end end else begin D.Step(648); goto B648 end;
  B648:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(670); goto B670 end end else begin D.Step(654); goto B654 end;
  B654:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(670); goto B670 end end else begin D.Step(660); goto B660 end;
  B660:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(670); goto B670 end end else begin D.Step(666); goto B666 end;
  B666:
    v1 := D.Words[D.Global(12)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 9);
    D.ResultWord(v3);
    begin D.Step(670); goto B670 end;
  B670:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(676); goto B676 end else begin D.Step(673); goto B673 end;
  B673:
    D.Trap('TRAP 72');
    Exit;
  B676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(560); goto B560 end else begin D.Step(685); goto B685 end;
  B685:
    v1 := D.Pool()+3;
    v2 := D.Pool()+4;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 696;
    D.Invoke(D.Target(17),5);
    Exit;
  B696:
    v1 := D.Argument();
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(703); goto B703 end else begin D.Step(700); goto B700 end;
  B700:
    D.Trap('TRAP 72');
    Exit;
  B703:
    v1 := D.Pool()+5;
    v2 := D.Pool()+6;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 714;
    D.Invoke(D.Target(17),6);
    Exit;
  B714:
    v1 := D.Argument();
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(721); goto B721 end else begin D.Step(718); goto B718 end;
  B718:
    D.Trap('TRAP 72');
    Exit;
  B721:
    v1 := D.Pool()+7;
    v2 := D.Pool()+8;
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 732;
    D.Invoke(D.Target(17),7);
    Exit;
  B732:
    v1 := D.Argument();
    if v1=0 then begin D.Step(737); goto B737 end else begin D.Step(734); goto B734 end;
  B734:
    D.Trap('TRAP 72');
    Exit;
  B737:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B738, B750, B753, B756, B761, B766, B772, B777, B780, B785, B788, B791, B796, B799, B802, B804, B807, B811, B819, B823, B826, B830, B836, B840, B843, B846, B851, B859, B864, B870, B873, B876;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      738: goto B738;
      750: goto B750;
      753: goto B753;
      756: goto B756;
      761: goto B761;
      766: goto B766;
      772: goto B772;
      777: goto B777;
      780: goto B780;
      785: goto B785;
      788: goto B788;
      791: goto B791;
      796: goto B796;
      799: goto B799;
      802: goto B802;
      804: goto B804;
      807: goto B807;
      811: goto B811;
      819: goto B819;
      823: goto B823;
      826: goto B826;
      830: goto B830;
      836: goto B836;
      840: goto B840;
      843: goto B843;
      846: goto B846;
      851: goto B851;
      859: goto B859;
      864: goto B864;
      870: goto B870;
      873: goto B873;
      876: goto B876;
    else D.Trap('invalid continuation') end;
  B738:
    D.Reserve(2);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(21),4);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    if v3=0 then begin D.Step(753); goto B753 end else begin D.Step(750); goto B750 end;
  B750:
    D.Trap('TRAP 72');
    Exit;
  B753:
    PC := 756;
    D.Invoke(D.Target(18),1);
    Exit;
  B756:
    D.ResultWord(120);
    PC := 761;
    D.Invoke(D.Target(18),2);
    Exit;
  B761:
    D.ResultWord(122);
    PC := 766;
    D.Invoke(D.Target(18),2);
    Exit;
  B766:
    D.ResultWord(103);
    D.ResultWord(1);
    PC := 772;
    D.Invoke(D.Target(18),5);
    Exit;
  B772:
    D.ResultWord(103);
    PC := 777;
    D.Invoke(D.Target(18),10);
    Exit;
  B777:
    PC := 780;
    D.Invoke(D.Target(18),8);
    Exit;
  B780:
    v1 := D.Argument();
    v2 := Ord(v1 <> 120);
    if v2=0 then begin D.Step(788); goto B788 end else begin D.Step(785); goto B785 end;
  B785:
    D.Trap('TRAP 72');
    Exit;
  B788:
    PC := 791;
    D.Invoke(D.Target(18),7);
    Exit;
  B791:
    v1 := D.Argument();
    v2 := Ord(v1 <> 120);
    if v2=0 then begin D.Step(799); goto B799 end else begin D.Step(796); goto B796 end;
  B796:
    D.Trap('TRAP 72');
    Exit;
  B799:
    PC := 802;
    D.Invoke(D.Target(18),7);
    Exit;
  B802:
    v1 := D.Argument();
    if v1=0 then begin D.Step(807); goto B807 end else begin D.Step(804); goto B804 end;
  B804:
    D.Trap('TRAP 72');
    Exit;
  B807:
    D.ResultWord(0);
    PC := 811;
    D.Invoke(D.Target(19),4);
    Exit;
  B811:
    v1 := D.Pool()+13;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(3);
    PC := 819;
    D.Invoke(D.Target(19),6);
    Exit;
  B819:
    D.ResultWord(3);
    PC := 823;
    D.Invoke(D.Target(19),1);
    Exit;
  B823:
    PC := 826;
    D.Invoke(D.Target(19),2);
    Exit;
  B826:
    v1 := D.Argument();
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.ResultWord(0); begin D.Step(840); goto B840 end end else begin D.Step(830); goto B830 end;
  B830:
    v1 := D.ExternalWord(D.Target(19),3);
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(840); goto B840 end end else begin D.Step(836); goto B836 end;
  B836:
    v1 := D.ExternalWord(D.Target(19),2);
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(840); goto B840 end;
  B840:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(846); goto B846 end else begin D.Step(843); goto B843 end;
  B843:
    D.Trap('TRAP 72');
    Exit;
  B846:
    D.ResultWord(0);
    D.ResultWord(6);
    PC := 851;
    D.Invoke(D.Target(20),2);
    Exit;
  B851:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    PC := 859;
    D.Invoke(D.Target(19),8);
    Exit;
  B859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.ResultWord(0); begin D.Step(870); goto B870 end end else begin D.Step(864); goto B864 end;
  B864:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+14;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(870); goto B870 end;
  B870:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(876); goto B876 end else begin D.Step(873); goto B873 end;
  B873:
    D.Trap('TRAP 72');
    Exit;
  B876:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B877, B884, B888, B891, B896, B905, B913, B916, B919, B931;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      877: goto B877;
      884: goto B884;
      888: goto B888;
      891: goto B891;
      896: goto B896;
      905: goto B905;
      913: goto B913;
      916: goto B916;
      919: goto B919;
      931: goto B931;
    else D.Trap('invalid continuation') end;
  B877:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 884;
    D.Invoke(D.Target(13),8);
    Exit;
  B884:
    v1 := D.Words[D.Global(13)];
    v2 := D.Argument();
    v3 := Ord(v2 <> v1);
    if v3=0 then begin D.Step(891); goto B891 end else begin D.Step(888); goto B888 end;
  B888:
    D.Trap('TRAP 72');
    Exit;
  B891:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(913); goto B913 end end else begin D.Step(896); goto B896 end;
  B896:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := Ord(v3 = 12);
    if v4=0 then begin D.ResultWord(0); begin D.Step(913); goto B913 end end else begin D.Step(905); goto B905 end;
  B905:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(1))];
    v4 := Ord(v3 = 34);
    D.ResultWord(v4);
    begin D.Step(913); goto B913 end;
  B913:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(919); goto B919 end else begin D.Step(916); goto B916 end;
  B916:
    D.Trap('TRAP 72');
    Exit;
  B919:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Global(15)] := 1;
    v4 := D.Words[D.Global(14)];
    D.ResultWord(v4);
    PC := 931;
    D.Invoke(D.Target(12),4);
    Exit;
  B931:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (1<0) or (1>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(1))];
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Global(15)] := v5;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B940, B948, B951;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      940: goto B940;
      948: goto B948;
      951: goto B951;
    else D.Trap('invalid continuation') end;
  B940:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 17);
    if v4=0 then begin D.Step(951); goto B951 end else begin D.Step(948); goto B948 end;
  B948:
    D.Trap('TRAP 72');
    Exit;
  B951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+6)] := 77;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B959, B962, B965, B968;
  begin
    case PC of
      959: goto B959;
      962: goto B962;
      965: goto B965;
      968: goto B968;
    else D.Trap('invalid continuation') end;
  B959:
    PC := 962;
    D.Invoke(D.Target(7),3);
    Exit;
  B962:
    PC := 965;
    D.Invoke(D.Target(7),4);
    Exit;
  B965:
    PC := 968;
    D.Invoke(D.Target(7),6);
    Exit;
  B968:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B969, B978, B983;
  var v1, v2: LongInt;
  begin
    case PC of
      969: goto B969;
      978: goto B978;
      983: goto B983;
    else D.Trap('invalid continuation') end;
  B969:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.ResultWord(40);
    PC := 978;
    D.Invoke(D.Target(13),11);
    Exit;
  B978:
    D.ResultWord(80);
    PC := 983;
    D.Invoke(D.Target(7),4);
    Exit;
  B983:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B984, B1006, B1011, B1014, B1021, B1027, B1030, B1041, B1050, B1053, B1060, B1067, B1072, B1075, B1078, B1082, B1086, B1090, B1094, B1098, B1102, B1113, B1119, B1126, B1131, B1134, B1137, B1140, B1146, B1151, B1154, B1157, B1161, B1167, B1171, B1174, B1177, B1181, B1187, B1191, B1194, B1197, B1200, B1203, B1208, B1212, B1221, B1226, B1229, B1238, B1243, B1248, B1251, B1254, B1261, B1266, B1272, B1285, B1294, B1297, B1300, B1307, B1312, B1315, B1322, B1328, B1331, B1342, B1351, B1354, B1358, B1362, B1372, B1375, B1378, B1381, B1384, B1388, B1391, B1395, B1401, B1404, B1407, B1410, B1413, B1418, B1423, B1426, B1434, B1438, B1441, B1463, B1469, B1472, B1478, B1484;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      984: goto B984;
      1006: goto B1006;
      1011: goto B1011;
      1014: goto B1014;
      1021: goto B1021;
      1027: goto B1027;
      1030: goto B1030;
      1041: goto B1041;
      1050: goto B1050;
      1053: goto B1053;
      1060: goto B1060;
      1067: goto B1067;
      1072: goto B1072;
      1075: goto B1075;
      1078: goto B1078;
      1082: goto B1082;
      1086: goto B1086;
      1090: goto B1090;
      1094: goto B1094;
      1098: goto B1098;
      1102: goto B1102;
      1113: goto B1113;
      1119: goto B1119;
      1126: goto B1126;
      1131: goto B1131;
      1134: goto B1134;
      1137: goto B1137;
      1140: goto B1140;
      1146: goto B1146;
      1151: goto B1151;
      1154: goto B1154;
      1157: goto B1157;
      1161: goto B1161;
      1167: goto B1167;
      1171: goto B1171;
      1174: goto B1174;
      1177: goto B1177;
      1181: goto B1181;
      1187: goto B1187;
      1191: goto B1191;
      1194: goto B1194;
      1197: goto B1197;
      1200: goto B1200;
      1203: goto B1203;
      1208: goto B1208;
      1212: goto B1212;
      1221: goto B1221;
      1226: goto B1226;
      1229: goto B1229;
      1238: goto B1238;
      1243: goto B1243;
      1248: goto B1248;
      1251: goto B1251;
      1254: goto B1254;
      1261: goto B1261;
      1266: goto B1266;
      1272: goto B1272;
      1285: goto B1285;
      1294: goto B1294;
      1297: goto B1297;
      1300: goto B1300;
      1307: goto B1307;
      1312: goto B1312;
      1315: goto B1315;
      1322: goto B1322;
      1328: goto B1328;
      1331: goto B1331;
      1342: goto B1342;
      1351: goto B1351;
      1354: goto B1354;
      1358: goto B1358;
      1362: goto B1362;
      1372: goto B1372;
      1375: goto B1375;
      1378: goto B1378;
      1381: goto B1381;
      1384: goto B1384;
      1388: goto B1388;
      1391: goto B1391;
      1395: goto B1395;
      1401: goto B1401;
      1404: goto B1404;
      1407: goto B1407;
      1410: goto B1410;
      1413: goto B1413;
      1418: goto B1418;
      1423: goto B1423;
      1426: goto B1426;
      1434: goto B1434;
      1438: goto B1438;
      1441: goto B1441;
      1463: goto B1463;
      1469: goto B1469;
      1472: goto B1472;
      1478: goto B1478;
      1484: goto B1484;
    else D.Trap('invalid continuation') end;
  B984:
    D.Reserve(8);
    v1 := D.Reserve(25);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(15);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Pool()+16;
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 1006;
    D.Invoke(D.Target(1),47);
    Exit;
  B1006:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(1014); goto B1014 end else begin D.Step(1011); goto B1011 end;
  B1011:
    D.Trap('TRAP 72');
    Exit;
  B1014:
    v1 := D.Pool()+18;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1021;
    D.Invoke(D.Target(1),47);
    Exit;
  B1021:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1030); goto B1030 end else begin D.Step(1027); goto B1027 end;
  B1027:
    D.Trap('TRAP 72');
    Exit;
  B1030:
    v1 := D.Reserve(1);
    v2 := D.Check(D.Frame^+8);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1041;
    D.Invoke(D.Target(1),46);
    Exit;
  B1041:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1053); goto B1053 end else begin D.Step(1050); goto B1050 end;
  B1050:
    D.Trap('TRAP 72');
    Exit;
  B1053:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 = 80);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1072); goto B1072 end end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 = 24);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1072); goto B1072 end end else begin D.Step(1067); goto B1067 end;
  B1067:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(1072); goto B1072 end;
  B1072:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1078); goto B1078 end else begin D.Step(1075); goto B1075 end;
  B1075:
    D.Trap('TRAP 72');
    Exit;
  B1078:
    D.ResultWord(4);
    PC := 1082;
    D.Invoke(D.Target(1),37);
    Exit;
  B1082:
    D.ResultWord(2);
    PC := 1086;
    D.Invoke(D.Target(1),38);
    Exit;
  B1086:
    D.ResultWord(1);
    PC := 1090;
    D.Invoke(D.Target(1),28);
    Exit;
  B1090:
    D.ResultWord(1);
    PC := 1094;
    D.Invoke(D.Target(1),30);
    Exit;
  B1094:
    D.ResultWord(1);
    PC := 1098;
    D.Invoke(D.Target(1),29);
    Exit;
  B1098:
    D.ResultWord(0);
    PC := 1102;
    D.Invoke(D.Target(1),27);
    Exit;
  B1102:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ForwardWords(v1,v2,25);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1131); goto B1131 end end else begin D.Step(1113); goto B1113 end;
  B1113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1131); goto B1131 end end else begin D.Step(1119); goto B1119 end;
  B1119:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+22)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1131); goto B1131 end end else begin D.Step(1126); goto B1126 end;
  B1126:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+24)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(1131); goto B1131 end;
  B1131:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1137); goto B1137 end else begin D.Step(1134); goto B1134 end;
  B1134:
    D.Trap('TRAP 72');
    Exit;
  B1137:
    PC := 1140;
    D.Invoke(D.Target(1),39);
    Exit;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1151); goto B1151 end end else begin D.Step(1146); goto B1146 end;
  B1146:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(1151); goto B1151 end;
  B1151:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1157); goto B1157 end else begin D.Step(1154); goto B1154 end;
  B1154:
    D.Trap('TRAP 72');
    Exit;
  B1157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1161;
    D.Invoke(D.Target(1),40);
    Exit;
  B1161:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 4);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1171); goto B1171 end end else begin D.Step(1167); goto B1167 end;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+16)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1171); goto B1171 end;
  B1171:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1177); goto B1177 end else begin D.Step(1174); goto B1174 end;
  B1174:
    D.Trap('TRAP 72');
    Exit;
  B1177:
    D.ResultWord(8);
    PC := 1181;
    D.Invoke(D.Target(1),37);
    Exit;
  B1181:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1191); goto B1191 end end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 4);
    D.ResultWord(v3);
    begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1197); goto B1197 end else begin D.Step(1194); goto B1194 end;
  B1194:
    D.Trap('TRAP 72');
    Exit;
  B1197:
    PC := 1200;
    D.Invoke(D.Target(1),39);
    Exit;
  B1200:
    PC := 1203;
    D.Invoke(D.Target(1),9);
    Exit;
  B1203:
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 1208;
    D.Invoke(D.Target(1),8);
    Exit;
  B1208:
    D.ResultWord(0);
    PC := 1212;
    D.Invoke(D.Target(1),13);
    Exit;
  B1212:
    v1 := D.Pool()+20;
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 1221;
    D.Invoke(D.Target(1),6);
    Exit;
  B1221:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.Step(1229); goto B1229 end else begin D.Step(1226); goto B1226 end;
  B1226:
    D.Trap('TRAP 72');
    Exit;
  B1229:
    v1 := D.Pool()+21;
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(1);
    D.ResultWord(4);
    PC := 1238;
    D.Invoke(D.Target(1),6);
    Exit;
  B1238:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1=0 then begin D.ResultWord(0); begin D.Step(1248); goto B1248 end end else begin D.Step(1243); goto B1243 end;
  B1243:
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := Ord(v1 = 4);
    D.ResultWord(v2);
    begin D.Step(1248); goto B1248 end;
  B1248:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1254); goto B1254 end else begin D.Step(1251); goto B1251 end;
  B1251:
    D.Trap('TRAP 72');
    Exit;
  B1254:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 1261;
    D.Invoke(D.Target(1),2);
    Exit;
  B1261:
    D.ResultWord(101);
    PC := 1266;
    D.Invoke(D.Target(1),1);
    Exit;
  B1266:
    D.ResultWord(32);
    D.ResultWord(1);
    PC := 1272;
    D.Invoke(D.Target(1),11);
    Exit;
  B1272:
    v1 := D.Pool()+24;
    v2 := D.Reserve(0);
    D.Store(42);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1285;
    D.Invoke(D.Target(1),5);
    Exit;
  B1285:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(1),4);
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(1297); goto B1297 end else begin D.Step(1294); goto B1294 end;
  B1294:
    D.Trap('TRAP 72');
    Exit;
  B1297:
    PC := 1300;
    D.Invoke(D.Target(1),3);
    Exit;
  B1300:
    v1 := D.Pool()+25;
    D.ResultWord(v1);
    D.ResultWord(6);
    PC := 1307;
    D.Invoke(D.Target(2),18);
    Exit;
  B1307:
    v1 := D.ExternalWord(D.Target(2),2);
    if v1=0 then begin D.Step(1315); goto B1315 end else begin D.Step(1312); goto B1312 end;
  B1312:
    D.Trap('TRAP 72');
    Exit;
  B1315:
    v1 := D.Pool()+27;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1322;
    D.Invoke(D.Target(2),18);
    Exit;
  B1322:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1331); goto B1331 end else begin D.Step(1328); goto B1328 end;
  B1328:
    D.Trap('TRAP 72');
    Exit;
  B1331:
    v1 := D.Reserve(1);
    v2 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1342;
    D.Invoke(D.Target(2),17);
    Exit;
  B1342:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(2),4);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1354); goto B1354 end else begin D.Step(1351); goto B1351 end;
  B1351:
    D.Trap('TRAP 72');
    Exit;
  B1354:
    D.ResultWord(1);
    PC := 1358;
    D.Invoke(D.Target(2),9);
    Exit;
  B1358:
    D.ResultWord(0);
    PC := 1362;
    D.Invoke(D.Target(2),11);
    Exit;
  B1362:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v1,v2,15);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.ResultWord(0); begin D.Step(1375); goto B1375 end end else begin D.Step(1372); goto B1372 end;
  B1372:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1375); goto B1375 end;
  B1375:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1381); goto B1381 end else begin D.Step(1378); goto B1378 end;
  B1378:
    D.Trap('TRAP 72');
    Exit;
  B1381:
    PC := 1384;
    D.Invoke(D.Target(2),19);
    Exit;
  B1384:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    if v2=0 then begin D.Step(1391); goto B1391 end else begin D.Step(1388); goto B1388 end;
  B1388:
    D.Trap('TRAP 72');
    Exit;
  B1391:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1395;
    D.Invoke(D.Target(2),20);
    Exit;
  B1395:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1404); goto B1404 end end else begin D.Step(1401); goto B1401 end;
  B1401:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2=0);
    D.ResultWord(v3);
    begin D.Step(1404); goto B1404 end;
  B1404:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1410); goto B1410 end else begin D.Step(1407); goto B1407 end;
  B1407:
    D.Trap('TRAP 72');
    Exit;
  B1410:
    PC := 1413;
    D.Invoke(D.Target(2),19);
    Exit;
  B1413:
    D.ResultWord(20);
    PC := 1418;
    D.Invoke(D.Target(2),6);
    Exit;
  B1418:
    v1 := D.ExternalWord(D.Target(2),2);
    if v1=0 then begin D.Step(1426); goto B1426 end else begin D.Step(1423); goto B1423 end;
  B1423:
    D.Trap('TRAP 72');
    Exit;
  B1426:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 1434;
    D.Invoke(D.Target(12),1);
    Exit;
  B1434:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1441); goto B1441 end else begin D.Step(1438); goto B1438 end;
  B1438:
    D.Trap('TRAP 72');
    Exit;
  B1441:
    v1 := D.Reserve(2);
    v2 := D.Global(13);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Token(0,12);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Check(D.Frame^+11);
    v6 := -(1);
    D.ResultWord(1024);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2147483520);
    D.ResultWord(v6);
    PC := 1463;
    D.Invoke(D.Target(13),2);
    Exit;
  B1463:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1472); goto B1472 end else begin D.Step(1469); goto B1469 end;
  B1469:
    D.Trap('TRAP 72');
    Exit;
  B1472:
    D.ResultWord(2000);
    PC := 1478;
    D.Invoke(D.Target(2),6);
    Exit;
  B1478:
    v1 := D.ExternalWord(D.Target(2),2);
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 1487; Exit end else begin D.Step(1484); goto B1484 end;
  B1484:
    D.Trap('TRAP 72');
    Exit;
  end;
  procedure Routine13_1;
  label B1487, B1492, B1498, B1501, B1505, B1512, B1516, B1519, B1524, B1531, B1537, B1542, B1545, B1547, B1550, B1553, B1558, B1564, B1568, B1571, B1574, B1581, B1587, B1591, B1594, B1597, B1604, B1610, B1612, B1615, B1618, B1621, B1626, B1632, B1635, B1640, B1646, B1649, B1654, B1660, B1663, B1668, B1674, B1677, B1681, B1686, B1692, B1695, B1699, B1705, B1713, B1715, B1718, B1723, B1729, B1732, B1735, B1739, B1743, B1750;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1487: goto B1487;
      1492: goto B1492;
      1498: goto B1498;
      1501: goto B1501;
      1505: goto B1505;
      1512: goto B1512;
      1516: goto B1516;
      1519: goto B1519;
      1524: goto B1524;
      1531: goto B1531;
      1537: goto B1537;
      1542: goto B1542;
      1545: goto B1545;
      1547: goto B1547;
      1550: goto B1550;
      1553: goto B1553;
      1558: goto B1558;
      1564: goto B1564;
      1568: goto B1568;
      1571: goto B1571;
      1574: goto B1574;
      1581: goto B1581;
      1587: goto B1587;
      1591: goto B1591;
      1594: goto B1594;
      1597: goto B1597;
      1604: goto B1604;
      1610: goto B1610;
      1612: goto B1612;
      1615: goto B1615;
      1618: goto B1618;
      1621: goto B1621;
      1626: goto B1626;
      1632: goto B1632;
      1635: goto B1635;
      1640: goto B1640;
      1646: goto B1646;
      1649: goto B1649;
      1654: goto B1654;
      1660: goto B1660;
      1663: goto B1663;
      1668: goto B1668;
      1674: goto B1674;
      1677: goto B1677;
      1681: goto B1681;
      1686: goto B1686;
      1692: goto B1692;
      1695: goto B1695;
      1699: goto B1699;
      1705: goto B1705;
      1713: goto B1713;
      1715: goto B1715;
      1718: goto B1718;
      1723: goto B1723;
      1729: goto B1729;
      1732: goto B1732;
      1735: goto B1735;
      1739: goto B1739;
      1743: goto B1743;
      1750: goto B1750;
    else D.Trap('invalid continuation') end;
  B1487:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1492;
    D.Invoke(D.Target(2),1);
    Exit;
  B1492:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 80);
    if v2=0 then begin D.Step(1501); goto B1501 end else begin D.Step(1498); goto B1498 end;
  B1498:
    D.Trap('TRAP 72');
    Exit;
  B1501:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1505;
    D.Invoke(D.Target(12),4);
    Exit;
  B1505:
    v1 := D.Global(13);
    v2 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1512;
    D.Invoke(D.Target(13),3);
    Exit;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1519); goto B1519 end else begin D.Step(1516); goto B1516 end;
  B1516:
    D.Trap('TRAP 72');
    Exit;
  B1519:
    v1 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    PC := 1524;
    D.Invoke(D.Target(12),2);
    Exit;
  B1524:
    v1 := D.Pool()+29;
    D.ResultWord(v1);
    D.ResultWord(7);
    PC := 1531;
    D.Invoke(D.Target(1),4);
    Exit;
  B1531:
    D.ResultWord(3000);
    PC := 1537;
    D.Invoke(D.Target(2),6);
    Exit;
  B1537:
    v1 := D.ExternalWord(D.Target(2),2);
    if v1=0 then begin D.ResultWord(0); begin D.Step(1547); goto B1547 end end else begin D.Step(1542); goto B1542 end;
  B1542:
    PC := 1545;
    D.Invoke(D.Target(2),5);
    Exit;
  B1545:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(1547); goto B1547 end;
  B1547:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1553); goto B1553 end else begin D.Step(1550); goto B1550 end;
  B1550:
    D.Trap('TRAP 72');
    Exit;
  B1553:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1558;
    D.Invoke(D.Target(2),1);
    Exit;
  B1558:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 97);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1568); goto B1568 end end else begin D.Step(1564); goto B1564 end;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(1568); goto B1568 end;
  B1568:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1574); goto B1574 end else begin D.Step(1571); goto B1571 end;
  B1571:
    D.Trap('TRAP 72');
    Exit;
  B1574:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1581;
    D.Invoke(D.Target(2),2);
    Exit;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 98);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1591); goto B1591 end end else begin D.Step(1587); goto B1587 end;
  B1587:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 64);
    D.ResultWord(v2);
    begin D.Step(1591); goto B1591 end;
  B1591:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1597); goto B1597 end else begin D.Step(1594); goto B1594 end;
  B1594:
    D.Trap('TRAP 72');
    Exit;
  B1597:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1604;
    D.Invoke(D.Target(2),2);
    Exit;
  B1604:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 98);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1612); goto B1612 end end else begin D.Step(1610); goto B1610 end;
  B1610:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(1612); goto B1612 end;
  B1612:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1618); goto B1618 end else begin D.Step(1615); goto B1615 end;
  B1615:
    D.Trap('TRAP 72');
    Exit;
  B1618:
    PC := 1621;
    D.Invoke(D.Target(2),3);
    Exit;
  B1621:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1626;
    D.Invoke(D.Target(2),1);
    Exit;
  B1626:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 128);
    if v2=0 then begin D.Step(1635); goto B1635 end else begin D.Step(1632); goto B1632 end;
  B1632:
    D.Trap('TRAP 72');
    Exit;
  B1635:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1640;
    D.Invoke(D.Target(2),1);
    Exit;
  B1640:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 148);
    if v2=0 then begin D.Step(1649); goto B1649 end else begin D.Step(1646); goto B1646 end;
  B1646:
    D.Trap('TRAP 72');
    Exit;
  B1649:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1654;
    D.Invoke(D.Target(2),1);
    Exit;
  B1654:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 137);
    if v2=0 then begin D.Step(1663); goto B1663 end else begin D.Step(1660); goto B1660 end;
  B1660:
    D.Trap('TRAP 72');
    Exit;
  B1663:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1668;
    D.Invoke(D.Target(2),1);
    Exit;
  B1668:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 146);
    if v2=0 then begin D.Step(1677); goto B1677 end else begin D.Step(1674); goto B1674 end;
  B1674:
    D.Trap('TRAP 72');
    Exit;
  B1677:
    D.ResultWord(1);
    PC := 1681;
    D.Invoke(D.Target(2),15);
    Exit;
  B1681:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1686;
    D.Invoke(D.Target(2),1);
    Exit;
  B1686:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 225);
    if v2=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1692); goto B1692 end;
  B1692:
    D.Trap('TRAP 72');
    Exit;
  B1695:
    D.ResultWord(0);
    PC := 1699;
    D.Invoke(D.Target(2),15);
    Exit;
  B1699:
    v1 := D.Token(0,11);
    D.ResultWord(v1);
    PC := 1705;
    D.Invoke(D.Target(7),8);
    Exit;
  B1705:
    D.ResultWord(65392);
    D.ResultWord(48);
    PC := 1713;
    D.Invoke(D.Target(7),5);
    Exit;
  B1713:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1718); goto B1718 end else begin D.Step(1715); goto B1715 end;
  B1715:
    D.Trap('TRAP 72');
    Exit;
  B1718:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    PC := 1723;
    D.Invoke(D.Target(2),1);
    Exit;
  B1723:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 90);
    if v2=0 then begin D.Step(1732); goto B1732 end else begin D.Step(1729); goto B1729 end;
  B1729:
    D.Trap('TRAP 72');
    Exit;
  B1732:
    PC := 1735;
    D.Invoke(D.Target(2),4);
    Exit;
  B1735:
    D.ResultWord(0);
    PC := 1739;
    D.Invoke(D.Target(1),27);
    Exit;
  B1739:
    D.ResultWord(1);
    PC := 1743;
    D.Invoke(D.Target(1),28);
    Exit;
  B1743:
    v1 := D.Pool()+31;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 1750;
    D.Invoke(D.Target(1),4);
    Exit;
  B1750:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1751, B1780, B1782, B1785, B1796, B1799, B1812, B1817, B1824, B1829, B1833, B1836, B1839, B1849, B1853, B1856, B1872, B1877, B1883, B1887, B1890, B1893, B1901, B1907, B1910, B1913, B1931, B1933, B1936, B1946, B1948, B1951, B1961, B1963, B1966, B1970, B1975, B1979, B1982, B1985, B1988, B2006, B2008, B2011, B2018, B2021, B2030, B2032, B2035, B2042, B2045, B2050, B2068, B2070, B2073, B2081, B2085, B2088, B2091, B2096, B2107, B2109, B2112, B2120, B2123, B2126, B2129, B2154, B2156, B2159, B2165, B2168, B2176, B2178, B2181, B2189, B2192, B2199, B2204, B2207, B2210, B2218, B2222, B2225, B2242, B2246, B2249, B2253, B2255, B2258, B2262, B2264, B2267, B2271, B2273, B2276;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1751: goto B1751;
      1780: goto B1780;
      1782: goto B1782;
      1785: goto B1785;
      1796: goto B1796;
      1799: goto B1799;
      1812: goto B1812;
      1817: goto B1817;
      1824: goto B1824;
      1829: goto B1829;
      1833: goto B1833;
      1836: goto B1836;
      1839: goto B1839;
      1849: goto B1849;
      1853: goto B1853;
      1856: goto B1856;
      1872: goto B1872;
      1877: goto B1877;
      1883: goto B1883;
      1887: goto B1887;
      1890: goto B1890;
      1893: goto B1893;
      1901: goto B1901;
      1907: goto B1907;
      1910: goto B1910;
      1913: goto B1913;
      1931: goto B1931;
      1933: goto B1933;
      1936: goto B1936;
      1946: goto B1946;
      1948: goto B1948;
      1951: goto B1951;
      1961: goto B1961;
      1963: goto B1963;
      1966: goto B1966;
      1970: goto B1970;
      1975: goto B1975;
      1979: goto B1979;
      1982: goto B1982;
      1985: goto B1985;
      1988: goto B1988;
      2006: goto B2006;
      2008: goto B2008;
      2011: goto B2011;
      2018: goto B2018;
      2021: goto B2021;
      2030: goto B2030;
      2032: goto B2032;
      2035: goto B2035;
      2042: goto B2042;
      2045: goto B2045;
      2050: goto B2050;
      2068: goto B2068;
      2070: goto B2070;
      2073: goto B2073;
      2081: goto B2081;
      2085: goto B2085;
      2088: goto B2088;
      2091: goto B2091;
      2096: goto B2096;
      2107: goto B2107;
      2109: goto B2109;
      2112: goto B2112;
      2120: goto B2120;
      2123: goto B2123;
      2126: goto B2126;
      2129: goto B2129;
      2154: goto B2154;
      2156: goto B2156;
      2159: goto B2159;
      2165: goto B2165;
      2168: goto B2168;
      2176: goto B2176;
      2178: goto B2178;
      2181: goto B2181;
      2189: goto B2189;
      2192: goto B2192;
      2199: goto B2199;
      2204: goto B2204;
      2207: goto B2207;
      2210: goto B2210;
      2218: goto B2218;
      2222: goto B2222;
      2225: goto B2225;
      2242: goto B2242;
      2246: goto B2246;
      2249: goto B2249;
      2253: goto B2253;
      2255: goto B2255;
      2258: goto B2258;
      2262: goto B2262;
      2264: goto B2264;
      2267: goto B2267;
      2271: goto B2271;
      2273: goto B2273;
      2276: goto B2276;
    else D.Trap('invalid continuation') end;
  B1751:
    D.Reserve(9);
    v1 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+12)] := v3;
    D.ResultWord(65392);
    D.ResultWord(48);
    PC := 1780;
    D.Invoke(D.Target(7),5);
    Exit;
  B1780:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1785); goto B1785 end else begin D.Step(1782); goto B1782 end;
  B1782:
    D.Trap('TRAP 72');
    Exit;
  B1785:
    v1 := D.ExternalWord(D.Target(7),2);
    v2 := D.Bytes[D.ByteIndex(v1,65)];
    v3 := Ord(v2 <> 65);
    if v3=0 then begin D.Step(1799); goto B1799 end else begin D.Step(1796); goto B1796 end;
  B1796:
    D.Trap('TRAP 72');
    Exit;
  B1799:
    v1 := D.ExternalWord(D.Target(7),2);
    D.Bytes[D.ByteIndex(v1,65)] := Byte(66);
    D.ResultWord(65);
    PC := 1812;
    D.Invoke(D.Target(7),4);
    Exit;
  B1812:
    D.ResultWord(67);
    PC := 1817;
    D.Invoke(D.Target(7),4);
    Exit;
  B1817:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1824;
    D.Invoke(D.Target(7),2);
    Exit;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1833); goto B1833 end end else begin D.Step(1829); goto B1829 end;
  B1829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(1833); goto B1833 end;
  B1833:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1839); goto B1839 end else begin D.Step(1836); goto B1836 end;
  B1836:
    D.Trap('TRAP 72');
    Exit;
  B1839:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+6)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1849;
    D.Invoke(D.Target(7),2);
    Exit;
  B1849:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    if v2=0 then begin D.Step(1856); goto B1856 end else begin D.Step(1853); goto B1853 end;
  B1853:
    D.Trap('TRAP 72');
    Exit;
  B1856:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+6)] := 2;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    PC := 1872;
    D.Invoke(D.Target(7),2);
    Exit;
  B1872:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1887); goto B1887 end end else begin D.Step(1877); goto B1877 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 3);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1887); goto B1887 end end else begin D.Step(1883); goto B1883 end;
  B1883:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(1887); goto B1887 end;
  B1887:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1893); goto B1893 end else begin D.Step(1890); goto B1890 end;
  B1890:
    D.Trap('TRAP 72');
    Exit;
  B1893:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Bytes[D.ByteIndex(v1,1)];
    v3 := Ord(v2 = 66);
    if v3=0 then begin D.ResultWord(0); begin D.Step(1907); goto B1907 end end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord(v2 = 67);
    D.ResultWord(v3);
    begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1913); goto B1913 end else begin D.Step(1910); goto B1910 end;
  B1910:
    D.Trap('TRAP 72');
    Exit;
  B1913:
    v1 := D.ExternalWord(D.Target(7),2);
    D.Bytes[D.ByteIndex(v1,65)] := Byte(65);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Pool()+34;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 1931;
    D.Invoke(D.Target(9),13);
    Exit;
  B1931:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1936); goto B1936 end else begin D.Step(1933); goto B1933 end;
  B1933:
    D.Trap('TRAP 72');
    Exit;
  B1936:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Pool()+36;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    D.ResultWord(0);
    PC := 1946;
    D.Invoke(D.Target(9),13);
    Exit;
  B1946:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1951); goto B1951 end else begin D.Step(1948); goto B1948 end;
  B1948:
    D.Trap('TRAP 72');
    Exit;
  B1951:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Pool()+38;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 1961;
    D.Invoke(D.Target(9),13);
    Exit;
  B1961:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1966); goto B1966 end else begin D.Step(1963); goto B1963 end;
  B1963:
    D.Trap('TRAP 72');
    Exit;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1970;
    D.Invoke(D.Target(9),4);
    Exit;
  B1970:
    v1 := D.Argument();
    v2 := Ord(v1 = 128);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1982); goto B1982 end end else begin D.Step(1975); goto B1975 end;
  B1975:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1979;
    D.Invoke(D.Target(9),4);
    Exit;
  B1979:
    v1 := D.Argument();
    v2 := Ord(v1 = 128);
    D.ResultWord(v2);
    begin D.Step(1982); goto B1982 end;
  B1982:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1988); goto B1988 end else begin D.Step(1985); goto B1985 end;
  B1985:
    D.Trap('TRAP 72');
    Exit;
  B1988:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 7;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+6)] := 1;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2006;
    D.Invoke(D.Target(9),22);
    Exit;
  B2006:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2011); goto B2011 end else begin D.Step(2008); goto B2008 end;
  B2008:
    D.Trap('TRAP 72');
    Exit;
  B2011:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(1),5);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2021); goto B2021 end else begin D.Step(2018); goto B2018 end;
  B2018:
    D.Trap('TRAP 72');
    Exit;
  B2021:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(D.Frame^+10);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2030;
    D.Invoke(D.Target(9),22);
    Exit;
  B2030:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2035); goto B2035 end else begin D.Step(2032); goto B2032 end;
  B2032:
    D.Trap('TRAP 72');
    Exit;
  B2035:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.ExternalWord(D.Target(2),4);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2045); goto B2045 end else begin D.Step(2042); goto B2042 end;
  B2042:
    D.Trap('TRAP 72');
    Exit;
  B2045:
    D.ResultWord(88);
    PC := 2050;
    D.Invoke(D.Target(7),4);
    Exit;
  B2050:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := -(1);
    D.Words[D.Check(Int64(v3)+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v5)+4)] := v6;
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2068;
    D.Invoke(D.Target(9),22);
    Exit;
  B2068:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2073); goto B2073 end else begin D.Step(2070); goto B2070 end;
  B2070:
    D.Trap('TRAP 72');
    Exit;
  B2073:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 88);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2085); goto B2085 end end else begin D.Step(2081); goto B2081 end;
  B2081:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(2085); goto B2085 end;
  B2085:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2091); goto B2091 end else begin D.Step(2088); goto B2088 end;
  B2088:
    D.Trap('TRAP 72');
    Exit;
  B2091:
    D.ResultWord(89);
    PC := 2096;
    D.Invoke(D.Target(7),4);
    Exit;
  B2096:
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(3);
    D.ResultWord(v3);
    PC := 2107;
    D.Invoke(D.Target(9),20);
    Exit;
  B2107:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2112); goto B2112 end else begin D.Step(2109); goto B2109 end;
  B2109:
    D.Trap('TRAP 72');
    Exit;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Bytes[D.ByteIndex(v1,3)];
    v3 := Ord(v2 = 89);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2123); goto B2123 end end else begin D.Step(2120); goto B2120 end;
  B2120:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    D.ResultWord(v2);
    begin D.Step(2123); goto B2123 end;
  B2123:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2129); goto B2129 end else begin D.Step(2126); goto B2126 end;
  B2126:
    D.Trap('TRAP 72');
    Exit;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Pool()+40;
    D.ForwardWords(v2,v3,2);
    v4 := D.Words[D.Check(D.Frame^+11)];
    D.Bytes[D.ByteIndex(v4,7)] := Byte(30);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+6)] := 7;
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v6)+5)] := 1;
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2154;
    D.Invoke(D.Target(9),22);
    Exit;
  B2154:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2159); goto B2159 end else begin D.Step(2156); goto B2156 end;
  B2156:
    D.Trap('TRAP 72');
    Exit;
  B2159:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 8);
    if v3=0 then begin D.Step(2168); goto B2168 end else begin D.Step(2165); goto B2165 end;
  B2165:
    D.Trap('TRAP 72');
    Exit;
  B2168:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 8;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2176;
    D.Invoke(D.Target(9),22);
    Exit;
  B2176:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2181); goto B2181 end else begin D.Step(2178); goto B2178 end;
  B2178:
    D.Trap('TRAP 72');
    Exit;
  B2181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := Ord(v2 <> 19200);
    if v3=0 then begin D.Step(2192); goto B2192 end else begin D.Step(2189); goto B2189 end;
  B2189:
    D.Trap('TRAP 72');
    Exit;
  B2192:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 = 17);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2204); goto B2204 end end else begin D.Step(2199); goto B2199 end;
  B2199:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 = 19);
    D.ResultWord(v3);
    begin D.Step(2204); goto B2204 end;
  B2204:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2210); goto B2210 end else begin D.Step(2207); goto B2207 end;
  B2207:
    D.Trap('TRAP 72');
    Exit;
  B2210:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 11;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2218;
    D.Invoke(D.Target(9),22);
    Exit;
  B2218:
    v1 := D.Argument();
    v2 := Ord(v1 = 0);
    if v2=0 then begin D.Step(2225); goto B2225 end else begin D.Step(2222); goto B2222 end;
  B2222:
    D.Trap('TRAP 72');
    Exit;
  B2225:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+5)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+6)] := 1;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2242;
    D.Invoke(D.Target(9),22);
    Exit;
  B2242:
    v1 := D.Argument();
    v2 := Ord(v1 = 0);
    if v2=0 then begin D.Step(2249); goto B2249 end else begin D.Step(2246); goto B2246 end;
  B2246:
    D.Trap('TRAP 72');
    Exit;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2253;
    D.Invoke(D.Target(9),14);
    Exit;
  B2253:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2258); goto B2258 end else begin D.Step(2255); goto B2255 end;
  B2255:
    D.Trap('TRAP 72');
    Exit;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2262;
    D.Invoke(D.Target(9),14);
    Exit;
  B2262:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2267); goto B2267 end else begin D.Step(2264); goto B2264 end;
  B2264:
    D.Trap('TRAP 72');
    Exit;
  B2267:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2271;
    D.Invoke(D.Target(9),14);
    Exit;
  B2271:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2276); goto B2276 end else begin D.Step(2273); goto B2273 end;
  B2273:
    D.Trap('TRAP 72');
    Exit;
  B2276:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2281;
    D.Invoke(D.Target(9),22);
    Exit;
  end;
  procedure Routine14_1;
  label B2281, B2285, B2288;
  var v1, v2: LongInt;
  begin
    case PC of
      2281: goto B2281;
      2285: goto B2285;
      2288: goto B2288;
    else D.Trap('invalid continuation') end;
  B2281:
    v1 := D.Argument();
    v2 := Ord(v1 = 0);
    if v2=0 then begin D.Step(2288); goto B2288 end else begin D.Step(2285); goto B2285 end;
  B2285:
    D.Trap('TRAP 72');
    Exit;
  B2288:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B2289, B2328, B2336, B2341, B2344, B2374, B2382, B2389, B2397, B2400, B2403, B2419, B2427, B2430, B2442, B2447, B2454, B2457, B2460, B2470, B2476, B2479, B2488, B2494, B2497, B2501, B2503, B2506, B2515, B2522, B2525, B2528, B2533, B2536, B2539, B2550, B2552, B2555, B2559, B2562, B2565, B2569, B2577, B2581, B2584, B2589, B2591, B2594, B2597, B2605, B2613, B2615, B2618, B2623, B2626, B2634, B2640, B2643, B2648, B2654, B2656, B2659, B2663, B2665, B2668, B2679, B2681, B2684, B2696, B2698, B2701, B2706, B2709, B2713, B2715, B2718, B2722, B2724, B2727, B2737, B2741, B2744, B2747, B2751, B2765, B2773, B2776, B2781, B2786, B2799, B2804, B2809, B2811, B2814, B2817, B2825;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2289: goto B2289;
      2328: goto B2328;
      2336: goto B2336;
      2341: goto B2341;
      2344: goto B2344;
      2374: goto B2374;
      2382: goto B2382;
      2389: goto B2389;
      2397: goto B2397;
      2400: goto B2400;
      2403: goto B2403;
      2419: goto B2419;
      2427: goto B2427;
      2430: goto B2430;
      2442: goto B2442;
      2447: goto B2447;
      2454: goto B2454;
      2457: goto B2457;
      2460: goto B2460;
      2470: goto B2470;
      2476: goto B2476;
      2479: goto B2479;
      2488: goto B2488;
      2494: goto B2494;
      2497: goto B2497;
      2501: goto B2501;
      2503: goto B2503;
      2506: goto B2506;
      2515: goto B2515;
      2522: goto B2522;
      2525: goto B2525;
      2528: goto B2528;
      2533: goto B2533;
      2536: goto B2536;
      2539: goto B2539;
      2550: goto B2550;
      2552: goto B2552;
      2555: goto B2555;
      2559: goto B2559;
      2562: goto B2562;
      2565: goto B2565;
      2569: goto B2569;
      2577: goto B2577;
      2581: goto B2581;
      2584: goto B2584;
      2589: goto B2589;
      2591: goto B2591;
      2594: goto B2594;
      2597: goto B2597;
      2605: goto B2605;
      2613: goto B2613;
      2615: goto B2615;
      2618: goto B2618;
      2623: goto B2623;
      2626: goto B2626;
      2634: goto B2634;
      2640: goto B2640;
      2643: goto B2643;
      2648: goto B2648;
      2654: goto B2654;
      2656: goto B2656;
      2659: goto B2659;
      2663: goto B2663;
      2665: goto B2665;
      2668: goto B2668;
      2679: goto B2679;
      2681: goto B2681;
      2684: goto B2684;
      2696: goto B2696;
      2698: goto B2698;
      2701: goto B2701;
      2706: goto B2706;
      2709: goto B2709;
      2713: goto B2713;
      2715: goto B2715;
      2718: goto B2718;
      2722: goto B2722;
      2724: goto B2724;
      2727: goto B2727;
      2737: goto B2737;
      2741: goto B2741;
      2744: goto B2744;
      2747: goto B2747;
      2751: goto B2751;
      2765: goto B2765;
      2773: goto B2773;
      2776: goto B2776;
      2781: goto B2781;
      2786: goto B2786;
      2799: goto B2799;
      2804: goto B2804;
      2809: goto B2809;
      2811: goto B2811;
      2814: goto B2814;
      2817: goto B2817;
      2825: goto B2825;
    else D.Trap('invalid continuation') end;
  B2289:
    D.Reserve(17);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    v1 := D.Reserve(8);
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Reserve(14);
    D.Words[D.Check(D.Frame^+13)] := v2;
    D.Words[D.Check(D.Frame^+15)] := 2147483520;
    D.Words[D.Check(D.Frame^+16)] := 2147483520;
    v3 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+17)] := v3;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    v4 := -(1);
    D.Words[D.Check(D.Frame^+19)] := v4;
    v5 := D.Check(D.Frame^+5);
    D.ResultWord(v5);
    PC := 2328;
    D.Invoke(D.Target(10),7);
    Exit;
  B2328:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2336;
    D.Invoke(D.Target(10),25);
    Exit;
  B2336:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2344); goto B2344 end else begin D.Step(2341); goto B2341 end;
  B2341:
    D.Trap('TRAP 72');
    Exit;
  B2344:
    v1 := D.Reserve(4);
    v2 := D.Check(D.Frame^+4);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.ExternalWord(D.Target(10),6);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Pool()+42;
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.Words[D.Check(Int64(v1)+2)] := 11;
    v5 := D.Pool()+45;
    v6 := D.Pool()+46;
    D.ResultWord(v5);
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v6);
    D.ResultWord(0);
    PC := 2374;
    D.Invoke(D.Target(10),2);
    Exit;
  B2374:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2397); goto B2397 end end else begin D.Step(2382); goto B2382 end;
  B2382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(10),5);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.ResultWord(0); begin D.Step(2397); goto B2397 end end else begin D.Step(2389); goto B2389 end;
  B2389:
    v1 := D.ExternalWord(D.Target(10),4);
    v2 := D.Pool()+47;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    D.ResultWord(v5);
    begin D.Step(2397); goto B2397 end;
  B2397:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2400); goto B2400 end;
  B2400:
    D.Trap('TRAP 72');
    Exit;
  B2403:
    v1 := D.ExternalWord(D.Target(10),6);
    D.Store(v1);
    v2 := D.Pool()+48;
    v3 := D.Pool()+50;
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(1);
    PC := 2419;
    D.Invoke(D.Target(10),20);
    Exit;
  B2419:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2430); goto B2430 end else begin D.Step(2427); goto B2427 end;
  B2427:
    D.Trap('TRAP 72');
    Exit;
  B2430:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Pool()+52;
    v3 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 2442;
    D.Invoke(D.Target(10),21);
    Exit;
  B2442:
    v1 := D.ExternalWord(D.Target(10),2);
    if v1=0 then begin D.ResultWord(0); begin D.Step(2454); goto B2454 end end else begin D.Step(2447); goto B2447 end;
  B2447:
    v1 := D.Pool()+54;
    v2 := D.Words[D.Check(D.Frame^+18)];
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(2454); goto B2454 end;
  B2454:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2460); goto B2460 end else begin D.Step(2457); goto B2457 end;
  B2457:
    D.Trap('TRAP 72');
    Exit;
  B2460:
    v1 := D.ExternalWord(D.Target(10),6);
    v2 := D.Pool()+56;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 2470;
    D.Invoke(D.Target(10),24);
    Exit;
  B2470:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2479); goto B2479 end else begin D.Step(2476); goto B2476 end;
  B2476:
    D.Trap('TRAP 72');
    Exit;
  B2479:
    v1 := D.Check(D.Frame^+7);
    v2 := D.ExternalWord(D.Target(10),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2488;
    D.Invoke(D.Target(10),9);
    Exit;
  B2488:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2497); goto B2497 end else begin D.Step(2494); goto B2494 end;
  B2494:
    D.Trap('TRAP 72');
    Exit;
  B2497:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2501;
    D.Invoke(D.Target(12),12);
    Exit;
  B2501:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2506); goto B2506 end else begin D.Step(2503); goto B2503 end;
  B2503:
    D.Trap('TRAP 72');
    Exit;
  B2506:
    v1 := D.Check(D.Frame^+7);
    v2 := D.ExternalWord(D.Target(10),6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2515;
    D.Invoke(D.Target(10),10);
    Exit;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.ExternalWord(D.Target(12),2);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(2525); goto B2525 end else begin D.Step(2522); goto B2522 end;
  B2522:
    D.Trap('TRAP 72');
    Exit;
  B2525:
    PC := 2528;
    D.Invoke(D.Target(9),7);
    Exit;
  B2528:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    PC := 2533;
    D.Invoke(D.Target(9),3);
    Exit;
  B2533:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2539); goto B2539 end else begin D.Step(2536); goto B2536 end;
  B2536:
    D.Trap('TRAP 72');
    Exit;
  B2539:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+10);
    v3 := D.Pool()+58;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(3);
    D.ResultWord(0);
    PC := 2550;
    D.Invoke(D.Target(9),11);
    Exit;
  B2550:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2555); goto B2555 end else begin D.Step(2552); goto B2552 end;
  B2552:
    D.Trap('TRAP 72');
    Exit;
  B2555:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2559;
    D.Invoke(D.Target(9),3);
    Exit;
  B2559:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2565); goto B2565 end else begin D.Step(2562); goto B2562 end;
  B2562:
    D.Trap('TRAP 72');
    Exit;
  B2565:
    D.ResultWord(1);
    PC := 2569;
    D.Invoke(D.Target(14),8);
    Exit;
  B2569:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+14);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2577;
    D.Invoke(D.Target(9),19);
    Exit;
  B2577:
    v1 := D.Argument();
    v2 := Ord(v1 = 0);
    if v2=0 then begin D.Step(2584); goto B2584 end else begin D.Step(2581); goto B2581 end;
  B2581:
    D.Trap('TRAP 72');
    Exit;
  B2584:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.ResultWord(0); begin D.Step(2591); goto B2591 end end else begin D.Step(2589); goto B2589 end;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2591); goto B2591 end;
  B2591:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2597); goto B2597 end else begin D.Step(2594); goto B2594 end;
  B2594:
    D.Trap('TRAP 72');
    Exit;
  B2597:
    D.ResultWord(65536);
    PC := 2605;
    D.Invoke(D.Target(14),8);
    Exit;
  B2605:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+14);
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2613;
    D.Invoke(D.Target(9),19);
    Exit;
  B2613:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2618); goto B2618 end else begin D.Step(2615); goto B2615 end;
  B2615:
    D.Trap('TRAP 72');
    Exit;
  B2618:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(2626); goto B2626 end else begin D.Step(2623); goto B2623 end;
  B2623:
    D.Trap('TRAP 72');
    Exit;
  B2626:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Cardinal(v2) shl (4 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 2634;
    D.Invoke(D.Target(14),5);
    Exit;
  B2634:
    v1 := D.ExternalWord(D.Target(14),2);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2643); goto B2643 end else begin D.Step(2640); goto B2640 end;
  B2640:
    D.Trap('TRAP 72');
    Exit;
  B2643:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2648;
    D.Invoke(D.Target(9),30);
    Exit;
  B2648:
    v1 := D.Check(D.Frame^+11);
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2654;
    D.Invoke(D.Target(9),31);
    Exit;
  B2654:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2659); goto B2659 end else begin D.Step(2656); goto B2656 end;
  B2656:
    D.Trap('TRAP 72');
    Exit;
  B2659:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2663;
    D.Invoke(D.Target(9),14);
    Exit;
  B2663:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2668); goto B2668 end else begin D.Step(2665); goto B2665 end;
  B2665:
    D.Trap('TRAP 72');
    Exit;
  B2668:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Check(D.Frame^+11);
    v3 := D.Pool()+59;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(0);
    PC := 2679;
    D.Invoke(D.Target(9),11);
    Exit;
  B2679:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2684); goto B2684 end else begin D.Step(2681); goto B2681 end;
  B2681:
    D.Trap('TRAP 72');
    Exit;
  B2684:
    D.Words[D.Check(D.Frame^+6)] := 4;
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(v3);
    PC := 2696;
    D.Invoke(D.Target(9),20);
    Exit;
  B2696:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2701); goto B2701 end else begin D.Step(2698); goto B2698 end;
  B2698:
    D.Trap('TRAP 72');
    Exit;
  B2701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(2709); goto B2709 end else begin D.Step(2706); goto B2706 end;
  B2706:
    D.Trap('TRAP 72');
    Exit;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2713;
    D.Invoke(D.Target(9),14);
    Exit;
  B2713:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2718); goto B2718 end else begin D.Step(2715); goto B2715 end;
  B2715:
    D.Trap('TRAP 72');
    Exit;
  B2718:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2722;
    D.Invoke(D.Target(9),14);
    Exit;
  B2722:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2727); goto B2727 end else begin D.Step(2724); goto B2724 end;
  B2724:
    D.Trap('TRAP 72');
    Exit;
  B2727:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Pool()+61;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(1);
    PC := 2737;
    D.Invoke(D.Target(8),1);
    Exit;
  B2737:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2741;
    D.Invoke(D.Target(8),5);
    Exit;
  B2741:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2747); goto B2747 end else begin D.Step(2744); goto B2744 end;
  B2744:
    D.Trap('TRAP 72');
    Exit;
  B2747:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 2751;
    D.Invoke(D.Target(8),6);
    Exit;
  B2751:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Check(D.Frame^+16);
    v3 := D.Pool()+63;
    v4 := D.Pool()+65;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2765;
    D.Invoke(D.Target(5),46);
    Exit;
  B2765:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2776); goto B2776 end else begin D.Step(2773); goto B2773 end;
  B2773:
    D.Trap('TRAP 72');
    Exit;
  B2776:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 2781;
    D.Invoke(D.Target(5),3);
    Exit;
  B2781:
    v1 := D.Check(D.Frame^+15);
    D.ResultWord(v1);
    PC := 2786;
    D.Invoke(D.Target(8),16);
    Exit;
  B2786:
    v1 := D.Check(D.Frame^+16);
    v2 := D.Pool()+66;
    v3 := D.Pool()+69;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(11);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2799;
    D.Invoke(D.Target(5),1);
    Exit;
  B2799:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.ResultWord(0); begin D.Step(2811); goto B2811 end end else begin D.Step(2804); goto B2804 end;
  B2804:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 2809;
    D.Invoke(D.Target(5),18);
    Exit;
  B2809:
    v1 := D.Argument();
    v2 := Ord(v1 > 0);
    D.ResultWord(v2);
    begin D.Step(2811); goto B2811 end;
  B2811:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2817); goto B2817 end else begin D.Step(2814); goto B2814 end;
  B2814:
    D.Trap('TRAP 72');
    Exit;
  B2817:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 2825;
    D.Invoke(D.Target(5),30);
    Exit;
  B2825:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.ResultWord(0); begin PC := 2835; Exit end end else begin PC := 2830; Exit end;
  end;
  procedure Routine15_1;
  label B2830, B2835, B2838, B2841, B2852, B2857, B2859, B2862, B2865, B2870, B2875, B2881, B2884, B2887, B2911, B2915, B2918, B2928, B2930, B2933, B2941, B2943, B2946, B2953, B2956, B2963, B2965, B2968, B2972, B2974, B2977, B2985, B2989, B2992, B3000, B3004, B3007, B3044, B3050, B3053, B3058, B3063, B3066, B3070, B3074, B3080, B3084, B3088, B3091, B3094, B3101, B3105, B3108, B3113, B3118, B3129;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2830: goto B2830;
      2835: goto B2835;
      2838: goto B2838;
      2841: goto B2841;
      2852: goto B2852;
      2857: goto B2857;
      2859: goto B2859;
      2862: goto B2862;
      2865: goto B2865;
      2870: goto B2870;
      2875: goto B2875;
      2881: goto B2881;
      2884: goto B2884;
      2887: goto B2887;
      2911: goto B2911;
      2915: goto B2915;
      2918: goto B2918;
      2928: goto B2928;
      2930: goto B2930;
      2933: goto B2933;
      2941: goto B2941;
      2943: goto B2943;
      2946: goto B2946;
      2953: goto B2953;
      2956: goto B2956;
      2963: goto B2963;
      2965: goto B2965;
      2968: goto B2968;
      2972: goto B2972;
      2974: goto B2974;
      2977: goto B2977;
      2985: goto B2985;
      2989: goto B2989;
      2992: goto B2992;
      3000: goto B3000;
      3004: goto B3004;
      3007: goto B3007;
      3044: goto B3044;
      3050: goto B3050;
      3053: goto B3053;
      3058: goto B3058;
      3063: goto B3063;
      3066: goto B3066;
      3070: goto B3070;
      3074: goto B3074;
      3080: goto B3080;
      3084: goto B3084;
      3088: goto B3088;
      3091: goto B3091;
      3094: goto B3094;
      3101: goto B3101;
      3105: goto B3105;
      3108: goto B3108;
      3113: goto B3113;
      3118: goto B3118;
      3129: goto B3129;
    else D.Trap('invalid continuation') end;
  B2830:
    v1 := D.ExternalWord(D.Target(5),7);
    v2 := Ord(v1 = 4);
    D.ResultWord(v2);
    begin D.Step(2835); goto B2835 end;
  B2835:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2841); goto B2841 end else begin D.Step(2838); goto B2838 end;
  B2838:
    D.Trap('TRAP 72');
    Exit;
  B2841:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := v3 and (255);
    v5 := Ord(v2 = v4);
    if v5=0 then begin D.ResultWord(0); begin D.Step(2859); goto B2859 end end else begin D.Step(2852); goto B2852 end;
  B2852:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 2857;
    D.Invoke(D.Target(5),17);
    Exit;
  B2857:
    v1 := D.Argument();
    v2 := Ord(v1 = 4);
    D.ResultWord(v2);
    begin D.Step(2859); goto B2859 end;
  B2859:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2865); goto B2865 end else begin D.Step(2862); goto B2862 end;
  B2862:
    D.Trap('TRAP 72');
    Exit;
  B2865:
    v1 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    PC := 2870;
    D.Invoke(D.Target(5),3);
    Exit;
  B2870:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.ResultWord(0); begin D.Step(2881); goto B2881 end end else begin D.Step(2875); goto B2875 end;
  B2875:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := D.ExternalWord(D.Target(5),2);
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    begin D.Step(2881); goto B2881 end;
  B2881:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2887); goto B2887 end else begin D.Step(2884); goto B2884 end;
  B2884:
    D.Trap('TRAP 72');
    Exit;
  B2887:
    v1 := D.Reserve(2);
    v2 := D.Pool()+70;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 4;
    v3 := D.Pool()+72;
    v4 := D.Token(0,10);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(17);
    D.ResultWord(256);
    D.ResultWord(v4);
    PC := 2911;
    D.Invoke(D.Target(9),33);
    Exit;
  B2911:
    D.Release(2);
    v1 := D.Argument();
    if v1=0 then begin D.Step(2918); goto B2918 end else begin D.Step(2915); goto B2915 end;
  B2915:
    D.Trap('TRAP 72');
    Exit;
  B2918:
    v1 := D.Check(D.Frame^+10);
    v2 := D.Pool()+73;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 2928;
    D.Invoke(D.Target(9),13);
    Exit;
  B2928:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2933); goto B2933 end else begin D.Step(2930); goto B2930 end;
  B2930:
    D.Trap('TRAP 72');
    Exit;
  B2933:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2941;
    D.Invoke(D.Target(9),22);
    Exit;
  B2941:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2946); goto B2946 end else begin D.Step(2943); goto B2943 end;
  B2943:
    D.Trap('TRAP 72');
    Exit;
  B2946:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := Ord(v2 <> 77);
    if v3=0 then begin D.Step(2956); goto B2956 end else begin D.Step(2953); goto B2953 end;
  B2953:
    D.Trap('TRAP 72');
    Exit;
  B2956:
    v1 := D.Pool()+75;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2963;
    D.Invoke(D.Target(9),34);
    Exit;
  B2963:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2968); goto B2968 end else begin D.Step(2965); goto B2965 end;
  B2965:
    D.Trap('TRAP 72');
    Exit;
  B2968:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 2972;
    D.Invoke(D.Target(9),14);
    Exit;
  B2972:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2977); goto B2977 end else begin D.Step(2974); goto B2974 end;
  B2974:
    D.Trap('TRAP 72');
    Exit;
  B2977:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 2985;
    D.Invoke(D.Target(12),1);
    Exit;
  B2985:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2992); goto B2992 end else begin D.Step(2989); goto B2989 end;
  B2989:
    D.Trap('TRAP 72');
    Exit;
  B2992:
    v1 := D.Global(14);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    PC := 3000;
    D.Invoke(D.Target(12),1);
    Exit;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3007); goto B3007 end else begin D.Step(3004); goto B3004 end;
  B3004:
    D.Trap('TRAP 72');
    Exit;
  B3007:
    D.Words[D.Global(15)] := 0;
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+20)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Global(13);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Token(0,9);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Check(D.Frame^+8);
    D.ResultWord(1024);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.SaveValues();
    v7 := D.Words[D.Check(D.Frame^+20)];
    D.Words[D.Check(Int64(v7)+0)] := 12;
    D.Words[D.Check(Int64(v7)+1)] := 34;
    D.RestoreValues(v7);
    D.ResultWord(1);
    PC := 3044;
    D.Invoke(D.Target(13),2);
    Exit;
  B3044:
    D.Release(4);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3053); goto B3053 end else begin D.Step(3050); goto B3050 end;
  B3050:
    D.Trap('TRAP 72');
    Exit;
  B3053:
    D.ResultWord(40);
    PC := 3058;
    D.Invoke(D.Target(13),11);
    Exit;
  B3058:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(3066); goto B3066 end else begin D.Step(3063); goto B3063 end;
  B3063:
    D.Trap('TRAP 72');
    Exit;
  B3066:
    v1 := D.Words[D.Global(14)];
    D.ResultWord(v1);
    PC := 3070;
    D.Invoke(D.Target(12),3);
    Exit;
  B3070:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 3074;
    D.Invoke(D.Target(12),4);
    Exit;
  B3074:
    v1 := D.Words[D.Global(13)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3080;
    D.Invoke(D.Target(13),7);
    Exit;
  B3080:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3088); goto B3088 end end else begin D.Step(3084); goto B3084 end;
  B3084:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 = 46);
    D.ResultWord(v2);
    begin D.Step(3088); goto B3088 end;
  B3088:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3094); goto B3094 end else begin D.Step(3091); goto B3091 end;
  B3091:
    D.Trap('TRAP 72');
    Exit;
  B3094:
    v1 := D.Global(13);
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3101;
    D.Invoke(D.Target(13),3);
    Exit;
  B3101:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3108); goto B3108 end else begin D.Step(3105); goto B3105 end;
  B3105:
    D.Trap('TRAP 72');
    Exit;
  B3108:
    v1 := D.Global(14);
    D.ResultWord(v1);
    PC := 3113;
    D.Invoke(D.Target(12),2);
    Exit;
  B3113:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 3118;
    D.Invoke(D.Target(12),2);
    Exit;
  B3118:
    v1 := D.Pool()+77;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3129;
    D.Invoke(D.Target(4),12);
    Exit;
  B3129:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B3130, B3148, B3154, B3157, B3161, B3164, B3167, B3174, B3182, B3185, B3194, B3197, B3200, B3207, B3210, B3215, B3221, B3224;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3130: goto B3130;
      3148: goto B3148;
      3154: goto B3154;
      3157: goto B3157;
      3161: goto B3161;
      3164: goto B3164;
      3167: goto B3167;
      3174: goto B3174;
      3182: goto B3182;
      3185: goto B3185;
      3194: goto B3194;
      3197: goto B3197;
      3200: goto B3200;
      3207: goto B3207;
      3210: goto B3210;
      3215: goto B3215;
      3221: goto B3221;
      3224: goto B3224;
    else D.Trap('invalid continuation') end;
  B3130:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Pool()+83;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    D.ResultWord(1);
    PC := 3148;
    D.Invoke(D.Target(8),1);
    Exit;
  B3148:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3157); goto B3157 end else begin D.Step(3154); goto B3154 end;
  B3154:
    D.Trap('TRAP 72');
    Exit;
  B3157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3161;
    D.Invoke(D.Target(8),5);
    Exit;
  B3161:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3167); goto B3167 end else begin D.Step(3164); goto B3164 end;
  B3164:
    D.Trap('TRAP 72');
    Exit;
  B3167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3174;
    D.Invoke(D.Target(8),7);
    Exit;
  B3174:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 <> 47);
    if v3=0 then begin D.Step(3185); goto B3185 end else begin D.Step(3182); goto B3182 end;
  B3182:
    D.Trap('TRAP 72');
    Exit;
  B3185:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    PC := 3194;
    D.Invoke(D.Target(8),9);
    Exit;
  B3194:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3200); goto B3200 end else begin D.Step(3197); goto B3197 end;
  B3197:
    D.Trap('TRAP 72');
    Exit;
  B3200:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,0)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(3210); goto B3210 end else begin D.Step(3207); goto B3207 end;
  B3207:
    D.Trap('TRAP 72');
    Exit;
  B3210:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 3215;
    D.Invoke(D.Target(8),16);
    Exit;
  B3215:
    v1 := D.ExternalWord(D.Target(8),4);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3224); goto B3224 end else begin D.Step(3221); goto B3221 end;
  B3221:
    D.Trap('TRAP 72');
    Exit;
  B3224:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B3225, B3239, B3244, B3247, B3250, B3253, B3264, B3267, B3274, B3279, B3282, B3285, B3288, B3297, B3302, B3305, B3311, B3320, B3325, B3330, B3331, B3334, B3337;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3225: goto B3225;
      3239: goto B3239;
      3244: goto B3244;
      3247: goto B3247;
      3250: goto B3250;
      3253: goto B3253;
      3264: goto B3264;
      3267: goto B3267;
      3274: goto B3274;
      3279: goto B3279;
      3282: goto B3282;
      3285: goto B3285;
      3288: goto B3288;
      3297: goto B3297;
      3302: goto B3302;
      3305: goto B3305;
      3311: goto B3311;
      3320: goto B3320;
      3325: goto B3325;
      3330: goto B3330;
      3331: goto B3331;
      3334: goto B3334;
      3337: goto B3337;
    else D.Trap('invalid continuation') end;
  B3225:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 3239;
    D.Invoke(D.Target(14),4);
    Exit;
  B3239:
    v1 := D.ExternalWord(D.Target(14),2);
    if v1=0 then begin D.ResultWord(0); begin D.Step(3247); goto B3247 end end else begin D.Step(3244); goto B3244 end;
  B3244:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 2147483520);
    D.ResultWord(v2);
    begin D.Step(3247); goto B3247 end;
  B3247:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3253); goto B3253 end else begin D.Step(3250); goto B3250 end;
  B3250:
    D.Trap('TRAP 72');
    Exit;
  B3253:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 123;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 123);
    if v4=0 then begin D.Step(3267); goto B3267 end else begin D.Step(3264); goto B3264 end;
  B3264:
    D.Trap('TRAP 72');
    Exit;
  B3267:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 3274;
    D.Invoke(D.Target(14),5);
    Exit;
  B3274:
    v1 := D.ExternalWord(D.Target(14),2);
    if v1=0 then begin D.ResultWord(0); begin D.Step(3282); goto B3282 end end else begin D.Step(3279); goto B3279 end;
  B3279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    D.ResultWord(v2);
    begin D.Step(3282); goto B3282 end;
  B3282:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3288); goto B3288 end else begin D.Step(3285); goto B3285 end;
  B3285:
    D.Trap('TRAP 72');
    Exit;
  B3288:
    v1 := D.Pool()+85;
    v2 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    PC := 3297;
    D.Invoke(D.Target(15),1);
    Exit;
  B3297:
    v1 := D.ExternalWord(D.Target(15),3);
    if v1=0 then begin D.Step(3305); goto B3305 end else begin D.Step(3302); goto B3302 end;
  B3302:
    D.Trap('TRAP 72');
    Exit;
  B3305:
    D.ResultWord(7);
    D.ResultWord(11);
    D.ResultWord(1);
    PC := 3311;
    D.Invoke(D.Target(16),7);
    Exit;
  B3311:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3320;
    D.Invoke(D.Target(16),8);
    Exit;
  B3320:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3331); goto B3331 end end else begin D.Step(3325); goto B3325 end;
  B3325:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 11);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3331); goto B3331 end end else begin D.Step(3330); goto B3330 end;
  B3330:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    begin D.Step(3331); goto B3331 end;
  B3331:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3337); goto B3337 end else begin D.Step(3334); goto B3334 end;
  B3334:
    D.Trap('TRAP 72');
    Exit;
  B3337:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B3338, B3374, B3384, B3390, B3394, B3397, B3405, B3413, B3416, B3424, B3442, B3452, B3455, B3472, B3490, B3500, B3503, B3519, B3529, B3532, B3560, B3591, B3601, B3604, B3636, B3643, B3649, B3652, B3655, B3667, B3672, B3675, B3685, B3690, B3693, B3712, B3719, B3722, B3736, B3740, B3744, B3747, B3750, B3771, B3776, B3784, B3787, B3790, B3818, B3828, B3831, B3846, B3870, B3879, B3884, B3890, B3895, B3901, B3905, B3908, B3911, B3917, B3922, B3925, B3933, B3938, B3941, B3946, B3952, B3957, B3961, B3964, B3969, B3974, B3979, B3981, B3984, B3992, B3995, B3998, B4003, B4008, B4020, B4029, B4032, B4042, B4051, B4054, B4057, B4062, B4070, B4073, B4080, B4085, B4088, B4093;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3338: goto B3338;
      3374: goto B3374;
      3384: goto B3384;
      3390: goto B3390;
      3394: goto B3394;
      3397: goto B3397;
      3405: goto B3405;
      3413: goto B3413;
      3416: goto B3416;
      3424: goto B3424;
      3442: goto B3442;
      3452: goto B3452;
      3455: goto B3455;
      3472: goto B3472;
      3490: goto B3490;
      3500: goto B3500;
      3503: goto B3503;
      3519: goto B3519;
      3529: goto B3529;
      3532: goto B3532;
      3560: goto B3560;
      3591: goto B3591;
      3601: goto B3601;
      3604: goto B3604;
      3636: goto B3636;
      3643: goto B3643;
      3649: goto B3649;
      3652: goto B3652;
      3655: goto B3655;
      3667: goto B3667;
      3672: goto B3672;
      3675: goto B3675;
      3685: goto B3685;
      3690: goto B3690;
      3693: goto B3693;
      3712: goto B3712;
      3719: goto B3719;
      3722: goto B3722;
      3736: goto B3736;
      3740: goto B3740;
      3744: goto B3744;
      3747: goto B3747;
      3750: goto B3750;
      3771: goto B3771;
      3776: goto B3776;
      3784: goto B3784;
      3787: goto B3787;
      3790: goto B3790;
      3818: goto B3818;
      3828: goto B3828;
      3831: goto B3831;
      3846: goto B3846;
      3870: goto B3870;
      3879: goto B3879;
      3884: goto B3884;
      3890: goto B3890;
      3895: goto B3895;
      3901: goto B3901;
      3905: goto B3905;
      3908: goto B3908;
      3911: goto B3911;
      3917: goto B3917;
      3922: goto B3922;
      3925: goto B3925;
      3933: goto B3933;
      3938: goto B3938;
      3941: goto B3941;
      3946: goto B3946;
      3952: goto B3952;
      3957: goto B3957;
      3961: goto B3961;
      3964: goto B3964;
      3969: goto B3969;
      3974: goto B3974;
      3979: goto B3979;
      3981: goto B3981;
      3984: goto B3984;
      3992: goto B3992;
      3995: goto B3995;
      3998: goto B3998;
      4003: goto B4003;
      4008: goto B4008;
      4020: goto B4020;
      4029: goto B4029;
      4032: goto B4032;
      4042: goto B4042;
      4051: goto B4051;
      4054: goto B4054;
      4057: goto B4057;
      4062: goto B4062;
      4070: goto B4070;
      4073: goto B4073;
      4080: goto B4080;
      4085: goto B4085;
      4088: goto B4088;
      4093: goto B4093;
    else D.Trap('invalid continuation') end;
  B3338:
    D.Reserve(19);
    v1 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(16);
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+17)] := 2147483520;
    D.Words[D.Check(D.Frame^+18)] := 2147483520;
    D.Words[D.Check(D.Frame^+19)] := 2147483520;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    v3 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+21)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Pool()+89;
    D.ResultWord(v4);
    D.ResultWord(63);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 3374;
    D.Invoke(D.Target(24),3);
    Exit;
  B3374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+90;
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(2);
    PC := 3384;
    D.Invoke(D.Target(24),2);
    Exit;
  B3384:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(63);
    PC := 3390;
    D.Invoke(D.Target(24),1);
    Exit;
  B3390:
    v1 := D.Argument();
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(3397); goto B3397 end else begin D.Step(3394); goto B3394 end;
  B3394:
    D.Trap('TRAP 72');
    Exit;
  B3397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 3405;
    D.Invoke(D.Target(24),7);
    Exit;
  B3405:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+91;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3416); goto B3416 end else begin D.Step(3413); goto B3413 end;
  B3413:
    D.Trap('TRAP 72');
    Exit;
  B3416:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 3424;
    D.Invoke(D.Target(24),8);
    Exit;
  B3424:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+92;
    D.ResultWord(1);
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(0);
    D.ResultWord(2);
    PC := 3442;
    D.Invoke(D.Target(24),17);
    Exit;
  B3442:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+93;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3455); goto B3455 end else begin D.Step(3452); goto B3452 end;
  B3452:
    D.Trap('TRAP 72');
    Exit;
  B3455:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Pool()+95;
    D.ResultWord(v3);
    D.ResultWord(2);
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 3472;
    D.Invoke(D.Target(24),11);
    Exit;
  B3472:
    D.Release(2);
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 3490;
    D.Invoke(D.Target(24),9);
    Exit;
  B3490:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+96;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3503); goto B3503 end else begin D.Step(3500); goto B3500 end;
  B3500:
    D.Trap('TRAP 72');
    Exit;
  B3503:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(63);
    D.ResultWord(0);
    D.ResultWord(3);
    PC := 3519;
    D.Invoke(D.Target(24),10);
    Exit;
  B3519:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Bytes[D.ByteIndex(v1,2)];
    v3 := Ord(v2 <> 99);
    if v3=0 then begin D.Step(3532); goto B3532 end else begin D.Step(3529); goto B3529 end;
  B3529:
    D.Trap('TRAP 72');
    Exit;
  B3532:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+97;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(Int64(v5)+0)] := 123;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3560;
    D.Invoke(D.Target(24),4);
    Exit;
  B3560:
    D.Release(3);
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Pool()+98;
    D.ResultWord(v4);
    D.ResultWord(2);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := D.Pool()+99;
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3591;
    D.Invoke(D.Target(24),5);
    Exit;
  B3591:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+100;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3604); goto B3604 end else begin D.Step(3601); goto B3601 end;
  B3601:
    D.Trap('TRAP 72');
    Exit;
  B3604:
    D.Words[D.Check(D.Frame^+6)] := 3;
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 63;
    v4 := D.Check(D.Frame^+6);
    v5 := D.Pool()+102;
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(3);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(Int64(v6)+0)] := 45;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 3636;
    D.Invoke(D.Target(24),6);
    Exit;
  B3636:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 6);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3649); goto B3649 end end else begin D.Step(3643); goto B3643 end;
  B3643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+103;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    begin D.Step(3649); goto B3649 end;
  B3649:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3655); goto B3655 end else begin D.Step(3652); goto B3652 end;
  B3652:
    D.Trap('TRAP 72');
    Exit;
  B3655:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(49);
    PC := 3667;
    D.Invoke(D.Target(24),12);
    Exit;
  B3667:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(3675); goto B3675 end else begin D.Step(3672); goto B3672 end;
  B3672:
    D.Trap('TRAP 72');
    Exit;
  B3675:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(63);
    D.ResultWord(v2);
    D.ResultWord(45);
    PC := 3685;
    D.Invoke(D.Target(24),13);
    Exit;
  B3685:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 3);
    if v2=0 then begin D.Step(3693); goto B3693 end else begin D.Step(3690); goto B3690 end;
  B3690:
    D.Trap('TRAP 72');
    Exit;
  B3693:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 63;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Pool()+105;
    v5 := D.Check(D.Frame^+16);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(3);
    D.ResultWord(v5);
    PC := 3712;
    D.Invoke(D.Target(24),14);
    Exit;
  B3712:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3722); goto B3722 end else begin D.Step(3719); goto B3719 end;
  B3719:
    D.Trap('TRAP 72');
    Exit;
  B3722:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(63);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3736;
    D.Invoke(D.Target(24),15);
    Exit;
  B3736:
    v1 := D.Words[D.Check(D.Frame^+16)];
    if v1=0 then begin D.ResultWord(0); begin D.Step(3744); goto B3744 end end else begin D.Step(3740); goto B3740 end;
  B3740:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 123);
    D.ResultWord(v2);
    begin D.Step(3744); goto B3744 end;
  B3744:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3750); goto B3750 end else begin D.Step(3747); goto B3747 end;
  B3747:
    D.Trap('TRAP 72');
    Exit;
  B3750:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+15)] := 1088421888;
    v1 := D.Check(D.Frame^+15);
    v2 := D.Pool()+106;
    v3 := D.Check(D.Frame^+6);
    v4 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3771;
    D.Invoke(D.Target(24),16);
    Exit;
  B3771:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3784); goto B3784 end end else begin D.Step(3776); goto B3776 end;
  B3776:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)>RealValue(1088421888)));
    v3 := Ord(((v1 and $7fffffff)<=$7f800000) and True and (RealValue(v1)<RealValue(1088421888)));
    v4 := Ord(v2 = v3);
    D.ResultWord(v4);
    begin D.Step(3784); goto B3784 end;
  B3784:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3790); goto B3790 end else begin D.Step(3787); goto B3787 end;
  B3787:
    D.Trap('TRAP 72');
    Exit;
  B3790:
    D.Words[D.Global(11)] := 0;
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    D.Store(27);
    v2 := D.Token(0,3);
    v3 := D.Pool()+108;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+22)];
    D.Words[D.Check(Int64(v4)+0)] := 123;
    D.RestoreValues(v4);
    D.ResultWord(0);
    PC := 3818;
    D.Invoke(D.Target(25),1);
    Exit;
  B3818:
    D.Release(2);
    v1 := D.Words[D.Global(10)];
    v2 := D.Pool()+110;
    D.CompareText(v1,v2,v3,v4);
    v5 := Ord(v3 <> v4);
    if v5=0 then begin D.Step(3831); goto B3831 end else begin D.Step(3828); goto B3828 end;
  B3828:
    D.Trap('TRAP 72');
    Exit;
  B3831:
    D.Store(2000);
    D.ResultWord(2);
    D.ResultWord(29);
    D.ResultWord(12);
    D.ResultWord(34);
    D.ResultWord(56);
    PC := 3846;
    D.Invoke(D.Target(26),8);
    Exit;
  B3846:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Check(D.Frame^+9);
    D.Words[D.Check(Int64(v2)+1)] := v4;
    v5 := D.Check(D.Frame^+10);
    v6 := D.Check(D.Frame^+11);
    v7 := D.Check(D.Frame^+12);
    v8 := D.Check(D.Frame^+13);
    v9 := D.Check(D.Frame^+14);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 3870;
    D.Invoke(D.Target(26),9);
    Exit;
  B3870:
    D.Release(2);
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2000);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3905); goto B3905 end end else begin D.Step(3879); goto B3879 end;
  B3879:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3905); goto B3905 end end else begin D.Step(3884); goto B3884 end;
  B3884:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 29);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3905); goto B3905 end end else begin D.Step(3890); goto B3890 end;
  B3890:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 12);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3905); goto B3905 end end else begin D.Step(3895); goto B3895 end;
  B3895:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 = 34);
    if v2=0 then begin D.ResultWord(0); begin D.Step(3905); goto B3905 end end else begin D.Step(3901); goto B3901 end;
  B3901:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 56);
    D.ResultWord(v2);
    begin D.Step(3905); goto B3905 end;
  B3905:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3911); goto B3911 end else begin D.Step(3908); goto B3908 end;
  B3908:
    D.Trap('TRAP 72');
    Exit;
  B3911:
    D.ResultWord(4);
    D.ResultWord(2);
    D.ResultWord(3);
    PC := 3917;
    D.Invoke(D.Target(26),6);
    Exit;
  B3917:
    v1 := D.Argument();
    v2 := Ord(v1 <> 120);
    if v2=0 then begin D.Step(3925); goto B3925 end else begin D.Step(3922); goto B3922 end;
  B3922:
    D.Trap('TRAP 72');
    Exit;
  B3925:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 3933;
    D.Invoke(D.Target(12),1);
    Exit;
  B3933:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3941); goto B3941 end else begin D.Step(3938); goto B3938 end;
  B3938:
    D.Trap('TRAP 72');
    Exit;
  B3941:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3946;
    D.Invoke(D.Target(12),4);
    Exit;
  B3946:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(2);
    PC := 3952;
    D.Invoke(D.Target(12),7);
    Exit;
  B3952:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3957;
    D.Invoke(D.Target(12),12);
    Exit;
  B3957:
    v1 := D.Argument();
    v2 := Ord(v1 <> 2);
    if v2=0 then begin D.Step(3964); goto B3964 end else begin D.Step(3961); goto B3961 end;
  B3961:
    D.Trap('TRAP 72');
    Exit;
  B3964:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3969;
    D.Invoke(D.Target(12),5);
    Exit;
  B3969:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3974;
    D.Invoke(D.Target(12),3);
    Exit;
  B3974:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 3979;
    D.Invoke(D.Target(12),11);
    Exit;
  B3979:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3984); goto B3984 end else begin D.Step(3981); goto B3981 end;
  B3981:
    D.Trap('TRAP 72');
    Exit;
  B3984:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    PC := 3992;
    D.Invoke(D.Target(12),8);
    Exit;
  B3992:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(3998); goto B3998 end else begin D.Step(3995); goto B3995 end;
  B3995:
    D.Trap('TRAP 72');
    Exit;
  B3998:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 4003;
    D.Invoke(D.Target(12),6);
    Exit;
  B4003:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 4008;
    D.Invoke(D.Target(12),3);
    Exit;
  B4008:
    v1 := D.Check(D.Frame^+18);
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4020;
    D.Invoke(D.Target(12),9);
    Exit;
  B4020:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4032); goto B4032 end else begin D.Step(4029); goto B4029 end;
  B4029:
    D.Trap('TRAP 72');
    Exit;
  B4032:
    v1 := D.Words[D.Check(D.Frame^+21)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v3);
    PC := 4042;
    D.Invoke(D.Target(12),3);
    Exit;
  B4042:
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+21)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4051;
    D.Invoke(D.Target(12),10);
    Exit;
  B4051:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(4057); goto B4057 end else begin D.Step(4054); goto B4054 end;
  B4054:
    D.Trap('TRAP 72');
    Exit;
  B4057:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    PC := 4062;
    D.Invoke(D.Target(12),2);
    Exit;
  B4062:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.ExternalWord(D.Target(12),2);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4073); goto B4073 end else begin D.Step(4070); goto B4070 end;
  B4070:
    D.Trap('TRAP 72');
    Exit;
  B4073:
    v1 := D.Check(D.Frame^+19);
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4080;
    D.Invoke(D.Target(12),13);
    Exit;
  B4080:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4088); goto B4088 end else begin D.Step(4085); goto B4085 end;
  B4085:
    D.Trap('TRAP 72');
    Exit;
  B4088:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 4093;
    D.Invoke(D.Target(12),15);
    Exit;
  B4093:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 4098;
    D.Invoke(D.Target(12),17);
    Exit;
  end;
  procedure Routine18_1;
  label B4098, B4106, B4111, B4114, B4119, B4124, B4133, B4138, B4143, B4146, B4149, B4159, B4162, B4165, B4170, B4197, B4206, B4213, B4216, B4219, B4228, B4230, B4234, B4237, B4240, B4244, B4247;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4098: goto B4098;
      4106: goto B4106;
      4111: goto B4111;
      4114: goto B4114;
      4119: goto B4119;
      4124: goto B4124;
      4133: goto B4133;
      4138: goto B4138;
      4143: goto B4143;
      4146: goto B4146;
      4149: goto B4149;
      4159: goto B4159;
      4162: goto B4162;
      4165: goto B4165;
      4170: goto B4170;
      4197: goto B4197;
      4206: goto B4206;
      4213: goto B4213;
      4216: goto B4216;
      4219: goto B4219;
      4228: goto B4228;
      4230: goto B4230;
      4234: goto B4234;
      4237: goto B4237;
      4240: goto B4240;
      4244: goto B4244;
      4247: goto B4247;
    else D.Trap('invalid continuation') end;
  B4098:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Check(D.Frame^+16);
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    PC := 4106;
    D.Invoke(D.Target(12),16);
    Exit;
  B4106:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4114); goto B4114 end else begin D.Step(4111); goto B4111 end;
  B4111:
    D.Trap('TRAP 72');
    Exit;
  B4114:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 4119;
    D.Invoke(D.Target(12),17);
    Exit;
  B4119:
    v1 := D.Check(D.Frame^+19);
    D.ResultWord(v1);
    PC := 4124;
    D.Invoke(D.Target(12),14);
    Exit;
  B4124:
    v1 := D.Pool()+112;
    v2 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    PC := 4133;
    D.Invoke(D.Target(22),1);
    Exit;
  B4133:
    v1 := D.ExternalWord(D.Target(22),3);
    if v1=0 then begin D.ResultWord(0); begin D.Step(4143); goto B4143 end end else begin D.Step(4138); goto B4138 end;
  B4138:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 4143;
    D.Invoke(D.Target(22),2);
    Exit;
  B4143:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4149); goto B4149 end else begin D.Step(4146); goto B4146 end;
  B4146:
    D.Trap('TRAP 72');
    Exit;
  B4149:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Pool()+113;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 4159;
    D.Invoke(D.Target(22),3);
    Exit;
  B4159:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4165); goto B4165 end else begin D.Step(4162); goto B4162 end;
  B4162:
    D.Trap('TRAP 72');
    Exit;
  B4165:
    v1 := D.Check(D.Frame^+20);
    D.ResultWord(v1);
    PC := 4170;
    D.Invoke(D.Target(22),7);
    Exit;
  B4170:
    v1 := D.Reserve(4);
    v2 := D.Pool()+115;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 15;
    D.Words[D.Check(Int64(v1)+2)] := 1;
    D.Words[D.Check(Int64(v1)+3)] := 1;
    v3 := D.Pool()+119;
    v4 := D.Pool()+120;
    D.ResultWord(0);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 4197;
    D.Invoke(D.Target(23),7);
    Exit;
  B4197:
    D.Release(4);
    v1 := D.ExternalWord(D.Target(23),3);
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(4213); goto B4213 end end else begin D.Step(4206); goto B4206 end;
  B4206:
    D.ResultWord(45);
    D.ResultWord(97);
    PC := 4213;
    D.Invoke(D.Target(23),3);
    Exit;
  B4213:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4219); goto B4219 end else begin D.Step(4216); goto B4216 end;
  B4216:
    D.Trap('TRAP 72');
    Exit;
  B4219:
    v1 := D.Pool()+121;
    v2 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(v2);
    PC := 4228;
    D.Invoke(D.Target(23),5);
    Exit;
  B4228:
    v1 := D.Argument();
    if v1=0 then begin D.ResultWord(0); begin D.Step(4234); goto B4234 end end else begin D.Step(4230); goto B4230 end;
  B4230:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 17);
    D.ResultWord(v2);
    begin D.Step(4234); goto B4234 end;
  B4234:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4240); goto B4240 end else begin D.Step(4237); goto B4237 end;
  B4237:
    D.Trap('TRAP 72');
    Exit;
  B4240:
    D.ResultWord(0);
    PC := 4244;
    D.Invoke(D.Target(23),1);
    Exit;
  B4244:
    PC := 4247;
    D.Invoke(D.Target(23),6);
    Exit;
  B4247:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4248, B4268, B4270, B4271, B4278, B4280, B4281, B4282, B4284, B4286, B4287, B4288, B4290, B4291, B4292, B4299, B4302, B4309, B4312, B4317, B4323, B4328, B4331, B4335, B4337, B4340, B4343, B4353, B4357, B4360, B4365, B4370, B4373, B4383, B4390, B4396, B4400, B4406, B4412, B4416, B4426, B4432, B4435, B4446;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4248: goto B4248;
      4268: goto B4268;
      4270: goto B4270;
      4271: goto B4271;
      4278: goto B4278;
      4280: goto B4280;
      4281: goto B4281;
      4282: goto B4282;
      4284: goto B4284;
      4286: goto B4286;
      4287: goto B4287;
      4288: goto B4288;
      4290: goto B4290;
      4291: goto B4291;
      4292: goto B4292;
      4299: goto B4299;
      4302: goto B4302;
      4309: goto B4309;
      4312: goto B4312;
      4317: goto B4317;
      4323: goto B4323;
      4328: goto B4328;
      4331: goto B4331;
      4335: goto B4335;
      4337: goto B4337;
      4340: goto B4340;
      4343: goto B4343;
      4353: goto B4353;
      4357: goto B4357;
      4360: goto B4360;
      4365: goto B4365;
      4370: goto B4370;
      4373: goto B4373;
      4383: goto B4383;
      4390: goto B4390;
      4396: goto B4396;
      4400: goto B4400;
      4406: goto B4406;
      4412: goto B4412;
      4416: goto B4416;
      4426: goto B4426;
      4432: goto B4432;
      4435: goto B4435;
      4446: goto B4446;
    else D.Trap('invalid continuation') end;
  B4248:
    v1 := D.Pool()+132;
    D.Words[D.Global(17)] := v1;
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(9)] := 2147483520;
    D.Words[D.Global(13)] := 2147483520;
    D.Words[D.Global(14)] := 2147483520;
    D.ResultWord(45);
    D.ResultWord(107);
    PC := 4268;
    D.Invoke(D.Target(23),3);
    Exit;
  B4268:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4271); goto B4271 end else begin D.Step(4270); goto B4270 end;
  B4270:
    PC := 4271;
    D.Enter(13,D.Frame^);
    Exit;
  B4271:
    D.ResultWord(45);
    D.ResultWord(115);
    PC := 4278;
    D.Invoke(D.Target(23),3);
    Exit;
  B4278:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4282); goto B4282 end else begin D.Step(4280); goto B4280 end;
  B4280:
    PC := 4281;
    D.Enter(14,D.Frame^);
    Exit;
  B4281:
    PC := 4282;
    D.Enter(15,D.Frame^);
    Exit;
  B4282:
    PC := 4284;
    D.Enter(16,D.Frame^);
    Exit;
  B4284:
    PC := 4286;
    D.Enter(17,D.Frame^);
    Exit;
  B4286:
    PC := 4287;
    D.Enter(8,D.Frame^);
    Exit;
  B4287:
    PC := 4288;
    D.Enter(7,D.Frame^);
    Exit;
  B4288:
    PC := 4290;
    D.Enter(18,D.Frame^);
    Exit;
  B4290:
    PC := 4291;
    D.Enter(1,D.Frame^);
    Exit;
  B4291:
    PC := 4292;
    D.Enter(2,D.Frame^);
    Exit;
  B4292:
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4302); goto B4302 end else begin D.Step(4299); goto B4299 end;
  B4299:
    D.Trap('TRAP 72');
    Exit;
  B4302:
    v1 := D.ExternalWord(D.Target(2),4);
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4312); goto B4312 end else begin D.Step(4309); goto B4309 end;
  B4309:
    D.Trap('TRAP 72');
    Exit;
  B4312:
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(16)] := 3;
    begin D.Step(4317); goto B4317 end;
  B4317:
    v1 := D.Global(2);
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4323;
    D.Invoke(D.Target(3),3);
    Exit;
  B4323:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(4331); goto B4331 end else begin D.Step(4328); goto B4328 end;
  B4328:
    D.Trap('TRAP 72');
    Exit;
  B4331:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    if v2=0 then begin D.ResultWord(0); begin D.Step(4337); goto B4337 end end else begin D.Step(4335); goto B4335 end;
  B4335:
    v1 := D.Words[D.Global(2)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    begin D.Step(4337); goto B4337 end;
  B4337:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4343); goto B4343 end else begin D.Step(4340); goto B4340 end;
  B4340:
    D.Trap('TRAP 72');
    Exit;
  B4343:
    v1 := D.Words[D.Global(2)];
    v2 := D.Pool()+122;
    v3 := D.Global(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(6);
    D.ResultWord(v3);
    PC := 4353;
    D.Invoke(D.Target(3),5);
    Exit;
  B4353:
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4360); goto B4360 end else begin D.Step(4357); goto B4357 end;
  B4357:
    D.Trap('TRAP 72');
    Exit;
  B4360:
    v1 := D.Global(2);
    D.ResultWord(v1);
    PC := 4365;
    D.Invoke(D.Target(3),4);
    Exit;
  B4365:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4373); goto B4373 end else begin D.Step(4370); goto B4370 end;
  B4370:
    D.Trap('TRAP 72');
    Exit;
  B4373:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4317); goto B4317 end else begin D.Step(4383); goto B4383 end;
  B4383:
    D.Words[D.Global(5)] := 0;
    D.Words[D.Global(4)] := 0;
    D.Words[D.Global(16)] := 9;
    begin D.Step(4390); goto B4390 end;
  B4390:
    v1 := D.Words[D.Global(4)];
    v2 := Ord((v1>=0) and (v1<=9));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4412); goto B4412 end else begin D.Step(4396); goto B4396 end;
  B4396:
    v1 := D.Words[D.Global(17)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4400:
    v1 := D.Global(5);
    v2 := D.Words[D.Global(4)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(4416); goto B4416 end;
  B4406:
    v1 := D.Global(5);
    v2 := D.Words[D.Global(4)];
    Dec(D.Words[D.Check(v1)],v2);
    begin D.Step(4416); goto B4416 end;
  B4412:
    v1 := D.Argument();
    D.Trap('TRAP 72');
    Exit;
  B4416:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Global(16)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4390); goto B4390 end else begin D.Step(4426); goto B4426 end;
  B4426:
    v1 := D.Words[D.Global(5)];
    v2 := -(5);
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(4435); goto B4435 end else begin D.Step(4432); goto B4432 end;
  B4432:
    D.Trap('TRAP 72');
    Exit;
  B4435:
    v1 := D.Pool()+124;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(29);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4446;
    D.Invoke(D.Target(4),12);
    Exit;
  B4446:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..187: Routine1;
    188..418: Routine2;
    419..471: Routine3;
    479..479: Routine4;
    487..501: Routine5;
    513..527: Routine6;
    550..737: Routine7;
    738..876: Routine8;
    877..931: Routine9;
    940..951: Routine10;
    959..968: Routine11;
    969..983: Routine12;
    984..1484: Routine13;
    1487..1750: Routine13_1;
    1751..2276: Routine14;
    2281..2288: Routine14_1;
    2289..2825: Routine15;
    2830..3129: Routine15_1;
    3130..3224: Routine16;
    3225..3337: Routine17;
    3338..4093: Routine18;
    4098..4247: Routine18_1;
    4248..4446: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
