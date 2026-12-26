unit ExAot110_booter;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from drv_sem/booter.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init110(var Image: TCodeModule);
procedure Run110(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init110(var Image: TCodeModule);
  const DataBytes: array[0..167] of Byte = (
    98,111,111,116,101,114,0,0,48,49,50,51,52,53,54,55,56,57,65,66,67,68,69,70,0,0,0,0,105,108,108,101,
    103,97,108,32,83,89,83,84,69,77,46,66,79,79,84,32,102,105,108,101,10,13,0,0,35,98,111,111,116,101,114,58,
    32,116,111,111,32,115,109,97,108,108,32,109,101,109,111,114,121,10,13,0,118,100,48,0,13,10,0,0,75,66,32,109,
    101,109,111,114,121,13,10,0,76,111,97,100,101,100,32,79,75,13,10,0,148,2,0,0,44,0,0,0,62,0,0,0,
    147,0,0,0,88,0,0,0,193,0,0,0,26,1,0,0,47,1,0,0,123,1,0,0,115,1,0,0,31,2,0,0,
    2,0,0,0,1,0,0,0);

  begin with Image do begin
    Name := 'booter'; Path := Name+'.pas';
    Pool := 29; Procs := 11; Code := Procs;
    Multi := 1; Extra := 1;
    Globals := 8; SetLength(Imports,1);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 55;
  end end;

procedure Run110(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B44, B45, B53;
  var v1, v2: LongInt;
  begin
    case PC of
      44: goto B44;
      45: goto B45;
      53: goto B53;
    else D.Trap('invalid continuation') end;
  B44:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(45); goto B45 end;
  B45:
    v1 := D.Ports[Word(32698)];
    v2 := Ord((Cardinal(7)<32) and Odd(Cardinal(v1) shr (7 and 31)));
    if v2=0 then begin D.Step(45); goto B45 end else begin D.Step(53); goto B53 end;
  B53:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := v1 and (127);
    D.Ports[Word(32699)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B62, B68, B73, B78, B82, B87;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      62: goto B62;
      68: goto B68;
      73: goto B73;
      78: goto B78;
      82: goto B82;
      87: goto B87;
    else D.Trap('invalid continuation') end;
  B62:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    begin D.Step(68); goto B68 end;
  B68:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(87); goto B87 end else begin D.Step(73); goto B73 end;
  B73:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(87); goto B87 end else begin D.Step(78); goto B78 end;
  B78:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 82;
    D.Enter(1,D.Frame^);
    Exit;
  B82:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(68); goto B68 end;
  B87:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B88, B107, B112, B128, B133;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      88: goto B88;
      107: goto B107;
      112: goto B112;
      128: goto B128;
      133: goto B133;
    else D.Trap('invalid continuation') end;
  B88:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := KronosDivide(v3,10,kdMod);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := KronosDivide(v5,10,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v6;
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := Ord(v8=0);
    if v9=0 then begin D.Step(128); goto B128 end else begin D.Step(107); goto B107 end;
  B107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(133); goto B133 end else begin D.Step(112); goto B112 end;
  B112:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(32);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := LongInt(Int64(v5) + (7));
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(107); goto B107 end;
  B128:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 133;
    D.Enter(4,v3);
    Exit;
  B133:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(48) + (v5));
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (7));
    Inc(D.Words[D.Check(v8)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B147, B161, B163, B168, B182, B185, B192;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      147: goto B147;
      161: goto B161;
      163: goto B163;
      168: goto B168;
      182: goto B182;
      185: goto B185;
      192: goto B192;
    else D.Trap('invalid continuation') end;
  B147:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(163); goto B163 end else begin D.Step(161); goto B161 end;
  B161:
    D.Words[D.Check(D.Frame^+4)] := 1;
    begin D.Step(163); goto B163 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(182); goto B182 end else begin D.Step(168); goto B168 end;
  B168:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(45);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Abs(v5);
    D.Words[D.Check(D.Frame^+5)] := v6;
    begin D.Step(182); goto B182 end;
  B182:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 185;
    D.Enter(4,D.Frame^);
    Exit;
  B185:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 192;
    D.Enter(2,D.Frame^);
    Exit;
  B192:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B193, B207, B209, B214, B227, B231, B236, B245, B247, B252, B274, B281;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      193: goto B193;
      207: goto B207;
      209: goto B209;
      214: goto B214;
      227: goto B227;
      231: goto B231;
      236: goto B236;
      245: goto B245;
      247: goto B247;
      252: goto B252;
      274: goto B274;
      281: goto B281;
    else D.Trap('invalid continuation') end;
  B193:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4 <= 0);
    if v5=0 then begin D.Step(209); goto B209 end else begin D.Step(207); goto B207 end;
  B207:
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(209); goto B209 end;
  B209:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(227); goto B227 end else begin D.Step(214); goto B214 end;
  B214:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(32);
    v3 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v4)],1);
    begin D.Step(209); goto B209 end;
  B227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(8) - (v1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(231); goto B231 end;
  B231:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(245); goto B245 end else begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(231); goto B231 end;
  B245:
    D.Words[D.Check(D.Frame^+8)] := 1;
    begin D.Step(247); goto B247 end;
  B247:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(274); goto B274 end else begin D.Step(252); goto B252 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RolDWord(Cardinal(v1),4 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Pool()+2;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := v6 and (15);
    v8 := D.Bytes[D.ByteIndex(v5,v7)];
    D.Bytes[D.ByteIndex(v3,v4)] := Byte(v8);
    v9 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v10)],1);
    begin D.Step(247); goto B247 end;
  B274:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(15);
    PC := 281;
    D.Enter(2,D.Frame^);
    Exit;
  B281:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B282, B295, B299;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      282: goto B282;
      295: goto B295;
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B282:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(4096);
    D.StaticDisk();
    v6 := D.Argument();
    if v6=0 then begin D.Step(299); goto B299 end else begin D.Step(295); goto B295 end;
  B295:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B299:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B303, B324, B342, B367;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      303: goto B303;
      324: goto B324;
      342: goto B342;
      367: goto B367;
    else D.Trap('invalid continuation') end;
  B303:
    D.Reserve(1);
    v1 := D.Reserve(0);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(65536) - (v2));
    D.ForwardWords(v1,0,v3);
    D.Words[D.Check(D.Frame^+4)] := 65536;
    begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 305419896;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 305419896);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(367); goto B367 end else begin D.Step(342); goto B342 end;
  B342:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ForwardWords(v1,0,65536);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v2) + (65536));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := Ord(v3 >= 262144);
    if v4=0 then begin D.Step(324); goto B324 end else begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B371, B377, B378;
  var v1: LongInt;
  begin
    case PC of
      371: goto B371;
      377: goto B377;
      378: goto B378;
    else D.Trap('invalid continuation') end;
  B371:
    v1 := D.Pool()+7;
    D.ResultWord(v1);
    D.ResultWord(26);
    PC := 377;
    D.Enter(2,D.Frame^);
    Exit;
  B377:
    D.Finished^ := True;
    Exit;
  B378:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B379, B389, B394, B398, B431, B432, B439, B444, B445, B451, B457, B458, B464, B468, B483, B488, B497, B503, B504, B509, B510, B515, B519, B542;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      379: goto B379;
      389: goto B389;
      394: goto B394;
      398: goto B398;
      431: goto B431;
      432: goto B432;
      439: goto B439;
      444: goto B444;
      445: goto B445;
      451: goto B451;
      457: goto B457;
      458: goto B458;
      464: goto B464;
      468: goto B468;
      483: goto B483;
      488: goto B488;
      497: goto B497;
      503: goto B503;
      504: goto B504;
      509: goto B509;
      510: goto B510;
      515: goto B515;
      519: goto B519;
      542: goto B542;
    else D.Trap('invalid continuation') end;
  B379:
    D.Reserve(10);
    D.Words[D.Check(D.Frame^+9)] := 14336;
    D.Words[D.Check(D.Frame^+10)] := 15360;
    begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 394;
    D.Enter(6,D.Frame^);
    Exit;
  B394:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(389); goto B389 end else begin D.Step(398); goto B398 end;
  B398:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := LongInt(Int64(v2) + (10));
    D.Words[D.Check(D.Frame^+4)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+13)] := v4;
    v5 := LongInt(Int64(v4) + (4095));
    v6 := SarLongInt(v5,12 and 31);
    D.Words[D.Check(D.Frame^+13)] := v6;
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := LongInt(Int64(v7) + (9));
    D.Words[D.Check(D.Frame^+12)] := v8;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v9) + (8));
    D.Words[D.Check(D.Frame^+11)] := v10;
    v11 := D.Words[D.Check(D.Frame^+12)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    v13 := Ord(v12 <= 0);
    if v13=0 then begin D.Step(432); goto B432 end else begin D.Step(431); goto B431 end;
  B431:
    PC := 432;
    D.Enter(9,D.Frame^);
    Exit;
  B432:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := 4 and (v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(451); goto B451 end else begin D.Step(439); goto B439 end;
  B439:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(445); goto B445 end else begin D.Step(444); goto B444 end;
  B444:
    PC := 445;
    D.Enter(9,D.Frame^);
    Exit;
  B445:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    D.ForwardWords(v1,v2,v3);
    begin D.Step(468); goto B468 end;
  B451:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <= 0);
    if v3=0 then begin D.Step(458); goto B458 end else begin D.Step(457); goto B457 end;
  B457:
    PC := 458;
    D.Enter(9,D.Frame^);
    Exit;
  B458:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 464;
    D.Enter(6,D.Frame^);
    Exit;
  B464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(458); goto B458 end else begin D.Step(468); goto B468 end;
  B468:
    D.Words[D.Check(D.Frame^+5)] := 16384;
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) - (256));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Global(4)] := 0;
    begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(542); goto B542 end else begin D.Step(488); goto B488 end;
  B488:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1024));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(504); goto B504 end else begin D.Step(497); goto B497 end;
  B497:
    v1 := D.Pool()+14;
    D.ResultWord(v1);
    D.ResultWord(27);
    PC := 503;
    D.Enter(2,D.Frame^);
    Exit;
  B503:
    D.Finished^ := True;
    Exit;
  B504:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(510); goto B510 end else begin D.Step(509); goto B509 end;
  B509:
    PC := 510;
    D.Enter(9,D.Frame^);
    Exit;
  B510:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 515;
    D.Enter(6,D.Frame^);
    Exit;
  B515:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(483); goto B483 end else begin D.Step(519); goto B519 end;
  B519:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1024);
    v2 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Global(4);
    Inc(D.Words[D.Check(v5)],1024);
    v6 := D.Check(D.Frame^+13);
    Dec(D.Words[D.Check(v6)],1);
    begin D.Step(483); goto B483 end;
  B542:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B543, B659;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40, v41: LongInt;
  begin
    case PC of
      543: goto B543;
      659: goto B659;
    else D.Trap('invalid continuation') end;
  B543:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+4)] := 16520;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(16520)+0)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 16521;
    D.Words[D.Check(D.Frame^+5)] := 16521;
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(16521)+0)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := LongInt(Int64(v4) - (256));
    D.Words[D.Check(D.Frame^+4)] := v5;
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := LongInt(Int64(v6) + (8));
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := LongInt(Int64(v9) + (10));
    D.Words[D.Check(Int64(v8)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v12)+2)] := 0;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v13)+5)] := v14;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Check(Int64(v16)+20);
    D.Words[D.Check(Int64(v15)+4)] := v17;
    v18 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v18)+6)] := 0;
    v19 := D.Words[D.Check(D.Frame^+6)];
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Int64(v21) + (9));
    D.Words[D.Check(Int64(v20)+0)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := D.Words[D.Check(Int64(v23)+4)];
    D.Words[D.Check(D.Frame^+4)] := v24;
    v25 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v25)],1);
    v26 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v26)+0)] := 5;
    v27 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v27)],1);
    v28 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v28)+0)] := 0;
    v29 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v29)],1);
    v30 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v30)+0)] := 1;
    v31 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v31)],1);
    v32 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v32)+0)] := 0;
    v33 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v33)],1);
    v34 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v34)+0)] := 16384;
    v35 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v35)],1);
    v36 := D.Words[D.Check(D.Frame^+4)];
    v37 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v36)+0)] := v37;
    v38 := D.Words[D.Check(D.Frame^+6)];
    v39 := D.Words[D.Check(Int64(v38)+0)];
    v40 := D.Words[D.Check(Int64(v39)+0)];
    D.Words[D.Check(D.Frame^+4)] := v40;
    D.Words[D.Check(Int64(v40)+0)] := 8488384;
    v41 := D.Check(D.Frame^+6);
    D.ResultWord(v41);
    D.ResultWord(v41);
    PC := 659;
    D.TransferProcess();
    Exit;
  B659:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B660, B661, B673, B680, B685, B686, B691, B692;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      660: goto B660;
      661: goto B661;
      673: goto B673;
      680: goto B680;
      685: goto B685;
      686: goto B686;
      691: goto B691;
      692: goto B692;
    else D.Trap('invalid continuation') end;
  B660:
    PC := 661;
    D.Enter(7,D.Frame^);
    Exit;
  B661:
    v1 := D.Argument();
    D.Words[D.Global(3)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := D.Pool()+21;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+22;
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 673;
    D.Enter(2,D.Frame^);
    Exit;
  B673:
    v1 := D.Words[D.Global(3)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := SarLongInt(v2,8 and 31);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 680;
    D.Enter(3,D.Frame^);
    Exit;
  B680:
    v1 := D.Pool()+23;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 685;
    D.Enter(2,D.Frame^);
    Exit;
  B685:
    PC := 686;
    D.Enter(8,D.Frame^);
    Exit;
  B686:
    v1 := D.Pool()+26;
    D.ResultWord(v1);
    D.ResultWord(11);
    PC := 691;
    D.Enter(2,D.Frame^);
    Exit;
  B691:
    PC := 692;
    D.Enter(10,D.Frame^);
    Exit;
  B692:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    44..53: Routine1;
    62..87: Routine2;
    88..133: Routine4;
    147..192: Routine3;
    193..281: Routine5;
    282..299: Routine6;
    303..367: Routine7;
    371..378: Routine9;
    379..542: Routine8;
    543..659: Routine10;
    660..692: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
