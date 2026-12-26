unit ExAot841_int;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from int/int.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init841(var Image: TCodeModule);
procedure Run841(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init841(var Image: TCodeModule);
  const DataBytes: array[0..1335] of Byte = (
    105,110,116,0,114,119,0,0,114,0,0,0,66,97,100,32,105,110,115,116,114,117,99,116,105,111,110,32,97,100,100,114,
    101,115,115,0,84,114,97,112,32,37,50,36,104,92,110,0,92,110,37,36,56,104,0,0,51,3,0,0,117,3,0,0,
    191,3,0,0,4,4,0,0,13,4,0,0,104,7,0,0,38,4,0,0,52,4,0,0,67,4,0,0,100,4,0,0,
    125,4,0,0,137,4,0,0,197,4,0,0,219,4,0,0,225,4,0,0,253,4,0,0,21,5,0,0,44,5,0,0,
    66,5,0,0,107,7,0,0,125,5,0,0,184,5,0,0,208,5,0,0,11,6,0,0,35,6,0,0,35,6,0,0,
    35,6,0,0,35,6,0,0,35,6,0,0,35,6,0,0,35,6,0,0,35,6,0,0,35,6,0,0,35,6,0,0,
    35,6,0,0,35,6,0,0,35,6,0,0,35,6,0,0,35,6,0,0,35,6,0,0,59,6,0,0,95,6,0,0,
    131,6,0,0,141,6,0,0,152,6,0,0,167,6,0,0,182,6,0,0,199,6,0,0,216,6,0,0,239,6,0,0,
    248,6,0,0,3,7,0,0,104,7,0,0,104,7,0,0,104,7,0,0,104,7,0,0,24,7,0,0,33,7,0,0,
    42,7,0,0,54,7,0,0,68,7,0,0,104,7,0,0,104,7,0,0,104,7,0,0,104,7,0,0,104,7,0,0,
    78,7,0,0,104,7,0,0,104,7,0,0,104,7,0,0,81,7,0,0,98,7,0,0,37,99,0,0,125,7,0,0,
    179,7,0,0,209,7,0,0,53,8,0,0,124,8,0,0,131,8,0,0,73,110,115,116,114,117,99,116,105,111,110,32,
    108,105,109,105,116,0,0,0,10,9,0,0,10,9,0,0,10,9,0,0,10,9,0,0,10,9,0,0,10,9,0,0,
    10,9,0,0,10,9,0,0,10,9,0,0,10,9,0,0,10,9,0,0,10,9,0,0,10,9,0,0,10,9,0,0,
    10,9,0,0,10,9,0,0,16,9,0,0,20,9,0,0,24,9,0,0,28,9,0,0,32,9,0,0,40,9,0,0,
    48,9,0,0,56,9,0,0,76,9,0,0,94,9,0,0,102,9,0,0,119,9,0,0,127,9,0,0,146,9,0,0,
    154,9,0,0,172,9,0,0,180,9,0,0,191,9,0,0,202,9,0,0,226,9,0,0,238,9,0,0,238,9,0,0,
    238,9,0,0,238,9,0,0,238,9,0,0,238,9,0,0,238,9,0,0,238,9,0,0,238,9,0,0,238,9,0,0,
    238,9,0,0,238,9,0,0,250,9,0,0,8,10,0,0,22,10,0,0,48,10,0,0,62,10,0,0,62,10,0,0,
    62,10,0,0,62,10,0,0,62,10,0,0,62,10,0,0,62,10,0,0,62,10,0,0,62,10,0,0,62,10,0,0,
    62,10,0,0,62,10,0,0,76,10,0,0,81,10,0,0,93,10,0,0,93,10,0,0,93,10,0,0,93,10,0,0,
    93,10,0,0,93,10,0,0,93,10,0,0,93,10,0,0,93,10,0,0,93,10,0,0,93,10,0,0,93,10,0,0,
    93,10,0,0,93,10,0,0,105,10,0,0,110,10,0,0,124,10,0,0,124,10,0,0,124,10,0,0,124,10,0,0,
    124,10,0,0,124,10,0,0,124,10,0,0,124,10,0,0,124,10,0,0,124,10,0,0,124,10,0,0,124,10,0,0,
    124,10,0,0,124,10,0,0,138,10,0,0,138,10,0,0,138,10,0,0,138,10,0,0,138,10,0,0,138,10,0,0,
    138,10,0,0,138,10,0,0,138,10,0,0,138,10,0,0,138,10,0,0,138,10,0,0,138,10,0,0,138,10,0,0,
    138,10,0,0,138,10,0,0,150,10,0,0,150,10,0,0,150,10,0,0,150,10,0,0,150,10,0,0,150,10,0,0,
    150,10,0,0,150,10,0,0,150,10,0,0,150,10,0,0,150,10,0,0,150,10,0,0,150,10,0,0,150,10,0,0,
    150,10,0,0,150,10,0,0,211,8,0,0,164,10,0,0,172,10,0,0,177,10,0,0,216,10,0,0,222,10,0,0,
    230,10,0,0,245,10,0,0,251,10,0,0,4,11,0,0,13,11,0,0,22,11,0,0,31,11,0,0,40,11,0,0,
    49,11,0,0,58,11,0,0,67,11,0,0,67,11,0,0,67,11,0,0,67,11,0,0,67,11,0,0,67,11,0,0,
    165,12,0,0,165,12,0,0,165,12,0,0,165,12,0,0,165,12,0,0,165,12,0,0,165,12,0,0,165,12,0,0,
    165,12,0,0,165,12,0,0,75,11,0,0,86,11,0,0,97,11,0,0,108,11,0,0,119,11,0,0,130,11,0,0,
    141,11,0,0,147,11,0,0,153,11,0,0,162,11,0,0,171,11,0,0,180,11,0,0,189,11,0,0,198,11,0,0,
    210,11,0,0,216,11,0,0,225,11,0,0,234,11,0,0,239,11,0,0,247,11,0,0,9,12,0,0,37,12,0,0,
    46,12,0,0,108,12,0,0,73,78,84,46,68,73,83,75,0,0,0,0,67,97,110,110,111,116,32,111,112,101,110,32,
    37,115,0,0,66,97,100,32,98,111,111,116,32,98,108,111,99,107,0,0,92,110,75,114,111,110,111,115,32,80,52,46,
    49,32,115,116,111,112,112,101,100,32,97,102,116,101,114,32,37,100,32,105,110,115,116,114,117,99,116,105,111,110,115,92,
    110,0,0,0,172,12,0,0,92,0,0,0,142,0,0,0,168,0,0,0,23,1,0,0,87,1,0,0,95,1,0,0,
    104,1,0,0,129,1,0,0,153,1,0,0,157,1,0,0,205,1,0,0,236,1,0,0,16,2,0,0,56,2,0,0,
    119,2,0,0,138,2,0,0,23,3,0,0,31,3,0,0,108,7,0,0,138,8,0,0,161,8,0,0,195,8,0,0,
    22,0,0,0,0,4,0,0,21,0,0,0,64,0,0,0,16,0,0,0,8,0,0,0);

  begin with Image do begin
    Name := 'int'; Path := Name+'.pas';
    Pool := 305; Procs := 23; Code := Procs;
    Multi := 3; Extra := 1096;
    Globals := 29; SetLength(Imports,5);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 254;
    Imports[1].Target := 7;
    Imports[2].Target := 45;
    Imports[3].Target := 6;
    Imports[4].Target := 36;
  end end;

procedure Run841(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B92, B99, B101, B104, B115, B117, B128, B134, B138;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      92: goto B92;
      99: goto B99;
      101: goto B101;
      104: goto B104;
      115: goto B115;
      117: goto B117;
      128: goto B128;
      134: goto B134;
      138: goto B138;
    else D.Trap('invalid continuation') end;
  B92:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(3)];
    if v3=0 then begin D.Step(101); goto B101 end else begin D.Step(99); goto B99 end;
  B99:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B101:
    v1 := D.Words[D.Global(2)];
    if v1=0 then begin D.Step(117); goto B117 end else begin D.Step(104); goto B104 end;
  B104:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+1;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(2);
    PC := 115;
    D.Invoke(D.Target(1),1);
    Exit;
  B115:
    begin D.Step(128); goto B128 end;
  B117:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Pool()+2;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 128;
    D.Invoke(D.Target(1),1);
    Exit;
  B128:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(138); goto B138 end else begin D.Step(134); goto B134 end;
  B134:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B138:
    D.Words[D.Global(3)] := 1;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B142, B147, B149, B154, B162, B166;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      142: goto B142;
      147: goto B147;
      149: goto B149;
      154: goto B154;
      162: goto B162;
      166: goto B166;
    else D.Trap('invalid continuation') end;
  B142:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(3)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(149); goto B149 end else begin D.Step(147); goto B147 end;
  B147:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B149:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 154;
    D.Invoke(D.Target(1),3);
    Exit;
  B154:
    D.Words[D.Global(3)] := 0;
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(166); goto B166 end else begin D.Step(162); goto B162 end;
  B162:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B166:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B168, B173, B178, B187, B192, B197, B199, B201, B209, B215, B217, B225, B231, B235, B238, B242, B244, B250, B252, B258, B264, B268, B275, B277;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      168: goto B168;
      173: goto B173;
      178: goto B178;
      187: goto B187;
      192: goto B192;
      197: goto B197;
      199: goto B199;
      201: goto B201;
      209: goto B209;
      215: goto B215;
      217: goto B217;
      225: goto B225;
      231: goto B231;
      235: goto B235;
      238: goto B238;
      242: goto B242;
      244: goto B244;
      250: goto B250;
      252: goto B252;
      258: goto B258;
      264: goto B264;
      268: goto B268;
      275: goto B275;
      277: goto B277;
    else D.Trap('invalid continuation') end;
  B168:
    D.SaveValues();
    v1 := D.Words[D.Global(3)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(197); goto B197 end end else begin D.Step(173); goto B173 end;
  B173:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(197); goto B197 end end else begin D.Step(178); goto B178 end;
  B178:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 524287);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(197); goto B197 end end else begin D.Step(187); goto B187 end;
  B187:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(197); goto B197 end end else begin D.Step(192); goto B192 end;
  B192:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    D.ResultWord(v2);
    begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Argument();
    if v1=0 then begin D.Step(201); goto B201 end else begin D.Step(199); goto B199 end;
  B199:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B201:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Cardinal(v1) shl (12 and 31));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 209;
    D.Invoke(D.Target(1),18);
    Exit;
  B209:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := D.Argument();
    v6 := Ord(v5 > v4);
    if v6=0 then begin D.Step(217); goto B217 end else begin D.Step(215); goto B215 end;
  B215:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B217:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Cardinal(v2) shl (12 and 31));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 225;
    D.Invoke(D.Target(1),16);
    Exit;
  B225:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(235); goto B235 end else begin D.Step(231); goto B231 end;
  B231:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B235:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(252); goto B252 end else begin D.Step(238); goto B238 end;
  B238:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(244); goto B244 end else begin D.Step(242); goto B242 end;
  B242:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B244:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 250;
    D.Invoke(D.Target(1),31);
    Exit;
  B250:
    begin D.Step(258); goto B258 end;
  B252:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 258;
    D.Invoke(D.Target(1),30);
    Exit;
  B258:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(268); goto B268 end else begin D.Step(264); goto B264 end;
  B264:
    v1 := D.ExternalWord(D.Target(1),9);
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B268:
    v1 := D.ExternalWord(D.Target(1),7);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(277); goto B277 end else begin D.Step(275); goto B275 end;
  B275:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B277:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B279, B284, B291, B296, B303, B312, B314, B325, B329;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      279: goto B279;
      284: goto B284;
      291: goto B291;
      296: goto B296;
      303: goto B303;
      312: goto B312;
      314: goto B314;
      325: goto B325;
      329: goto B329;
    else D.Trap('invalid continuation') end;
  B279:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(312); goto B312 end end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 > 65535);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(312); goto B312 end end else begin D.Step(291); goto B291 end;
  B291:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(312); goto B312 end end else begin D.Step(296); goto B296 end;
  B296:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 > 65535);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(312); goto B312 end end else begin D.Step(303); goto B303 end;
  B303:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Global(4)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    v5 := Ord(v4 > 65535);
    D.ResultWord(v5);
    begin D.Step(312); goto B312 end;
  B312:
    v1 := D.Argument();
    if v1=0 then begin D.Step(329); goto B329 end else begin D.Step(314); goto B314 end;
  B314:
    v1 := D.Pool()+3;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 325;
    D.Invoke(D.Target(4),5);
    Exit;
  B325:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B329:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(19)];
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B343, B344, B346;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      343: goto B343;
      344: goto B344;
      346: goto B346;
    else D.Trap('invalid continuation') end;
  B343:
    PC := 344;
    D.Enter(4,D.Frame^);
    Exit;
  B344:
    D.SaveValues();
    PC := 346;
    D.Enter(4,D.Frame^);
    Exit;
  B346:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (8 and 31));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B351, B352, B354;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      351: goto B351;
      352: goto B352;
      354: goto B354;
    else D.Trap('invalid continuation') end;
  B351:
    PC := 352;
    D.Enter(5,D.Frame^);
    Exit;
  B352:
    D.SaveValues();
    PC := 354;
    D.Enter(5,D.Frame^);
    Exit;
  B354:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(RolDWord(Cardinal(v2),16 and 31));
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B360, B367, B379;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      360: goto B360;
      367: goto B367;
      379: goto B379;
    else D.Trap('invalid continuation') end;
  B360:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Global(17)];
    v3 := Ord(v2 <= 7);
    if v3=0 then begin D.Step(379); goto B379 end else begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Words[D.Global(16)];
    v2 := D.Words[D.Global(17)];
    if (v2<0) or (v2>7) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+(v2))] := v3;
    v4 := D.Global(17);
    Inc(D.Words[D.Check(v4)],1);
    D.ReturnFrame();
    Exit;
  B379:
    D.Words[D.Global(13)] := 1;
    D.Words[D.Global(14)] := 76;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B385, B391, B402;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      385: goto B385;
      391: goto B391;
      402: goto B402;
    else D.Trap('invalid continuation') end;
  B385:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(402); goto B402 end else begin D.Step(391); goto B391 end;
  B391:
    v1 := D.Global(17);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(16)];
    v3 := D.Words[D.Global(17)];
    if (v3<0) or (v3>7) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(v3))];
    D.ResultWord(v4);
    D.ReturnFrame();
    Exit;
  B402:
    D.Words[D.Global(13)] := 1;
    D.Words[D.Global(14)] := 76;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B409;
  var v1, v2: LongInt;
  begin
    case PC of
      409: goto B409;
    else D.Trap('invalid continuation') end;
  B409:
    v1 := D.Words[D.Global(17)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B413, B424, B432, B438, B447, B449, B454;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      413: goto B413;
      424: goto B424;
      432: goto B432;
      438: goto B438;
      447: goto B447;
      449: goto B449;
      454: goto B454;
    else D.Trap('invalid continuation') end;
  B413:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(9)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 424;
    D.Invoke(D.Target(5),2);
    Exit;
  B424:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 432;
    D.Invoke(D.Target(5),2);
    Exit;
  B432:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if v2=0 then begin D.Step(449); goto B449 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(4)];
    v3 := LongInt(RorDWord(Cardinal(1),1 and 31));
    v4 := v2 or (v3);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 447;
    D.Invoke(D.Target(5),2);
    Exit;
  B447:
    begin D.Step(454); goto B454 end;
  B449:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 454;
    D.Invoke(D.Target(5),2);
    Exit;
  B454:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(8)] := v2;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B461, B465, B466, B469, B472, B476, B481, B488;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      461: goto B461;
      465: goto B465;
      466: goto B466;
      469: goto B469;
      472: goto B472;
      476: goto B476;
      481: goto B481;
      488: goto B488;
    else D.Trap('invalid continuation') end;
  B461:
    D.Reserve(1);
    v1 := D.Words[D.Global(9)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(465); goto B465 end;
  B465:
    PC := 466;
    D.Enter(9,D.Frame^);
    Exit;
  B466:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(481); goto B481 end else begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 472;
    D.Enter(8,D.Frame^);
    Exit;
  B472:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 476;
    D.Invoke(D.Target(5),2);
    Exit;
  B476:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(465); goto B465 end;
  B481:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Int64(v1) - (v2));
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 488;
    D.Invoke(D.Target(5),2);
    Exit;
  B488:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B492, B501, B507, B509, B514, B524, B525, B527;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      492: goto B492;
      501: goto B501;
      507: goto B507;
      509: goto B509;
      514: goto B514;
      524: goto B524;
      525: goto B525;
      527: goto B527;
    else D.Trap('invalid continuation') end;
  B492:
    D.Reserve(1);
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    PC := 501;
    D.Invoke(D.Target(5),1);
    Exit;
  B501:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 > 8);
    if v2=0 then begin D.Step(509); goto B509 end else begin D.Step(507); goto B507 end;
  B507:
    D.Words[D.Check(D.Frame^+4)] := 8;
    begin D.Step(509); goto B509 end;
  B509:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(527); goto B527 end else begin D.Step(514); goto B514 end;
  B514:
    v1 := D.Check(D.Frame^+4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Global(9);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Global(9)];
    D.ResultWord(v3);
    PC := 524;
    D.Invoke(D.Target(5),1);
    Exit;
  B524:
    PC := 525;
    D.Enter(7,D.Frame^);
    Exit;
  B525:
    begin D.Step(509); goto B509 end;
  B527:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B528, B533, B534, B539, B546, B553, B560, B567;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      528: goto B528;
      533: goto B533;
      534: goto B534;
      539: goto B539;
      546: goto B546;
      553: goto B553;
      560: goto B560;
      567: goto B567;
    else D.Trap('invalid continuation') end;
  B528:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 533;
    D.Invoke(D.Target(5),2);
    Exit;
  B533:
    PC := 534;
    D.Enter(11,D.Frame^);
    Exit;
  B534:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 539;
    D.Invoke(D.Target(5),2);
    Exit;
  B539:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 546;
    D.Invoke(D.Target(5),2);
    Exit;
  B546:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 553;
    D.Invoke(D.Target(5),2);
    Exit;
  B553:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 560;
    D.Invoke(D.Target(5),2);
    Exit;
  B560:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 567;
    D.Invoke(D.Target(5),2);
    Exit;
  B567:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B568, B573, B577, B582, B587, B595, B602, B609, B616, B623, B630;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      568: goto B568;
      573: goto B573;
      577: goto B577;
      582: goto B582;
      587: goto B587;
      595: goto B595;
      602: goto B602;
      609: goto B609;
      616: goto B616;
      623: goto B623;
      630: goto B630;
    else D.Trap('invalid continuation') end;
  B568:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 573;
    D.Invoke(D.Target(5),2);
    Exit;
  B573:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 577;
    D.Invoke(D.Target(5),1);
    Exit;
  B577:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.ResultWord(v1);
    PC := 582;
    D.Invoke(D.Target(5),1);
    Exit;
  B582:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(v1);
    PC := 587;
    D.Invoke(D.Target(5),4);
    Exit;
  B587:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 595;
    D.Invoke(D.Target(5),1);
    Exit;
  B595:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 602;
    D.Invoke(D.Target(5),1);
    Exit;
  B602:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) + (3));
    D.ResultWord(v3);
    PC := 609;
    D.Invoke(D.Target(5),1);
    Exit;
  B609:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) + (4));
    D.ResultWord(v3);
    PC := 616;
    D.Invoke(D.Target(5),1);
    Exit;
  B616:
    v1 := D.Argument();
    D.Words[D.Global(9)] := v1;
    v2 := D.Words[D.Global(11)];
    v3 := LongInt(Int64(v2) + (5));
    D.ResultWord(v3);
    PC := 623;
    D.Invoke(D.Target(5),1);
    Exit;
  B623:
    v1 := D.Argument();
    D.Words[D.Global(10)] := v1;
    v2 := D.Global(10);
    Dec(D.Words[D.Check(v2)],16);
    PC := 630;
    D.Enter(12,D.Frame^);
    Exit;
  B630:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B631, B639, B645, B646, B649;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      631: goto B631;
      639: goto B639;
      645: goto B645;
      646: goto B646;
      649: goto B649;
    else D.Trap('invalid continuation') end;
  B631:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 639;
    D.Invoke(D.Target(5),1);
    Exit;
  B639:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(11)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 645;
    D.Invoke(D.Target(5),2);
    Exit;
  B645:
    PC := 646;
    D.Enter(13,D.Frame^);
    Exit;
  B646:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Global(11)] := v1;
    PC := 649;
    D.Enter(14,D.Frame^);
    Exit;
  B649:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B650, B659, B664, B676, B682, B690, B697, B700, B704, B707, B708, B713, B719, B725, B726, B731, B736, B742, B749, B750, B755, B761, B762, B768, B775, B776, B788, B790;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      650: goto B650;
      659: goto B659;
      664: goto B664;
      676: goto B676;
      682: goto B682;
      690: goto B690;
      697: goto B697;
      700: goto B700;
      704: goto B704;
      707: goto B707;
      708: goto B708;
      713: goto B713;
      719: goto B719;
      725: goto B725;
      726: goto B726;
      731: goto B731;
      736: goto B736;
      742: goto B742;
      749: goto B749;
      750: goto B750;
      755: goto B755;
      761: goto B761;
      762: goto B762;
      768: goto B768;
      775: goto B775;
      776: goto B776;
      788: goto B788;
      790: goto B790;
    else D.Trap('invalid continuation') end;
  B650:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 <> 71);
    if v3=0 then begin D.Step(682); goto B682 end else begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 <> 1);
    if v2=0 then begin D.Step(682); goto B682 end else begin D.Step(664); goto B664 end;
  B664:
    v1 := D.Pool()+9;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 676;
    D.Invoke(D.Target(4),5);
    Exit;
  B676:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B682:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Global(14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 >= 63);
    if v3=0 then begin D.Step(700); goto B700 end else begin D.Step(690); goto B690 end;
  B690:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 697;
    D.Invoke(D.Target(5),2);
    Exit;
  B697:
    D.Words[D.Check(D.Frame^+4)] := 63;
    begin D.Step(700); goto B700 end;
  B700:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(708); goto B708 end else begin D.Step(704); goto B704 end;
  B704:
    D.ResultWord(6);
    PC := 707;
    D.Enter(16,D.Frame^);
    Exit;
  B707:
    D.ReturnFrame();
    Exit;
  B708:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 12);
    if v2=0 then begin D.Step(726); goto B726 end else begin D.Step(713); goto B713 end;
  B713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 63);
    if v2=0 then begin D.Step(726); goto B726 end else begin D.Step(719); goto B719 end;
  B719:
    v1 := D.Words[D.Global(12)];
    v2 := Ord((Cardinal(0)<32) and Odd(Cardinal(v1) shr (0 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(726); goto B726 end else begin D.Step(725); goto B725 end;
  B725:
    D.ReturnFrame();
    Exit;
  B726:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 >= 2);
    if v2=0 then begin D.Step(750); goto B750 end else begin D.Step(731); goto B731 end;
  B731:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 12);
    if v2=0 then begin D.Step(750); goto B750 end else begin D.Step(736); goto B736 end;
  B736:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(12)];
    v3 := Ord((Cardinal(v1)<32) and Odd(Cardinal(v2) shr (v1 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(750); goto B750 end else begin D.Step(742); goto B742 end;
  B742:
    v1 := D.Words[D.Global(11)];
    v2 := LongInt(Int64(v1) + (6));
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 749;
    D.Invoke(D.Target(5),2);
    Exit;
  B749:
    D.ReturnFrame();
    Exit;
  B750:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(762); goto B762 end else begin D.Step(755); goto B755 end;
  B755:
    v1 := D.Words[D.Global(12)];
    v2 := Ord((Cardinal(1)<32) and Odd(Cardinal(v1) shr (1 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(762); goto B762 end else begin D.Step(761); goto B761 end;
  B761:
    D.ReturnFrame();
    Exit;
  B762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 63);
    if v2=0 then begin D.Step(776); goto B776 end else begin D.Step(768); goto B768 end;
  B768:
    v1 := D.Words[D.Global(12)];
    v2 := Ord((Cardinal(31)<32) and Odd(Cardinal(v1) shr (31 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(776); goto B776 end else begin D.Step(775); goto B775 end;
  B775:
    D.ReturnFrame();
    Exit;
  B776:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (v1));
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v5);
    PC := 788;
    D.Invoke(D.Target(5),1);
    Exit;
  B788:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 790;
    D.Enter(15,D.Frame^);
    Exit;
  B790:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B791, B798;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      791: goto B791;
      798: goto B798;
    else D.Trap('invalid continuation') end;
  B791:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(4);
    Dec(D.Words[D.Check(v2)],1);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 798;
    D.Enter(16,D.Frame^);
    Exit;
  B798:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B799, B816, B819, B826, B830, B831, B832, B834, B836, B838, B840, B847, B850, B852, B855, B858, B860, B865, B870, B878, B882, B885, B891, B898, B900, B902, B911, B917, B921, B931, B934, B936, B941, B944, B946, B951, B956, B959, B966, B970, B971, B975, B978, B980, B982, B998, B1006, B1011, B1021, B1025, B1028, B1035, B1037, B1044, B1048, B1049, B1052, B1058, B1062, B1063, B1065, B1067, B1068, B1072, B1076, B1077, B1080, B1082, B1083, B1087, B1091, B1092, B1094, B1096, B1097, B1103, B1109, B1113, B1124, B1125, B1127, B1128, B1134, B1137, B1141, B1149, B1155, B1157, B1160, B1161, B1162, B1166, B1169, B1175, B1189, B1207;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      799: goto B799;
      816: goto B816;
      819: goto B819;
      826: goto B826;
      830: goto B830;
      831: goto B831;
      832: goto B832;
      834: goto B834;
      836: goto B836;
      838: goto B838;
      840: goto B840;
      847: goto B847;
      850: goto B850;
      852: goto B852;
      855: goto B855;
      858: goto B858;
      860: goto B860;
      865: goto B865;
      870: goto B870;
      878: goto B878;
      882: goto B882;
      885: goto B885;
      891: goto B891;
      898: goto B898;
      900: goto B900;
      902: goto B902;
      911: goto B911;
      917: goto B917;
      921: goto B921;
      931: goto B931;
      934: goto B934;
      936: goto B936;
      941: goto B941;
      944: goto B944;
      946: goto B946;
      951: goto B951;
      956: goto B956;
      959: goto B959;
      966: goto B966;
      970: goto B970;
      971: goto B971;
      975: goto B975;
      978: goto B978;
      980: goto B980;
      982: goto B982;
      998: goto B998;
      1006: goto B1006;
      1011: goto B1011;
      1021: goto B1021;
      1025: goto B1025;
      1028: goto B1028;
      1035: goto B1035;
      1037: goto B1037;
      1044: goto B1044;
      1048: goto B1048;
      1049: goto B1049;
      1052: goto B1052;
      1058: goto B1058;
      1062: goto B1062;
      1063: goto B1063;
      1065: goto B1065;
      1067: goto B1067;
      1068: goto B1068;
      1072: goto B1072;
      1076: goto B1076;
      1077: goto B1077;
      1080: goto B1080;
      1082: goto B1082;
      1083: goto B1083;
      1087: goto B1087;
      1091: goto B1091;
      1092: goto B1092;
      1094: goto B1094;
      1096: goto B1096;
      1097: goto B1097;
      1103: goto B1103;
      1109: goto B1109;
      1113: goto B1113;
      1124: goto B1124;
      1125: goto B1125;
      1127: goto B1127;
      1128: goto B1128;
      1134: goto B1134;
      1137: goto B1137;
      1141: goto B1141;
      1149: goto B1149;
      1155: goto B1155;
      1157: goto B1157;
      1160: goto B1160;
      1161: goto B1161;
      1162: goto B1162;
      1166: goto B1166;
      1169: goto B1169;
      1175: goto B1175;
      1189: goto B1189;
      1207: goto B1207;
    else D.Trap('invalid continuation') end;
  B799:
    D.Reserve(12);
    v1 := D.Pool()+14;
    D.Words[D.Check(D.Frame^+15)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) - (184));
    v4 := Ord((v3>=0) and (v3<=71));
    D.ResultWord(v3);
    if v4=0 then begin PC := 1895; Exit end else begin D.Step(816); goto B816 end;
  B816:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B819:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(831); goto B831 end else begin D.Step(826); goto B826 end;
  B826:
    D.ResultWord(64);
    PC := 830;
    D.Enter(17,D.Frame^);
    Exit;
  B830:
    D.ReturnFrame();
    Exit;
  B831:
    PC := 832;
    D.Enter(4,D.Frame^);
    Exit;
  B832:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 834;
    D.Enter(8,D.Frame^);
    Exit;
  B834:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    PC := 836;
    D.Enter(8,D.Frame^);
    Exit;
  B836:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    PC := 838;
    D.Enter(8,D.Frame^);
    Exit;
  B838:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    PC := 840;
    D.Enter(5,D.Frame^);
    Exit;
  B840:
    v1 := D.Words[D.Global(4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := Ord(v4=0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(850); goto B850 end end else begin D.Step(847); goto B847 end;
  B847:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    begin D.Step(850); goto B850 end;
  B850:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(858); goto B858 end end else begin D.Step(852); goto B852 end;
  B852:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(882); goto B882 end else begin D.Step(855); goto B855 end;
  B855:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    begin D.Step(858); goto B858 end;
  B858:
    v1 := D.Argument();
    if v1=0 then begin D.Step(882); goto B882 end else begin D.Step(860); goto B860 end;
  B860:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 865;
    D.Invoke(D.Target(5),2);
    Exit;
  B865:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 870;
    D.Invoke(D.Target(5),2);
    Exit;
  B870:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 878;
    D.Invoke(D.Target(5),2);
    Exit;
  B878:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B882:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B885:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) - (1));
    D.ResultWord(v2);
    PC := 891;
    D.Invoke(D.Target(5),1);
    Exit;
  B891:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) - (2));
    D.ResultWord(v3);
    PC := 898;
    D.Invoke(D.Target(5),1);
    Exit;
  B898:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    PC := 900;
    D.Enter(4,D.Frame^);
    Exit;
  B900:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 902;
    D.Enter(5,D.Frame^);
    Exit;
  B902:
    v1 := D.Argument();
    v2 := -(v1);
    v3 := D.Words[D.Global(4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := Ord((Cardinal(7)<32) and Odd(Cardinal(v5) shr (7 and 31)));
    if v6=0 then begin D.Step(917); goto B917 end else begin D.Step(911); goto B911 end;
  B911:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (256));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(917); goto B917 end;
  B917:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 921;
    D.Invoke(D.Target(5),1);
    Exit;
  B921:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.ResultWord(0); begin D.Step(934); goto B934 end end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(934); goto B934 end;
  B934:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(944); goto B944 end end else begin D.Step(936); goto B936 end;
  B936:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(951); goto B951 end else begin D.Step(941); goto B941 end;
  B941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    begin D.Step(944); goto B944 end;
  B944:
    v1 := D.Argument();
    if v1=0 then begin D.Step(951); goto B951 end else begin D.Step(946); goto B946 end;
  B946:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],2);
    D.ReturnFrame();
    Exit;
  B951:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 956;
    D.Invoke(D.Target(5),2);
    Exit;
  B956:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B959:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(971); goto B971 end else begin D.Step(966); goto B966 end;
  B966:
    D.ResultWord(64);
    PC := 970;
    D.Enter(17,D.Frame^);
    Exit;
  B970:
    D.ReturnFrame();
    Exit;
  B971:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 975;
    D.Enter(5,D.Frame^);
    Exit;
  B975:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    PC := 978;
    D.Enter(8,D.Frame^);
    Exit;
  B978:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 980;
    D.Enter(5,D.Frame^);
    Exit;
  B980:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    PC := 982;
    D.Enter(5,D.Frame^);
    Exit;
  B982:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Global(4)];
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := D.Words[D.Check(D.Frame^+13)];
    v5 := LongInt(Int64(v3) - (v4));
    v6 := LongInt(Int64(2) * (v5));
    v7 := LongInt(Int64(v2) + (v6));
    v8 := LongInt(Int64(v7) + (4));
    D.Words[D.Check(D.Frame^+4)] := v8;
    v9 := D.Words[D.Global(9)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 998;
    D.Invoke(D.Target(5),2);
    Exit;
  B998:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1021); goto B1021 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1021); goto B1021 end else begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Global(4);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) + (1));
    v6 := LongInt(Int64(2) * (v5));
    Inc(D.Words[D.Check(v1)],v6);
    begin D.Step(1021); goto B1021 end;
  B1021:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1025;
    D.Enter(5,D.Frame^);
    Exit;
  B1025:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    D.ReturnFrame();
    Exit;
  B1028:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    PC := 1035;
    D.Invoke(D.Target(5),1);
    Exit;
  B1035:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B1037:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1049); goto B1049 end else begin D.Step(1044); goto B1044 end;
  B1044:
    D.ResultWord(64);
    PC := 1048;
    D.Enter(17,D.Frame^);
    Exit;
  B1048:
    D.ReturnFrame();
    Exit;
  B1049:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1052;
    D.Enter(5,D.Frame^);
    Exit;
  B1052:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Global(4)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 1058;
    D.Invoke(D.Target(5),2);
    Exit;
  B1058:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1062:
    PC := 1063;
    D.Enter(8,D.Frame^);
    Exit;
  B1063:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1072); goto B1072 end else begin D.Step(1065); goto B1065 end;
  B1065:
    D.ResultWord(1);
    PC := 1067;
    D.Enter(7,D.Frame^);
    Exit;
  B1067:
    PC := 1068;
    D.Enter(4,D.Frame^);
    Exit;
  B1068:
    v1 := D.Words[D.Global(4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    D.Words[D.Global(4)] := v3;
    D.ReturnFrame();
    Exit;
  B1072:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1076:
    PC := 1077;
    D.Enter(8,D.Frame^);
    Exit;
  B1077:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1087); goto B1087 end else begin D.Step(1080); goto B1080 end;
  B1080:
    D.ResultWord(0);
    PC := 1082;
    D.Enter(7,D.Frame^);
    Exit;
  B1082:
    PC := 1083;
    D.Enter(4,D.Frame^);
    Exit;
  B1083:
    v1 := D.Words[D.Global(4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (v1));
    D.Words[D.Global(4)] := v3;
    D.ReturnFrame();
    Exit;
  B1087:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1091:
    PC := 1092;
    D.Enter(8,D.Frame^);
    Exit;
  B1092:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 1094;
    D.Enter(8,D.Frame^);
    Exit;
  B1094:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1096;
    D.Enter(8,D.Frame^);
    Exit;
  B1096:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin PC := 1899; Exit end else begin D.Step(1103); goto B1103 end;
  B1103:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1109;
    D.Invoke(D.Target(5),1);
    Exit;
  B1109:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1113;
    D.Invoke(D.Target(5),2);
    Exit;
  B1113:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(1097); goto B1097 end;
  B1124:
    PC := 1125;
    D.Enter(8,D.Frame^);
    Exit;
  B1125:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    PC := 1127;
    D.Enter(4,D.Frame^);
    Exit;
  B1127:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    begin D.Step(1128); goto B1128 end;
  B1128:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin PC := 1899; Exit end else begin D.Step(1134); goto B1134 end;
  B1134:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1137;
    D.Enter(6,D.Frame^);
    Exit;
  B1137:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1141;
    D.Invoke(D.Target(5),2);
    Exit;
  B1141:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1128); goto B1128 end;
  B1149:
    v1 := D.Words[D.Global(7)];
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1155;
    D.Invoke(D.Target(5),1);
    Exit;
  B1155:
    D.SaveValues();
    PC := 1157;
    D.Enter(5,D.Frame^);
    Exit;
  B1157:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 1160;
    D.Enter(7,D.Frame^);
    Exit;
  B1160:
    D.ReturnFrame();
    Exit;
  B1161:
    PC := 1162;
    D.Enter(8,D.Frame^);
    Exit;
  B1162:
    v1 := D.Argument();
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Check(D.Frame^+4)] := v2;
    PC := 1166;
    D.Enter(8,D.Frame^);
    Exit;
  B1166:
    v1 := D.Argument();
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1169); goto B1169 end;
  B1169:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,2 and 31);
    D.ResultWord(v2);
    PC := 1175;
    D.Invoke(D.Target(5),1);
    Exit;
  B1175:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (3);
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := SarLongInt(v6,2 and 31);
    D.ResultWord(v7);
    PC := 1189;
    D.Invoke(D.Target(5),1);
    Exit;
  B1189:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := v3 and (3);
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := Ord(v8=0);
    if v9<>0 then begin D.ResultWord(1); begin PC := 1214; Exit end end else begin D.Step(1207); goto B1207 end;
  B1207:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1=0);
    if v2<>0 then begin D.ResultWord(1); begin PC := 1214; Exit end end else begin PC := 1211; Exit end;
  end;
  procedure Routine18_1;
  label B1211, B1214, B1216, B1218, B1220, B1221, B1224, B1225, B1230, B1234, B1240, B1242, B1243, B1247, B1248, B1249, B1250, B1252, B1254, B1257, B1262, B1265, B1268, B1270, B1272, B1276, B1277, B1278, B1280, B1283, B1288, B1291, B1294, B1296, B1300, B1301, B1302, B1310, B1312, B1316, B1317, B1319, B1324, B1325, B1333, B1340, B1341, B1346, B1354, B1361, B1374, B1378, B1383, B1388, B1390, B1397, B1403, B1405, B1412, B1416, B1417, B1420, B1427, B1437, B1441, B1445, B1450, B1455, B1462, B1464, B1471, B1475, B1476, B1477, B1479, B1481, B1486, B1488, B1495, B1499, B1500, B1507, B1511, B1528, B1533, B1538, B1545, B1547, B1554, B1558, B1559, B1560, B1564, B1569, B1571, B1578;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1211: goto B1211;
      1214: goto B1214;
      1216: goto B1216;
      1218: goto B1218;
      1220: goto B1220;
      1221: goto B1221;
      1224: goto B1224;
      1225: goto B1225;
      1230: goto B1230;
      1234: goto B1234;
      1240: goto B1240;
      1242: goto B1242;
      1243: goto B1243;
      1247: goto B1247;
      1248: goto B1248;
      1249: goto B1249;
      1250: goto B1250;
      1252: goto B1252;
      1254: goto B1254;
      1257: goto B1257;
      1262: goto B1262;
      1265: goto B1265;
      1268: goto B1268;
      1270: goto B1270;
      1272: goto B1272;
      1276: goto B1276;
      1277: goto B1277;
      1278: goto B1278;
      1280: goto B1280;
      1283: goto B1283;
      1288: goto B1288;
      1291: goto B1291;
      1294: goto B1294;
      1296: goto B1296;
      1300: goto B1300;
      1301: goto B1301;
      1302: goto B1302;
      1310: goto B1310;
      1312: goto B1312;
      1316: goto B1316;
      1317: goto B1317;
      1319: goto B1319;
      1324: goto B1324;
      1325: goto B1325;
      1333: goto B1333;
      1340: goto B1340;
      1341: goto B1341;
      1346: goto B1346;
      1354: goto B1354;
      1361: goto B1361;
      1374: goto B1374;
      1378: goto B1378;
      1383: goto B1383;
      1388: goto B1388;
      1390: goto B1390;
      1397: goto B1397;
      1403: goto B1403;
      1405: goto B1405;
      1412: goto B1412;
      1416: goto B1416;
      1417: goto B1417;
      1420: goto B1420;
      1427: goto B1427;
      1437: goto B1437;
      1441: goto B1441;
      1445: goto B1445;
      1450: goto B1450;
      1455: goto B1455;
      1462: goto B1462;
      1464: goto B1464;
      1471: goto B1471;
      1475: goto B1475;
      1476: goto B1476;
      1477: goto B1477;
      1479: goto B1479;
      1481: goto B1481;
      1486: goto B1486;
      1488: goto B1488;
      1495: goto B1495;
      1499: goto B1499;
      1500: goto B1500;
      1507: goto B1507;
      1511: goto B1511;
      1528: goto B1528;
      1533: goto B1533;
      1538: goto B1538;
      1545: goto B1545;
      1547: goto B1547;
      1554: goto B1554;
      1558: goto B1558;
      1559: goto B1559;
      1560: goto B1560;
      1564: goto B1564;
      1569: goto B1569;
      1571: goto B1571;
      1578: goto B1578;
    else D.Trap('invalid continuation') end;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    begin D.Step(1214); goto B1214 end;
  B1214:
    v1 := D.Argument();
    if v1=0 then begin PC := 1169; Exit end else begin D.Step(1216); goto B1216 end;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1218;
    D.Enter(7,D.Frame^);
    Exit;
  B1218:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1220;
    D.Enter(7,D.Frame^);
    Exit;
  B1220:
    D.ReturnFrame();
    Exit;
  B1221:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1224;
    D.Enter(4,D.Frame^);
    Exit;
  B1224:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    begin D.Step(1225); goto B1225 end;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1240); goto B1240 end else begin D.Step(1230); goto B1230 end;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1234;
    D.Invoke(D.Target(5),1);
    Exit;
  B1234:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v2)],1);
    begin D.Step(1225); goto B1225 end;
  B1240:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1242;
    D.Enter(7,D.Frame^);
    Exit;
  B1242:
    D.ReturnFrame();
    Exit;
  B1243:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    PC := 1247;
    D.Invoke(D.Target(5),1);
    Exit;
  B1247:
    PC := 1248;
    D.Enter(7,D.Frame^);
    Exit;
  B1248:
    D.ReturnFrame();
    Exit;
  B1249:
    PC := 1250;
    D.Enter(8,D.Frame^);
    Exit;
  B1250:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    PC := 1252;
    D.Enter(8,D.Frame^);
    Exit;
  B1252:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    PC := 1254;
    D.Enter(8,D.Frame^);
    Exit;
  B1254:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 1257;
    D.Enter(7,D.Frame^);
    Exit;
  B1257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    v3 := Ord(v1 < v2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1265); goto B1265 end end else begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(1265); goto B1265 end;
  B1265:
    v1 := D.Argument();
    if v1=0 then begin PC := 1899; Exit end else begin D.Step(1268); goto B1268 end;
  B1268:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 1270;
    D.Enter(7,D.Frame^);
    Exit;
  B1270:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 1272;
    D.Enter(7,D.Frame^);
    Exit;
  B1272:
    D.ResultWord(74);
    PC := 1276;
    D.Enter(16,D.Frame^);
    Exit;
  B1276:
    D.ReturnFrame();
    Exit;
  B1277:
    PC := 1278;
    D.Enter(8,D.Frame^);
    Exit;
  B1278:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    PC := 1280;
    D.Enter(8,D.Frame^);
    Exit;
  B1280:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 1283;
    D.Enter(7,D.Frame^);
    Exit;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1291); goto B1291 end end else begin D.Step(1288); goto B1288 end;
  B1288:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    begin D.Step(1291); goto B1291 end;
  B1291:
    v1 := D.Argument();
    if v1=0 then begin PC := 1899; Exit end else begin D.Step(1294); goto B1294 end;
  B1294:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    PC := 1296;
    D.Enter(7,D.Frame^);
    Exit;
  B1296:
    D.ResultWord(74);
    PC := 1300;
    D.Enter(16,D.Frame^);
    Exit;
  B1300:
    D.ReturnFrame();
    Exit;
  B1301:
    PC := 1302;
    D.Enter(8,D.Frame^);
    Exit;
  B1302:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(10)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1317); goto B1317 end else begin D.Step(1310); goto B1310 end;
  B1310:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 1312;
    D.Enter(7,D.Frame^);
    Exit;
  B1312:
    D.ResultWord(64);
    PC := 1316;
    D.Enter(17,D.Frame^);
    Exit;
  B1316:
    D.ReturnFrame();
    Exit;
  B1317:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 1319;
    D.Enter(7,D.Frame^);
    Exit;
  B1319:
    v1 := D.Global(9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  B1324:
    PC := 1325;
    D.Enter(4,D.Frame^);
    Exit;
  B1325:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := D.Words[D.Global(10)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(1341); goto B1341 end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    D.ResultWord(64);
    PC := 1340;
    D.Enter(17,D.Frame^);
    Exit;
  B1340:
    D.ReturnFrame();
    Exit;
  B1341:
    v1 := D.Global(9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    Inc(D.Words[D.Check(v1)],v2);
    D.ReturnFrame();
    Exit;
  B1346:
    v1 := D.Words[D.Global(8)];
    D.Words[D.Global(9)] := v1;
    v2 := LongInt(Int64(v1) + (1));
    D.ResultWord(v2);
    PC := 1354;
    D.Invoke(D.Target(5),1);
    Exit;
  B1354:
    v1 := D.Argument();
    D.Words[D.Global(8)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v2) + (2));
    D.ResultWord(v3);
    PC := 1361;
    D.Invoke(D.Target(5),1);
    Exit;
  B1361:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := v1 and (65535);
    D.Words[D.Global(4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((Cardinal(31)<32) and Odd(Cardinal(v3) shr (31 and 31)));
    if v4=0 then begin D.Step(1390); goto B1390 end else begin D.Step(1374); goto B1374 end;
  B1374:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    PC := 1378;
    D.Invoke(D.Target(5),1);
    Exit;
  B1378:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.ResultWord(v1);
    PC := 1383;
    D.Invoke(D.Target(5),1);
    Exit;
  B1383:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(v1);
    PC := 1388;
    D.Invoke(D.Target(5),4);
    Exit;
  B1388:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    begin D.Step(1390); goto B1390 end;
  B1390:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((Cardinal(30)<32) and Odd(Cardinal(v1) shr (30 and 31)));
    if v2=0 then begin PC := 1899; Exit end else begin D.Step(1397); goto B1397 end;
  B1397:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 1403;
    D.Invoke(D.Target(5),1);
    Exit;
  B1403:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    D.ReturnFrame();
    Exit;
  B1405:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1417); goto B1417 end else begin D.Step(1412); goto B1412 end;
  B1412:
    D.ResultWord(64);
    PC := 1416;
    D.Enter(17,D.Frame^);
    Exit;
  B1416:
    D.ReturnFrame();
    Exit;
  B1417:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1420;
    D.Enter(4,D.Frame^);
    Exit;
  B1420:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 1427;
    D.Invoke(D.Target(5),1);
    Exit;
  B1427:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := v1 and (4194303);
    D.Words[D.Check(D.Frame^+5)] := v2;
    PC := 1437;
    D.Enter(4,D.Frame^);
    Exit;
  B1437:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1441;
    D.Enter(10,D.Frame^);
    Exit;
  B1441:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1445;
    D.Invoke(D.Target(5),1);
    Exit;
  B1445:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.ResultWord(v1);
    PC := 1450;
    D.Invoke(D.Target(5),1);
    Exit;
  B1450:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(v1);
    PC := 1455;
    D.Invoke(D.Target(5),4);
    Exit;
  B1455:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Global(4)] := v3;
    PC := 1462;
    D.Enter(6,D.Frame^);
    Exit;
  B1462:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B1464:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1476); goto B1476 end else begin D.Step(1471); goto B1471 end;
  B1471:
    D.ResultWord(64);
    PC := 1475;
    D.Enter(17,D.Frame^);
    Exit;
  B1475:
    D.ReturnFrame();
    Exit;
  B1476:
    PC := 1477;
    D.Enter(4,D.Frame^);
    Exit;
  B1477:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1479;
    D.Enter(8,D.Frame^);
    Exit;
  B1479:
    D.ResultWord(0);
    PC := 1481;
    D.Enter(10,D.Frame^);
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Global(4)] := v2;
    PC := 1486;
    D.Enter(6,D.Frame^);
    Exit;
  B1486:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B1488:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1500); goto B1500 end else begin D.Step(1495); goto B1495 end;
  B1495:
    D.ResultWord(64);
    PC := 1499;
    D.Enter(17,D.Frame^);
    Exit;
  B1499:
    D.ReturnFrame();
    Exit;
  B1500:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    PC := 1507;
    D.Invoke(D.Target(5),1);
    Exit;
  B1507:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(7)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1511;
    D.Enter(10,D.Frame^);
    Exit;
  B1511:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Bytes[D.ByteIndex(v1,3)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (16777215);
    D.Words[D.Check(D.Frame^+4)] := v4;
    D.ResultWord(v4);
    PC := 1528;
    D.Invoke(D.Target(5),1);
    Exit;
  B1528:
    v1 := D.Argument();
    D.Words[D.Global(7)] := v1;
    D.ResultWord(v1);
    PC := 1533;
    D.Invoke(D.Target(5),1);
    Exit;
  B1533:
    v1 := D.Argument();
    D.Words[D.Global(6)] := v1;
    D.ResultWord(v1);
    PC := 1538;
    D.Invoke(D.Target(5),4);
    Exit;
  B1538:
    v1 := D.Argument();
    D.Words[D.Global(19)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Global(4)] := v3;
    PC := 1545;
    D.Enter(6,D.Frame^);
    Exit;
  B1545:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B1547:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1559); goto B1559 end else begin D.Step(1554); goto B1554 end;
  B1554:
    D.ResultWord(64);
    PC := 1558;
    D.Enter(17,D.Frame^);
    Exit;
  B1558:
    D.ReturnFrame();
    Exit;
  B1559:
    PC := 1560;
    D.Enter(4,D.Frame^);
    Exit;
  B1560:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(8)];
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1564;
    D.Enter(10,D.Frame^);
    Exit;
  B1564:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Cardinal(v1) shl (2 and 31));
    D.Words[D.Global(4)] := v2;
    PC := 1569;
    D.Enter(6,D.Frame^);
    Exit;
  B1569:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B1571:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin PC := 1583; Exit end else begin D.Step(1578); goto B1578 end;
  B1578:
    D.ResultWord(64);
    PC := 1582;
    D.Enter(17,D.Frame^);
    Exit;
  end;
  procedure Routine18_2;
  label B1582, B1583, B1586, B1593, B1595, B1596, B1602, B1606, B1608, B1610, B1614, B1615, B1616, B1623, B1630, B1631, B1632, B1638, B1642, B1644, B1646, B1650, B1651, B1652, B1659, B1666, B1667, B1668, B1670, B1676, B1677, B1678, B1680, B1687, B1688, B1689, B1696, B1702, B1703, B1704, B1711, B1717, B1718, B1719, B1721, B1728, B1734, B1735, B1736, B1738, B1745, B1751, B1752, B1759, B1763, B1764, B1767, B1771, B1775, B1782, B1783, B1784, B1785, B1787, B1789, B1794, B1795, B1796, B1798, B1807, B1815, B1816, B1817, B1819, B1822, B1824, B1825, B1828, B1833, B1834, B1837, B1844, B1845, B1846, B1849, B1855, B1859, B1860, B1861, B1863, B1867, B1869, B1870, B1872, B1873, B1881;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1582: goto B1582;
      1583: goto B1583;
      1586: goto B1586;
      1593: goto B1593;
      1595: goto B1595;
      1596: goto B1596;
      1602: goto B1602;
      1606: goto B1606;
      1608: goto B1608;
      1610: goto B1610;
      1614: goto B1614;
      1615: goto B1615;
      1616: goto B1616;
      1623: goto B1623;
      1630: goto B1630;
      1631: goto B1631;
      1632: goto B1632;
      1638: goto B1638;
      1642: goto B1642;
      1644: goto B1644;
      1646: goto B1646;
      1650: goto B1650;
      1651: goto B1651;
      1652: goto B1652;
      1659: goto B1659;
      1666: goto B1666;
      1667: goto B1667;
      1668: goto B1668;
      1670: goto B1670;
      1676: goto B1676;
      1677: goto B1677;
      1678: goto B1678;
      1680: goto B1680;
      1687: goto B1687;
      1688: goto B1688;
      1689: goto B1689;
      1696: goto B1696;
      1702: goto B1702;
      1703: goto B1703;
      1704: goto B1704;
      1711: goto B1711;
      1717: goto B1717;
      1718: goto B1718;
      1719: goto B1719;
      1721: goto B1721;
      1728: goto B1728;
      1734: goto B1734;
      1735: goto B1735;
      1736: goto B1736;
      1738: goto B1738;
      1745: goto B1745;
      1751: goto B1751;
      1752: goto B1752;
      1759: goto B1759;
      1763: goto B1763;
      1764: goto B1764;
      1767: goto B1767;
      1771: goto B1771;
      1775: goto B1775;
      1782: goto B1782;
      1783: goto B1783;
      1784: goto B1784;
      1785: goto B1785;
      1787: goto B1787;
      1789: goto B1789;
      1794: goto B1794;
      1795: goto B1795;
      1796: goto B1796;
      1798: goto B1798;
      1807: goto B1807;
      1815: goto B1815;
      1816: goto B1816;
      1817: goto B1817;
      1819: goto B1819;
      1822: goto B1822;
      1824: goto B1824;
      1825: goto B1825;
      1828: goto B1828;
      1833: goto B1833;
      1834: goto B1834;
      1837: goto B1837;
      1844: goto B1844;
      1845: goto B1845;
      1846: goto B1846;
      1849: goto B1849;
      1855: goto B1855;
      1859: goto B1859;
      1860: goto B1860;
      1861: goto B1861;
      1863: goto B1863;
      1867: goto B1867;
      1869: goto B1869;
      1870: goto B1870;
      1872: goto B1872;
      1873: goto B1873;
      1881: goto B1881;
    else D.Trap('invalid continuation') end;
  B1582:
    D.ReturnFrame();
    Exit;
  B1583:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 1586;
    D.Enter(10,D.Frame^);
    Exit;
  B1586:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (15);
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Global(4)] := v3;
    PC := 1593;
    D.Enter(6,D.Frame^);
    Exit;
  B1593:
    v1 := D.Argument();
    D.Words[D.Global(4)] := v1;
    D.ReturnFrame();
    Exit;
  B1595:
    PC := 1596;
    D.Enter(8,D.Frame^);
    Exit;
  B1596:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1606); goto B1606 end end else begin D.Step(1602); goto B1602 end;
  B1602:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 31);
    D.ResultWord(v2);
    begin D.Step(1606); goto B1606 end;
  B1606:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1615); goto B1615 end else begin D.Step(1608); goto B1608 end;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1610;
    D.Enter(7,D.Frame^);
    Exit;
  B1610:
    D.ResultWord(74);
    PC := 1614;
    D.Enter(16,D.Frame^);
    Exit;
  B1614:
    D.ReturnFrame();
    Exit;
  B1615:
    PC := 1616;
    D.Enter(8,D.Frame^);
    Exit;
  B1616:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1623;
    D.Invoke(D.Target(5),1);
    Exit;
  B1623:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := D.Argument();
    v5 := v4 or (v3);
    D.ResultWord(v5);
    PC := 1630;
    D.Invoke(D.Target(5),2);
    Exit;
  B1630:
    D.ReturnFrame();
    Exit;
  B1631:
    PC := 1632;
    D.Enter(8,D.Frame^);
    Exit;
  B1632:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1642); goto B1642 end end else begin D.Step(1638); goto B1638 end;
  B1638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 31);
    D.ResultWord(v2);
    begin D.Step(1642); goto B1642 end;
  B1642:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1651); goto B1651 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1646;
    D.Enter(7,D.Frame^);
    Exit;
  B1646:
    D.ResultWord(74);
    PC := 1650;
    D.Enter(16,D.Frame^);
    Exit;
  B1650:
    D.ReturnFrame();
    Exit;
  B1651:
    PC := 1652;
    D.Enter(8,D.Frame^);
    Exit;
  B1652:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1659;
    D.Invoke(D.Target(5),1);
    Exit;
  B1659:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    v4 := D.Argument();
    v5 := v4 and not (v3);
    D.ResultWord(v5);
    PC := 1666;
    D.Invoke(D.Target(5),2);
    Exit;
  B1666:
    D.ReturnFrame();
    Exit;
  B1667:
    PC := 1668;
    D.Enter(8,D.Frame^);
    Exit;
  B1668:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 1670;
    D.Enter(8,D.Frame^);
    Exit;
  B1670:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v1 and not (v2);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    PC := 1676;
    D.Enter(7,D.Frame^);
    Exit;
  B1676:
    D.ReturnFrame();
    Exit;
  B1677:
    PC := 1678;
    D.Enter(8,D.Frame^);
    Exit;
  B1678:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 1680;
    D.Enter(8,D.Frame^);
    Exit;
  B1680:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := v2 and not (v1);
    v4 := Ord(v3=0);
    D.ResultWord(v4);
    PC := 1687;
    D.Enter(7,D.Frame^);
    Exit;
  B1687:
    D.ReturnFrame();
    Exit;
  B1688:
    PC := 1689;
    D.Enter(8,D.Frame^);
    Exit;
  B1689:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1696;
    D.Invoke(D.Target(5),1);
    Exit;
  B1696:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) + (1));
    D.ResultWord(v3);
    PC := 1702;
    D.Invoke(D.Target(5),2);
    Exit;
  B1702:
    D.ReturnFrame();
    Exit;
  B1703:
    PC := 1704;
    D.Enter(8,D.Frame^);
    Exit;
  B1704:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1711;
    D.Invoke(D.Target(5),1);
    Exit;
  B1711:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    PC := 1717;
    D.Invoke(D.Target(5),2);
    Exit;
  B1717:
    D.ReturnFrame();
    Exit;
  B1718:
    PC := 1719;
    D.Enter(8,D.Frame^);
    Exit;
  B1719:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1721;
    D.Enter(8,D.Frame^);
    Exit;
  B1721:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1728;
    D.Invoke(D.Target(5),1);
    Exit;
  B1728:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 1734;
    D.Invoke(D.Target(5),2);
    Exit;
  B1734:
    D.ReturnFrame();
    Exit;
  B1735:
    PC := 1736;
    D.Enter(8,D.Frame^);
    Exit;
  B1736:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1738;
    D.Enter(8,D.Frame^);
    Exit;
  B1738:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 1745;
    D.Invoke(D.Target(5),1);
    Exit;
  B1745:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.ResultWord(v4);
    PC := 1751;
    D.Invoke(D.Target(5),2);
    Exit;
  B1751:
    D.ReturnFrame();
    Exit;
  B1752:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1764); goto B1764 end else begin D.Step(1759); goto B1759 end;
  B1759:
    D.ResultWord(64);
    PC := 1763;
    D.Enter(17,D.Frame^);
    Exit;
  B1763:
    D.ReturnFrame();
    Exit;
  B1764:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1767;
    D.Enter(8,D.Frame^);
    Exit;
  B1767:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1771;
    D.Invoke(D.Target(5),2);
    Exit;
  B1771:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1775:
    v1 := D.Global(9);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(9)];
    D.ResultWord(v2);
    PC := 1782;
    D.Invoke(D.Target(5),1);
    Exit;
  B1782:
    PC := 1783;
    D.Enter(7,D.Frame^);
    Exit;
  B1783:
    D.ReturnFrame();
    Exit;
  B1784:
    PC := 1785;
    D.Enter(8,D.Frame^);
    Exit;
  B1785:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 1787;
    D.Enter(8,D.Frame^);
    Exit;
  B1787:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1789;
    D.Enter(8,D.Frame^);
    Exit;
  B1789:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) * (v2));
    v4 := D.Argument();
    v5 := LongInt(Int64(v4) + (v3));
    D.ResultWord(v5);
    PC := 1794;
    D.Enter(7,D.Frame^);
    Exit;
  B1794:
    D.ReturnFrame();
    Exit;
  B1795:
    PC := 1796;
    D.Enter(4,D.Frame^);
    Exit;
  B1796:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1798;
    D.Enter(4,D.Frame^);
    Exit;
  B1798:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 1807;
    D.Invoke(D.Target(5),1);
    Exit;
  B1807:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Check(D.Frame^+4);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v2,3)] := Byte(v3);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    PC := 1815;
    D.Enter(7,D.Frame^);
    Exit;
  B1815:
    D.ReturnFrame();
    Exit;
  B1816:
    PC := 1817;
    D.Enter(8,D.Frame^);
    Exit;
  B1817:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1819;
    D.Enter(8,D.Frame^);
    Exit;
  B1819:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1822;
    D.Enter(7,D.Frame^);
    Exit;
  B1822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1824;
    D.Enter(7,D.Frame^);
    Exit;
  B1824:
    D.ReturnFrame();
    Exit;
  B1825:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1828;
    D.Enter(4,D.Frame^);
    Exit;
  B1828:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 1833;
    D.Enter(7,D.Frame^);
    Exit;
  B1833:
    D.ReturnFrame();
    Exit;
  B1834:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1837;
    D.Enter(4,D.Frame^);
    Exit;
  B1837:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 1844;
    D.Invoke(D.Target(5),1);
    Exit;
  B1844:
    PC := 1845;
    D.Enter(7,D.Frame^);
    Exit;
  B1845:
    D.ReturnFrame();
    Exit;
  B1846:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1849;
    D.Enter(4,D.Frame^);
    Exit;
  B1849:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    D.SaveValues();
    PC := 1855;
    D.Enter(8,D.Frame^);
    Exit;
  B1855:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1859;
    D.Invoke(D.Target(5),2);
    Exit;
  B1859:
    D.ReturnFrame();
    Exit;
  B1860:
    PC := 1861;
    D.Enter(8,D.Frame^);
    Exit;
  B1861:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 1863;
    D.Enter(8,D.Frame^);
    Exit;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1867;
    D.Invoke(D.Target(5),2);
    Exit;
  B1867:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1869;
    D.Enter(7,D.Frame^);
    Exit;
  B1869:
    D.ReturnFrame();
    Exit;
  B1870:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(v1);
    PC := 1872;
    D.Enter(7,D.Frame^);
    Exit;
  B1872:
    D.ReturnFrame();
    Exit;
  B1873:
    v1 := D.Pool()+12;
    v2 := D.Reserve(0);
    D.ResultWord(v1);
    D.ResultWord(6);
    D.ResultWord(v2);
    D.SaveValues();
    PC := 1881;
    D.Enter(8,D.Frame^);
    Exit;
  B1881:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    D.Store(v2);
    D.ResultWord(0);
    PC := 1887;
    D.Invoke(D.Target(4),5);
    Exit;
  end;
  procedure Routine18_3;
  label B1887, B1890, B1894, B1895, B1896, B1899;
  var v1: LongInt;
  begin
    case PC of
      1887: goto B1887;
      1890: goto B1890;
      1894: goto B1894;
      1895: goto B1895;
      1896: goto B1896;
      1899: goto B1899;
    else D.Trap('invalid continuation') end;
  B1887:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1890:
    D.ResultWord(73);
    PC := 1894;
    D.Enter(16,D.Frame^);
    Exit;
  B1894:
    D.ReturnFrame();
    Exit;
  B1895:
    v1 := D.Argument();
    begin D.Step(1896); goto B1896 end;
  B1896:
    D.ResultWord(7);
    PC := 1899;
    D.Enter(16,D.Frame^);
    Exit;
  B1899:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1900, B1914, B1917, B1918, B1930, B1933, B1935, B1938, B1939, B1941, B1942, B1949, B1954, B1956, B1957, B1964, B1967, B1968, B1970, B1971, B1972, B1974, B1986, B1998, B2001, B2002, B2004, B2006, B2012, B2017, B2019, B2021, B2022, B2027, B2045, B2047, B2055, B2058, B2061, B2062, B2077, B2091, B2100, B2101, B2102, B2104, B2106, B2112, B2117, B2119, B2121, B2122, B2137, B2151, B2162, B2170, B2171, B2172, B2177, B2178, B2179, B2182, B2183, B2184, B2185;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1900: goto B1900;
      1914: goto B1914;
      1917: goto B1917;
      1918: goto B1918;
      1930: goto B1930;
      1933: goto B1933;
      1935: goto B1935;
      1938: goto B1938;
      1939: goto B1939;
      1941: goto B1941;
      1942: goto B1942;
      1949: goto B1949;
      1954: goto B1954;
      1956: goto B1956;
      1957: goto B1957;
      1964: goto B1964;
      1967: goto B1967;
      1968: goto B1968;
      1970: goto B1970;
      1971: goto B1971;
      1972: goto B1972;
      1974: goto B1974;
      1986: goto B1986;
      1998: goto B1998;
      2001: goto B2001;
      2002: goto B2002;
      2004: goto B2004;
      2006: goto B2006;
      2012: goto B2012;
      2017: goto B2017;
      2019: goto B2019;
      2021: goto B2021;
      2022: goto B2022;
      2027: goto B2027;
      2045: goto B2045;
      2047: goto B2047;
      2055: goto B2055;
      2058: goto B2058;
      2061: goto B2061;
      2062: goto B2062;
      2077: goto B2077;
      2091: goto B2091;
      2100: goto B2100;
      2101: goto B2101;
      2102: goto B2102;
      2104: goto B2104;
      2106: goto B2106;
      2112: goto B2112;
      2117: goto B2117;
      2119: goto B2119;
      2121: goto B2121;
      2122: goto B2122;
      2137: goto B2137;
      2151: goto B2151;
      2162: goto B2162;
      2170: goto B2170;
      2171: goto B2171;
      2172: goto B2172;
      2177: goto B2177;
      2178: goto B2178;
      2179: goto B2179;
      2182: goto B2182;
      2183: goto B2183;
      2184: goto B2184;
      2185: goto B2185;
    else D.Trap('invalid continuation') end;
  B1900:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+87;
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord((v3>=0) and (v3<=5));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2184); goto B2184 end else begin D.Step(1914); goto B1914 end;
  B1914:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1917:
    PC := 1918;
    D.Enter(8,D.Frame^);
    Exit;
  B1918:
    v1 := D.Argument();
    v2 := v1 and (4095);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 4024);
    if v3=0 then begin D.Step(1942); goto B1942 end else begin D.Step(1930); goto B1930 end;
  B1930:
    PC := 1933;
    D.Invoke(D.Target(2),5);
    Exit;
  B1933:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1935); goto B1935 end;
  B1935:
    D.ResultWord(128);
    PC := 1938;
    D.Enter(7,D.Frame^);
    Exit;
  B1938:
    D.ReturnFrame();
    Exit;
  B1939:
    D.ResultWord(0);
    PC := 1941;
    D.Enter(7,D.Frame^);
    Exit;
  B1941:
    D.ReturnFrame();
    Exit;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 4025);
    if v2=0 then begin D.Step(1957); goto B1957 end else begin D.Step(1949); goto B1949 end;
  B1949:
    v1 := D.Check(D.Frame^+9);
    D.ResultWord(v1);
    PC := 1954;
    D.Invoke(D.Target(2),1);
    Exit;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1956;
    D.Enter(7,D.Frame^);
    Exit;
  B1956:
    D.ReturnFrame();
    Exit;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 = 4026);
    if v2=0 then begin D.Step(1968); goto B1968 end else begin D.Step(1964); goto B1964 end;
  B1964:
    D.ResultWord(128);
    PC := 1967;
    D.Enter(7,D.Frame^);
    Exit;
  B1967:
    D.ReturnFrame();
    Exit;
  B1968:
    D.ResultWord(0);
    PC := 1970;
    D.Enter(7,D.Frame^);
    Exit;
  B1970:
    D.ReturnFrame();
    Exit;
  B1971:
    PC := 1972;
    D.Enter(8,D.Frame^);
    Exit;
  B1972:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 1974;
    D.Enter(8,D.Frame^);
    Exit;
  B1974:
    v1 := D.Argument();
    v2 := v1 and (4095);
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 = 4027);
    if v3=0 then begin D.Step(2185); goto B2185 end else begin D.Step(1986); goto B1986 end;
  B1986:
    v1 := D.Pool()+86;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1998;
    D.Invoke(D.Target(4),5);
    Exit;
  B1998:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B2001:
    PC := 2002;
    D.Enter(8,D.Frame^);
    Exit;
  B2002:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2004;
    D.Enter(8,D.Frame^);
    Exit;
  B2004:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2006;
    D.Enter(8,D.Frame^);
    Exit;
  B2006:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2017); goto B2017 end end else begin D.Step(2012); goto B2012 end;
  B2012:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    D.ResultWord(v2);
    begin D.Step(2017); goto B2017 end;
  B2017:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2022); goto B2022 end else begin D.Step(2019); goto B2019 end;
  B2019:
    D.ResultWord(1);
    PC := 2021;
    D.Enter(7,D.Frame^);
    Exit;
  B2021:
    D.ReturnFrame();
    Exit;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(2047); goto B2047 end else begin D.Step(2027); goto B2027 end;
  B2027:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := SarLongInt(v2,2 and 31);
    if (v3<0) or (v3>1023) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.SaveValues();
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := SarLongInt(v5,2 and 31);
    v7 := LongInt(Int64(v4) + (v6));
    D.ResultWord(v7);
    PC := 2045;
    D.Invoke(D.Target(5),1);
    Exit;
  B2045:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    begin D.Step(2047); goto B2047 end;
  B2047:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(0);
    PC := 2055;
    D.Enter(3,D.Frame^);
    Exit;
  B2055:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.ResultWord(v1);
    PC := 2058;
    D.Enter(7,D.Frame^);
    Exit;
  B2058:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if v1=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2061); goto B2061 end;
  B2061:
    D.ReturnFrame();
    Exit;
  B2062:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2185); goto B2185 end else begin D.Step(2077); goto B2077 end;
  B2077:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(22)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    if (v5<0) or (v5>1023) then D.Trap('range');
    v6 := D.Words[D.Check(Int64(v4)+(v5))];
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 2091;
    D.Invoke(D.Target(5),2);
    Exit;
  B2091:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2077); goto B2077 end else begin D.Step(2100); goto B2100 end;
  B2100:
    D.ReturnFrame();
    Exit;
  B2101:
    PC := 2102;
    D.Enter(8,D.Frame^);
    Exit;
  B2102:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    PC := 2104;
    D.Enter(8,D.Frame^);
    Exit;
  B2104:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 2106;
    D.Enter(8,D.Frame^);
    Exit;
  B2106:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 < 0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2117); goto B2117 end end else begin D.Step(2112); goto B2112 end;
  B2112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 4096);
    D.ResultWord(v2);
    begin D.Step(2117); goto B2117 end;
  B2117:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2122); goto B2122 end else begin D.Step(2119); goto B2119 end;
  B2119:
    D.ResultWord(1);
    PC := 2121;
    D.Enter(7,D.Frame^);
    Exit;
  B2121:
    D.ReturnFrame();
    Exit;
  B2122:
    D.Words[D.Check(D.Frame^+7)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v3) - (1));
    D.Words[D.Check(D.Frame^+11)] := v4;
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(2162); goto B2162 end else begin D.Step(2137); goto B2137 end;
  B2137:
    v1 := D.Words[D.Global(22)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>1023) then D.Trap('range');
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.SaveValues();
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := LongInt(Int64(v3) + (v4));
    D.ResultWord(v5);
    PC := 2151;
    D.Invoke(D.Target(5),1);
    Exit;
  B2151:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := D.Argument();
    D.Words[D.Check(Int64(v4)+(v3))] := v2;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(2137); goto B2137 end else begin D.Step(2162); goto B2162 end;
  B2162:
    v1 := D.Words[D.Global(20)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(22)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 2170;
    D.Enter(3,D.Frame^);
    Exit;
  B2170:
    PC := 2171;
    D.Enter(7,D.Frame^);
    Exit;
  B2171:
    D.ReturnFrame();
    Exit;
  B2172:
    v1 := D.Global(20);
    v2 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2177;
    D.Enter(1,D.Frame^);
    Exit;
  B2177:
    PC := 2178;
    D.Enter(7,D.Frame^);
    Exit;
  B2178:
    D.ReturnFrame();
    Exit;
  B2179:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 2182;
    D.Enter(2,D.Frame^);
    Exit;
  B2182:
    PC := 2183;
    D.Enter(7,D.Frame^);
    Exit;
  B2183:
    D.ReturnFrame();
    Exit;
  B2184:
    v1 := D.Argument();
    begin D.Step(2185); goto B2185 end;
  B2185:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2186, B2189, B2191, B2200, B2208;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2186: goto B2186;
      2189: goto B2189;
      2191: goto B2191;
      2200: goto B2200;
      2208: goto B2208;
    else D.Trap('invalid continuation') end;
  B2186:
    D.Reserve(3);
    PC := 2189;
    D.Enter(8,D.Frame^);
    Exit;
  B2189:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2191;
    D.Enter(8,D.Frame^);
    Exit;
  B2191:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 2200;
    D.Invoke(D.Target(5),1);
    Exit;
  B2200:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (3);
    v5 := D.Bytes[D.ByteIndex(v2,v4)];
    D.ResultWord(v5);
    PC := 2208;
    D.Enter(7,D.Frame^);
    Exit;
  B2208:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B2209, B2212, B2214, B2216, B2225, B2242;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2209: goto B2209;
      2212: goto B2212;
      2214: goto B2214;
      2216: goto B2216;
      2225: goto B2225;
      2242: goto B2242;
    else D.Trap('invalid continuation') end;
  B2209:
    D.Reserve(4);
    PC := 2212;
    D.Enter(8,D.Frame^);
    Exit;
  B2212:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 2214;
    D.Enter(8,D.Frame^);
    Exit;
  B2214:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2216;
    D.Enter(8,D.Frame^);
    Exit;
  B2216:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := SarLongInt(v2,2 and 31);
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 2225;
    D.Invoke(D.Target(5),1);
    Exit;
  B2225:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 and (3);
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := SarLongInt(v7,2 and 31);
    v9 := LongInt(Int64(v6) + (v8));
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 2242;
    D.Invoke(D.Target(5),2);
    Exit;
  B2242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2243, B2253, B2255, B2259, B2268, B2279, B2283, B2290, B2293, B2295, B2296, B2311, B2314, B2318, B2320, B2321, B2322, B2324, B2325, B2326, B2328, B2329, B2330, B2332, B2334, B2336, B2339, B2342, B2344, B2347, B2350, B2352, B2353, B2355, B2358, B2360, B2363, B2370, B2373, B2375, B2378, B2380, B2381, B2384, B2388, B2392, B2398, B2402, B2406, B2407, B2410, B2414, B2418, B2423, B2427, B2431, B2432, B2435, B2439, B2444, B2450, B2454, B2458, B2459, B2462, B2466, B2471, B2476, B2480, B2484, B2487, B2492, B2493, B2495, B2498, B2503, B2504, B2506, B2509, B2516, B2519, B2521, B2526, B2527, B2530, B2531, B2533, B2538, B2539, B2542, B2550, B2551, B2554, B2557, B2561, B2565;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2243: goto B2243;
      2253: goto B2253;
      2255: goto B2255;
      2259: goto B2259;
      2268: goto B2268;
      2279: goto B2279;
      2283: goto B2283;
      2290: goto B2290;
      2293: goto B2293;
      2295: goto B2295;
      2296: goto B2296;
      2311: goto B2311;
      2314: goto B2314;
      2318: goto B2318;
      2320: goto B2320;
      2321: goto B2321;
      2322: goto B2322;
      2324: goto B2324;
      2325: goto B2325;
      2326: goto B2326;
      2328: goto B2328;
      2329: goto B2329;
      2330: goto B2330;
      2332: goto B2332;
      2334: goto B2334;
      2336: goto B2336;
      2339: goto B2339;
      2342: goto B2342;
      2344: goto B2344;
      2347: goto B2347;
      2350: goto B2350;
      2352: goto B2352;
      2353: goto B2353;
      2355: goto B2355;
      2358: goto B2358;
      2360: goto B2360;
      2363: goto B2363;
      2370: goto B2370;
      2373: goto B2373;
      2375: goto B2375;
      2378: goto B2378;
      2380: goto B2380;
      2381: goto B2381;
      2384: goto B2384;
      2388: goto B2388;
      2392: goto B2392;
      2398: goto B2398;
      2402: goto B2402;
      2406: goto B2406;
      2407: goto B2407;
      2410: goto B2410;
      2414: goto B2414;
      2418: goto B2418;
      2423: goto B2423;
      2427: goto B2427;
      2431: goto B2431;
      2432: goto B2432;
      2435: goto B2435;
      2439: goto B2439;
      2444: goto B2444;
      2450: goto B2450;
      2454: goto B2454;
      2458: goto B2458;
      2459: goto B2459;
      2462: goto B2462;
      2466: goto B2466;
      2471: goto B2471;
      2476: goto B2476;
      2480: goto B2480;
      2484: goto B2484;
      2487: goto B2487;
      2492: goto B2492;
      2493: goto B2493;
      2495: goto B2495;
      2498: goto B2498;
      2503: goto B2503;
      2504: goto B2504;
      2506: goto B2506;
      2509: goto B2509;
      2516: goto B2516;
      2519: goto B2519;
      2521: goto B2521;
      2526: goto B2526;
      2527: goto B2527;
      2530: goto B2530;
      2531: goto B2531;
      2533: goto B2533;
      2538: goto B2538;
      2539: goto B2539;
      2542: goto B2542;
      2550: goto B2550;
      2551: goto B2551;
      2554: goto B2554;
      2557: goto B2557;
      2561: goto B2561;
      2565: goto B2565;
    else D.Trap('invalid continuation') end;
  B2243:
    D.Reserve(6);
    v1 := D.Pool()+98;
    D.Words[D.Check(D.Frame^+9)] := v1;
    D.ResultWord(1);
    PC := 2253;
    D.Invoke(D.Target(5),1);
    Exit;
  B2253:
    v1 := D.Argument();
    D.Words[D.Global(11)] := v1;
    PC := 2255;
    D.Enter(14,D.Frame^);
    Exit;
  B2255:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Global(13)] := 0;
    begin D.Step(2259); goto B2259 end;
  B2259:
    v1 := D.Words[D.Global(15)];
    v2 := Ord(v1 >= 10000000);
    if v2=0 then begin D.Step(2283); goto B2283 end else begin D.Step(2268); goto B2268 end;
  B2268:
    v1 := D.Pool()+93;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2279;
    D.Invoke(D.Target(4),5);
    Exit;
  B2279:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B2283:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 500);
    if v2=0 then begin D.Step(2295); goto B2295 end else begin D.Step(2290); goto B2290 end;
  B2290:
    D.ResultWord(1);
    PC := 2293;
    D.Enter(16,D.Frame^);
    Exit;
  B2293:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2295); goto B2295 end;
  B2295:
    PC := 2296;
    D.Enter(4,D.Frame^);
    Exit;
  B2296:
    v1 := D.Argument();
    D.Words[D.Global(5)] := v1;
    v2 := D.Global(15);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Global(5)];
    v5 := Ord((v4>=0) and (v4<=183));
    D.ResultWord(v4);
    if v5=0 then begin PC := 3236; Exit end else begin D.Step(2311); goto B2311 end;
  B2311:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2314:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (15);
    D.ResultWord(v2);
    PC := 2318;
    D.Enter(7,D.Frame^);
    Exit;
  B2318:
    begin D.Step(2259); goto B2259 end;
  B2320:
    PC := 2321;
    D.Enter(4,D.Frame^);
    Exit;
  B2321:
    PC := 2322;
    D.Enter(7,D.Frame^);
    Exit;
  B2322:
    begin D.Step(2259); goto B2259 end;
  B2324:
    PC := 2325;
    D.Enter(5,D.Frame^);
    Exit;
  B2325:
    PC := 2326;
    D.Enter(7,D.Frame^);
    Exit;
  B2326:
    begin D.Step(2259); goto B2259 end;
  B2328:
    PC := 2329;
    D.Enter(6,D.Frame^);
    Exit;
  B2329:
    PC := 2330;
    D.Enter(7,D.Frame^);
    Exit;
  B2330:
    begin D.Step(2259); goto B2259 end;
  B2332:
    D.ResultWord(2147483520);
    PC := 2334;
    D.Enter(7,D.Frame^);
    Exit;
  B2334:
    begin D.Step(2259); goto B2259 end;
  B2336:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2339;
    D.Enter(4,D.Frame^);
    Exit;
  B2339:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2342;
    D.Enter(7,D.Frame^);
    Exit;
  B2342:
    begin D.Step(2259); goto B2259 end;
  B2344:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2347;
    D.Enter(4,D.Frame^);
    Exit;
  B2347:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2350;
    D.Enter(7,D.Frame^);
    Exit;
  B2350:
    begin D.Step(2259); goto B2259 end;
  B2352:
    PC := 2353;
    D.Enter(8,D.Frame^);
    Exit;
  B2353:
    D.SaveValues();
    PC := 2355;
    D.Enter(4,D.Frame^);
    Exit;
  B2355:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2358;
    D.Enter(7,D.Frame^);
    Exit;
  B2358:
    begin D.Step(2259); goto B2259 end;
  B2360:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2363;
    D.Enter(4,D.Frame^);
    Exit;
  B2363:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 2370;
    D.Invoke(D.Target(5),1);
    Exit;
  B2370:
    PC := 2373;
    D.Invoke(D.Target(5),1);
    Exit;
  B2373:
    D.SaveValues();
    PC := 2375;
    D.Enter(4,D.Frame^);
    Exit;
  B2375:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2378;
    D.Enter(7,D.Frame^);
    Exit;
  B2378:
    begin D.Step(2259); goto B2259 end;
  B2380:
    PC := 2381;
    D.Enter(8,D.Frame^);
    Exit;
  B2381:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2392); goto B2392 end else begin D.Step(2384); goto B2384 end;
  B2384:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2388;
    D.Enter(5,D.Frame^);
    Exit;
  B2388:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    begin D.Step(2259); goto B2259 end;
  B2392:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2259); goto B2259 end;
  B2398:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2402;
    D.Enter(5,D.Frame^);
    Exit;
  B2402:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    begin D.Step(2259); goto B2259 end;
  B2406:
    PC := 2407;
    D.Enter(8,D.Frame^);
    Exit;
  B2407:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2418); goto B2418 end else begin D.Step(2410); goto B2410 end;
  B2410:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2414;
    D.Enter(4,D.Frame^);
    Exit;
  B2414:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    begin D.Step(2259); goto B2259 end;
  B2418:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2259); goto B2259 end;
  B2423:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2427;
    D.Enter(4,D.Frame^);
    Exit;
  B2427:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Inc(D.Words[D.Check(v3)],v2);
    begin D.Step(2259); goto B2259 end;
  B2431:
    PC := 2432;
    D.Enter(8,D.Frame^);
    Exit;
  B2432:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2444); goto B2444 end else begin D.Step(2435); goto B2435 end;
  B2435:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2439;
    D.Enter(5,D.Frame^);
    Exit;
  B2439:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := -(v2);
    v4 := D.Argument();
    Inc(D.Words[D.Check(v4)],v3);
    begin D.Step(2259); goto B2259 end;
  B2444:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],2);
    begin D.Step(2259); goto B2259 end;
  B2450:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2454;
    D.Enter(5,D.Frame^);
    Exit;
  B2454:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    begin D.Step(2259); goto B2259 end;
  B2458:
    PC := 2459;
    D.Enter(8,D.Frame^);
    Exit;
  B2459:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2471); goto B2471 end else begin D.Step(2462); goto B2462 end;
  B2462:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2466;
    D.Enter(4,D.Frame^);
    Exit;
  B2466:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := -(v2);
    v4 := D.Argument();
    Inc(D.Words[D.Check(v4)],v3);
    begin D.Step(2259); goto B2259 end;
  B2471:
    v1 := D.Global(4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2259); goto B2259 end;
  B2476:
    v1 := D.Global(4);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2480;
    D.Enter(4,D.Frame^);
    Exit;
  B2480:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    begin D.Step(2259); goto B2259 end;
  B2484:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2487;
    D.Enter(4,D.Frame^);
    Exit;
  B2487:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2492;
    D.Invoke(D.Target(5),1);
    Exit;
  B2492:
    PC := 2493;
    D.Enter(7,D.Frame^);
    Exit;
  B2493:
    begin D.Step(2259); goto B2259 end;
  B2495:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2498;
    D.Enter(4,D.Frame^);
    Exit;
  B2498:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2503;
    D.Invoke(D.Target(5),1);
    Exit;
  B2503:
    PC := 2504;
    D.Enter(7,D.Frame^);
    Exit;
  B2504:
    begin D.Step(2259); goto B2259 end;
  B2506:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2509;
    D.Enter(4,D.Frame^);
    Exit;
  B2509:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 2516;
    D.Invoke(D.Target(5),1);
    Exit;
  B2516:
    PC := 2519;
    D.Invoke(D.Target(5),1);
    Exit;
  B2519:
    D.SaveValues();
    PC := 2521;
    D.Enter(4,D.Frame^);
    Exit;
  B2521:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2526;
    D.Invoke(D.Target(5),1);
    Exit;
  B2526:
    PC := 2527;
    D.Enter(7,D.Frame^);
    Exit;
  B2527:
    begin D.Step(2259); goto B2259 end;
  B2530:
    PC := 2531;
    D.Enter(8,D.Frame^);
    Exit;
  B2531:
    D.SaveValues();
    PC := 2533;
    D.Enter(4,D.Frame^);
    Exit;
  B2533:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2538;
    D.Invoke(D.Target(5),1);
    Exit;
  B2538:
    PC := 2539;
    D.Enter(7,D.Frame^);
    Exit;
  B2539:
    begin D.Step(2259); goto B2259 end;
  B2542:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(5)];
    v3 := v2 and (15);
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 2550;
    D.Invoke(D.Target(5),1);
    Exit;
  B2550:
    PC := 2551;
    D.Enter(7,D.Frame^);
    Exit;
  B2551:
    begin D.Step(2259); goto B2259 end;
  B2554:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2557;
    D.Enter(4,D.Frame^);
    Exit;
  B2557:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2561;
    D.Enter(8,D.Frame^);
    Exit;
  B2561:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2565;
    D.Invoke(D.Target(5),2);
    Exit;
  B2565:
    begin D.Step(2259); goto B2259 end;
  end;
  procedure Routine22_1;
  label B2568, B2571, B2575, B2579, B2582, B2585, B2592, B2595, B2597, B2601, B2605, B2608, B2609, B2611, B2613, B2619, B2622, B2629, B2633, B2636, B2638, B2641, B2642, B2644, B2649, B2650, B2653, B2661, B2662, B2665, B2667, B2670, B2671, B2673, B2675, B2681, B2684, B2691, B2695, B2698, B2699, B2706, B2707, B2710, B2711, B2713, B2721, B2724, B2729, B2732, B2734, B2737, B2743, B2751, B2764, B2771, B2772, B2776, B2777, B2779, B2782, B2783, B2785, B2787, B2790, B2791, B2796, B2797, B2802, B2805, B2811, B2812, B2814, B2817, B2820, B2821, B2823, B2826, B2829, B2830, B2832, B2835, B2838, B2839, B2841, B2844, B2847, B2848, B2850, B2853, B2856, B2857, B2859, B2862, B2865, B2866;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2568: goto B2568;
      2571: goto B2571;
      2575: goto B2575;
      2579: goto B2579;
      2582: goto B2582;
      2585: goto B2585;
      2592: goto B2592;
      2595: goto B2595;
      2597: goto B2597;
      2601: goto B2601;
      2605: goto B2605;
      2608: goto B2608;
      2609: goto B2609;
      2611: goto B2611;
      2613: goto B2613;
      2619: goto B2619;
      2622: goto B2622;
      2629: goto B2629;
      2633: goto B2633;
      2636: goto B2636;
      2638: goto B2638;
      2641: goto B2641;
      2642: goto B2642;
      2644: goto B2644;
      2649: goto B2649;
      2650: goto B2650;
      2653: goto B2653;
      2661: goto B2661;
      2662: goto B2662;
      2665: goto B2665;
      2667: goto B2667;
      2670: goto B2670;
      2671: goto B2671;
      2673: goto B2673;
      2675: goto B2675;
      2681: goto B2681;
      2684: goto B2684;
      2691: goto B2691;
      2695: goto B2695;
      2698: goto B2698;
      2699: goto B2699;
      2706: goto B2706;
      2707: goto B2707;
      2710: goto B2710;
      2711: goto B2711;
      2713: goto B2713;
      2721: goto B2721;
      2724: goto B2724;
      2729: goto B2729;
      2732: goto B2732;
      2734: goto B2734;
      2737: goto B2737;
      2743: goto B2743;
      2751: goto B2751;
      2764: goto B2764;
      2771: goto B2771;
      2772: goto B2772;
      2776: goto B2776;
      2777: goto B2777;
      2779: goto B2779;
      2782: goto B2782;
      2783: goto B2783;
      2785: goto B2785;
      2787: goto B2787;
      2790: goto B2790;
      2791: goto B2791;
      2796: goto B2796;
      2797: goto B2797;
      2802: goto B2802;
      2805: goto B2805;
      2811: goto B2811;
      2812: goto B2812;
      2814: goto B2814;
      2817: goto B2817;
      2820: goto B2820;
      2821: goto B2821;
      2823: goto B2823;
      2826: goto B2826;
      2829: goto B2829;
      2830: goto B2830;
      2832: goto B2832;
      2835: goto B2835;
      2838: goto B2838;
      2839: goto B2839;
      2841: goto B2841;
      2844: goto B2844;
      2847: goto B2847;
      2848: goto B2848;
      2850: goto B2850;
      2853: goto B2853;
      2856: goto B2856;
      2857: goto B2857;
      2859: goto B2859;
      2862: goto B2862;
      2865: goto B2865;
      2866: goto B2866;
    else D.Trap('invalid continuation') end;
  B2568:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2571;
    D.Enter(4,D.Frame^);
    Exit;
  B2571:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2575;
    D.Enter(8,D.Frame^);
    Exit;
  B2575:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2579;
    D.Invoke(D.Target(5),2);
    Exit;
  B2579:
    begin PC := 2259; Exit end;
  B2582:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 2585;
    D.Enter(4,D.Frame^);
    Exit;
  B2585:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    v5 := LongInt(Int64(v4) - (1));
    D.ResultWord(v5);
    PC := 2592;
    D.Invoke(D.Target(5),1);
    Exit;
  B2592:
    PC := 2595;
    D.Invoke(D.Target(5),1);
    Exit;
  B2595:
    D.SaveValues();
    PC := 2597;
    D.Enter(4,D.Frame^);
    Exit;
  B2597:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2601;
    D.Enter(8,D.Frame^);
    Exit;
  B2601:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2605;
    D.Invoke(D.Target(5),2);
    Exit;
  B2605:
    begin PC := 2259; Exit end;
  B2608:
    PC := 2609;
    D.Enter(8,D.Frame^);
    Exit;
  B2609:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2611;
    D.Enter(8,D.Frame^);
    Exit;
  B2611:
    D.SaveValues();
    PC := 2613;
    D.Enter(4,D.Frame^);
    Exit;
  B2613:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2619;
    D.Invoke(D.Target(5),2);
    Exit;
  B2619:
    begin PC := 2259; Exit end;
  B2622:
    v1 := D.Words[D.Global(8)];
    v2 := D.Words[D.Global(5)];
    v3 := v2 and (15);
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2629;
    D.Enter(8,D.Frame^);
    Exit;
  B2629:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2633;
    D.Invoke(D.Target(5),2);
    Exit;
  B2633:
    begin PC := 2259; Exit end;
  B2636:
    PC := 2638;
    D.Enter(20,D.Frame^);
    Exit;
  B2638:
    begin PC := 2259; Exit end;
  B2641:
    PC := 2642;
    D.Enter(8,D.Frame^);
    Exit;
  B2642:
    D.SaveValues();
    PC := 2644;
    D.Enter(8,D.Frame^);
    Exit;
  B2644:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2649;
    D.Invoke(D.Target(5),1);
    Exit;
  B2649:
    PC := 2650;
    D.Enter(7,D.Frame^);
    Exit;
  B2650:
    begin PC := 2259; Exit end;
  B2653:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := v2 and (15);
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    PC := 2661;
    D.Invoke(D.Target(5),1);
    Exit;
  B2661:
    PC := 2662;
    D.Enter(7,D.Frame^);
    Exit;
  B2662:
    begin PC := 2259; Exit end;
  B2665:
    PC := 2667;
    D.Enter(21,D.Frame^);
    Exit;
  B2667:
    begin PC := 2259; Exit end;
  B2670:
    PC := 2671;
    D.Enter(8,D.Frame^);
    Exit;
  B2671:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2673;
    D.Enter(8,D.Frame^);
    Exit;
  B2673:
    D.SaveValues();
    PC := 2675;
    D.Enter(8,D.Frame^);
    Exit;
  B2675:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2681;
    D.Invoke(D.Target(5),2);
    Exit;
  B2681:
    begin PC := 2259; Exit end;
  B2684:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Global(5)];
    v3 := v2 and (15);
    v4 := LongInt(Int64(v1) + (v3));
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2691;
    D.Enter(8,D.Frame^);
    Exit;
  B2691:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2695;
    D.Invoke(D.Target(5),2);
    Exit;
  B2695:
    begin PC := 2259; Exit end;
  B2698:
    PC := 2699;
    D.Enter(8,D.Frame^);
    Exit;
  B2699:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (15);
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2706;
    D.Invoke(D.Target(5),1);
    Exit;
  B2706:
    PC := 2707;
    D.Enter(7,D.Frame^);
    Exit;
  B2707:
    begin PC := 2259; Exit end;
  B2710:
    PC := 2711;
    D.Enter(8,D.Frame^);
    Exit;
  B2711:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2713;
    D.Enter(8,D.Frame^);
    Exit;
  B2713:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (15);
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2721;
    D.Invoke(D.Target(5),2);
    Exit;
  B2721:
    begin PC := 2259; Exit end;
  B2724:
    v1 := D.Words[D.Global(11)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2729;
    D.Invoke(D.Target(5),2);
    Exit;
  B2729:
    begin PC := 3242; Exit end;
  B2732:
    v1 := D.Words[D.Global(12)];
    D.ResultWord(v1);
    PC := 2734;
    D.Enter(7,D.Frame^);
    Exit;
  B2734:
    begin PC := 2259; Exit end;
  B2737:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (2));
    D.ResultWord(v2);
    PC := 2743;
    D.Invoke(D.Target(5),1);
    Exit;
  B2743:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord((Cardinal(30)<32) and Odd(Cardinal(v2) shr (30 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(2771); goto B2771 end else begin D.Step(2751); goto B2751 end;
  B2751:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := v3 or (1073741824);
    D.ResultWord(v2);
    D.ResultWord(v4);
    PC := 2764;
    D.Invoke(D.Target(5),2);
    Exit;
  B2764:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Global(12)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2771;
    D.Invoke(D.Target(5),2);
    Exit;
  B2771:
    PC := 2772;
    D.Enter(8,D.Frame^);
    Exit;
  B2772:
    v1 := D.Argument();
    D.Words[D.Global(12)] := v1;
    begin PC := 2259; Exit end;
  B2776:
    PC := 2777;
    D.Enter(8,D.Frame^);
    Exit;
  B2777:
    PC := 2779;
    D.Enter(16,D.Frame^);
    Exit;
  B2779:
    begin PC := 2259; Exit end;
  B2782:
    PC := 2783;
    D.Enter(8,D.Frame^);
    Exit;
  B2783:
    D.SaveValues();
    PC := 2785;
    D.Enter(8,D.Frame^);
    Exit;
  B2785:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 2787;
    D.Enter(15,D.Frame^);
    Exit;
  B2787:
    begin PC := 2259; Exit end;
  B2790:
    PC := 2791;
    D.Enter(8,D.Frame^);
    Exit;
  B2791:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 2796;
    D.Invoke(D.Target(5),1);
    Exit;
  B2796:
    PC := 2797;
    D.Enter(7,D.Frame^);
    Exit;
  B2797:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    PC := 2802;
    D.Invoke(D.Target(5),2);
    Exit;
  B2802:
    begin PC := 2259; Exit end;
  B2805:
    v1 := D.Global(4);
    Dec(D.Words[D.Check(v1)],1);
    begin PC := 2259; Exit end;
  B2811:
    PC := 2812;
    D.Enter(8,D.Frame^);
    Exit;
  B2812:
    D.SaveValues();
    PC := 2814;
    D.Enter(8,D.Frame^);
    Exit;
  B2814:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    D.ResultWord(v4);
    PC := 2817;
    D.Enter(7,D.Frame^);
    Exit;
  B2817:
    begin PC := 2259; Exit end;
  B2820:
    PC := 2821;
    D.Enter(8,D.Frame^);
    Exit;
  B2821:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2823;
    D.Enter(8,D.Frame^);
    Exit;
  B2823:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Int64(v2) - (v1));
    D.ResultWord(v3);
    PC := 2826;
    D.Enter(7,D.Frame^);
    Exit;
  B2826:
    begin PC := 2259; Exit end;
  B2829:
    PC := 2830;
    D.Enter(8,D.Frame^);
    Exit;
  B2830:
    D.SaveValues();
    PC := 2832;
    D.Enter(8,D.Frame^);
    Exit;
  B2832:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) * (v2));
    D.ResultWord(v4);
    PC := 2835;
    D.Enter(7,D.Frame^);
    Exit;
  B2835:
    begin PC := 2259; Exit end;
  B2838:
    PC := 2839;
    D.Enter(8,D.Frame^);
    Exit;
  B2839:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2841;
    D.Enter(8,D.Frame^);
    Exit;
  B2841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    if v1=0 then D.Trap('division by zero');
    v3 := KronosDivide(v2,v1,kdDiv);
    D.ResultWord(v3);
    PC := 2844;
    D.Enter(7,D.Frame^);
    Exit;
  B2844:
    begin PC := 2259; Exit end;
  B2847:
    PC := 2848;
    D.Enter(8,D.Frame^);
    Exit;
  B2848:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2850;
    D.Enter(8,D.Frame^);
    Exit;
  B2850:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(Cardinal(v2) shl (v1 and 31));
    D.ResultWord(v3);
    PC := 2853;
    D.Enter(7,D.Frame^);
    Exit;
  B2853:
    begin PC := 2259; Exit end;
  B2856:
    PC := 2857;
    D.Enter(8,D.Frame^);
    Exit;
  B2857:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2859;
    D.Enter(8,D.Frame^);
    Exit;
  B2859:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := SarLongInt(v2,v1 and 31);
    D.ResultWord(v3);
    PC := 2862;
    D.Enter(7,D.Frame^);
    Exit;
  B2862:
    begin PC := 2259; Exit end;
  B2865:
    PC := 2866;
    D.Enter(8,D.Frame^);
    Exit;
  B2866:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2868;
    D.Enter(8,D.Frame^);
    Exit;
  end;
  procedure Routine22_2;
  label B2868, B2871, B2874, B2875, B2877, B2880, B2883, B2888, B2891, B2892, B2894, B2899, B2902, B2903, B2905, B2910, B2913, B2914, B2916, B2921, B2924, B2925, B2927, B2932, B2935, B2936, B2938, B2943, B2946, B2947, B2949, B2954, B2957, B2958, B2960, B2963, B2964, B2966, B2969, B2970, B2972, B2975, B2978, B2979, B2981, B2984, B2987, B2988, B2990, B2993, B2996, B2997, B2999, B3002, B3005, B3006, B3008, B3011, B3014, B3015, B3023, B3026, B3027, B3029, B3032, B3033, B3035, B3038, B3041, B3045, B3050, B3051, B3055, B3056, B3058, B3060, B3063, B3070, B3074, B3077, B3078, B3081, B3088, B3092, B3095, B3096, B3098, B3103, B3109, B3110, B3113, B3115, B3118, B3119, B3133, B3135;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2868: goto B2868;
      2871: goto B2871;
      2874: goto B2874;
      2875: goto B2875;
      2877: goto B2877;
      2880: goto B2880;
      2883: goto B2883;
      2888: goto B2888;
      2891: goto B2891;
      2892: goto B2892;
      2894: goto B2894;
      2899: goto B2899;
      2902: goto B2902;
      2903: goto B2903;
      2905: goto B2905;
      2910: goto B2910;
      2913: goto B2913;
      2914: goto B2914;
      2916: goto B2916;
      2921: goto B2921;
      2924: goto B2924;
      2925: goto B2925;
      2927: goto B2927;
      2932: goto B2932;
      2935: goto B2935;
      2936: goto B2936;
      2938: goto B2938;
      2943: goto B2943;
      2946: goto B2946;
      2947: goto B2947;
      2949: goto B2949;
      2954: goto B2954;
      2957: goto B2957;
      2958: goto B2958;
      2960: goto B2960;
      2963: goto B2963;
      2964: goto B2964;
      2966: goto B2966;
      2969: goto B2969;
      2970: goto B2970;
      2972: goto B2972;
      2975: goto B2975;
      2978: goto B2978;
      2979: goto B2979;
      2981: goto B2981;
      2984: goto B2984;
      2987: goto B2987;
      2988: goto B2988;
      2990: goto B2990;
      2993: goto B2993;
      2996: goto B2996;
      2997: goto B2997;
      2999: goto B2999;
      3002: goto B3002;
      3005: goto B3005;
      3006: goto B3006;
      3008: goto B3008;
      3011: goto B3011;
      3014: goto B3014;
      3015: goto B3015;
      3023: goto B3023;
      3026: goto B3026;
      3027: goto B3027;
      3029: goto B3029;
      3032: goto B3032;
      3033: goto B3033;
      3035: goto B3035;
      3038: goto B3038;
      3041: goto B3041;
      3045: goto B3045;
      3050: goto B3050;
      3051: goto B3051;
      3055: goto B3055;
      3056: goto B3056;
      3058: goto B3058;
      3060: goto B3060;
      3063: goto B3063;
      3070: goto B3070;
      3074: goto B3074;
      3077: goto B3077;
      3078: goto B3078;
      3081: goto B3081;
      3088: goto B3088;
      3092: goto B3092;
      3095: goto B3095;
      3096: goto B3096;
      3098: goto B3098;
      3103: goto B3103;
      3109: goto B3109;
      3110: goto B3110;
      3113: goto B3113;
      3115: goto B3115;
      3118: goto B3118;
      3119: goto B3119;
      3133: goto B3133;
      3135: goto B3135;
    else D.Trap('invalid continuation') end;
  B2868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(RolDWord(Cardinal(v2),v1 and 31));
    D.ResultWord(v3);
    PC := 2871;
    D.Enter(7,D.Frame^);
    Exit;
  B2871:
    begin PC := 2259; Exit end;
  B2874:
    PC := 2875;
    D.Enter(8,D.Frame^);
    Exit;
  B2875:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2877;
    D.Enter(8,D.Frame^);
    Exit;
  B2877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := LongInt(RorDWord(Cardinal(v2),v1 and 31));
    D.ResultWord(v3);
    PC := 2880;
    D.Enter(7,D.Frame^);
    Exit;
  B2880:
    begin PC := 2259; Exit end;
  B2883:
    v1 := D.Words[D.Global(5)];
    v2 := v1 and (15);
    D.ResultWord(v2);
    PC := 2888;
    D.Enter(19,D.Frame^);
    Exit;
  B2888:
    begin PC := 2259; Exit end;
  B2891:
    PC := 2892;
    D.Enter(8,D.Frame^);
    Exit;
  B2892:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2894;
    D.Enter(8,D.Frame^);
    Exit;
  B2894:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    D.ResultWord(v3);
    PC := 2899;
    D.Enter(7,D.Frame^);
    Exit;
  B2899:
    begin PC := 2259; Exit end;
  B2902:
    PC := 2903;
    D.Enter(8,D.Frame^);
    Exit;
  B2903:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2905;
    D.Enter(8,D.Frame^);
    Exit;
  B2905:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    D.ResultWord(v3);
    PC := 2910;
    D.Enter(7,D.Frame^);
    Exit;
  B2910:
    begin PC := 2259; Exit end;
  B2913:
    PC := 2914;
    D.Enter(8,D.Frame^);
    Exit;
  B2914:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2916;
    D.Enter(8,D.Frame^);
    Exit;
  B2916:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 > v2);
    D.ResultWord(v3);
    PC := 2921;
    D.Enter(7,D.Frame^);
    Exit;
  B2921:
    begin PC := 2259; Exit end;
  B2924:
    PC := 2925;
    D.Enter(8,D.Frame^);
    Exit;
  B2925:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2927;
    D.Enter(8,D.Frame^);
    Exit;
  B2927:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 >= v2);
    D.ResultWord(v3);
    PC := 2932;
    D.Enter(7,D.Frame^);
    Exit;
  B2932:
    begin PC := 2259; Exit end;
  B2935:
    PC := 2936;
    D.Enter(8,D.Frame^);
    Exit;
  B2936:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2938;
    D.Enter(8,D.Frame^);
    Exit;
  B2938:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 = v2);
    D.ResultWord(v3);
    PC := 2943;
    D.Enter(7,D.Frame^);
    Exit;
  B2943:
    begin PC := 2259; Exit end;
  B2946:
    PC := 2947;
    D.Enter(8,D.Frame^);
    Exit;
  B2947:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2949;
    D.Enter(8,D.Frame^);
    Exit;
  B2949:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    D.ResultWord(v3);
    PC := 2954;
    D.Enter(7,D.Frame^);
    Exit;
  B2954:
    begin PC := 2259; Exit end;
  B2957:
    PC := 2958;
    D.Enter(8,D.Frame^);
    Exit;
  B2958:
    v1 := D.Argument();
    v2 := Abs(v1);
    D.ResultWord(v2);
    PC := 2960;
    D.Enter(7,D.Frame^);
    Exit;
  B2960:
    begin PC := 2259; Exit end;
  B2963:
    PC := 2964;
    D.Enter(8,D.Frame^);
    Exit;
  B2964:
    v1 := D.Argument();
    v2 := -(v1);
    D.ResultWord(v2);
    PC := 2966;
    D.Enter(7,D.Frame^);
    Exit;
  B2966:
    begin PC := 2259; Exit end;
  B2969:
    PC := 2970;
    D.Enter(8,D.Frame^);
    Exit;
  B2970:
    D.SaveValues();
    PC := 2972;
    D.Enter(8,D.Frame^);
    Exit;
  B2972:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 or (v2);
    D.ResultWord(v4);
    PC := 2975;
    D.Enter(7,D.Frame^);
    Exit;
  B2975:
    begin PC := 2259; Exit end;
  B2978:
    PC := 2979;
    D.Enter(8,D.Frame^);
    Exit;
  B2979:
    D.SaveValues();
    PC := 2981;
    D.Enter(8,D.Frame^);
    Exit;
  B2981:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := v3 and (v2);
    D.ResultWord(v4);
    PC := 2984;
    D.Enter(7,D.Frame^);
    Exit;
  B2984:
    begin PC := 2259; Exit end;
  B2987:
    PC := 2988;
    D.Enter(8,D.Frame^);
    Exit;
  B2988:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2990;
    D.Enter(8,D.Frame^);
    Exit;
  B2990:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := v2 xor (v1);
    D.ResultWord(v3);
    PC := 2993;
    D.Enter(7,D.Frame^);
    Exit;
  B2993:
    begin PC := 2259; Exit end;
  B2996:
    PC := 2997;
    D.Enter(8,D.Frame^);
    Exit;
  B2997:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 2999;
    D.Enter(8,D.Frame^);
    Exit;
  B2999:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := v2 and not (v1);
    D.ResultWord(v3);
    PC := 3002;
    D.Enter(7,D.Frame^);
    Exit;
  B3002:
    begin PC := 2259; Exit end;
  B3005:
    PC := 3006;
    D.Enter(8,D.Frame^);
    Exit;
  B3006:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3008;
    D.Enter(8,D.Frame^);
    Exit;
  B3008:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v1) shr (v2 and 31)));
    D.ResultWord(v3);
    PC := 3011;
    D.Enter(7,D.Frame^);
    Exit;
  B3011:
    begin PC := 2259; Exit end;
  B3014:
    PC := 3015;
    D.Enter(8,D.Frame^);
    Exit;
  B3015:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    v2 := D.Words[D.Check(D.Frame^+4)];
    if Cardinal(v2)>31 then D.Trap('set element');
    v3 := LongInt(Cardinal(1) shl v2);
    D.Words[D.Check(D.Frame^+5)] := v3;
    D.ResultWord(v3);
    PC := 3023;
    D.Enter(7,D.Frame^);
    Exit;
  B3023:
    begin PC := 2259; Exit end;
  B3026:
    PC := 3027;
    D.Enter(8,D.Frame^);
    Exit;
  B3027:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    PC := 3029;
    D.Enter(7,D.Frame^);
    Exit;
  B3029:
    begin PC := 2259; Exit end;
  B3032:
    PC := 3033;
    D.Enter(8,D.Frame^);
    Exit;
  B3033:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3035;
    D.Enter(8,D.Frame^);
    Exit;
  B3035:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    if v1=0 then D.Trap('division by zero');
    v3 := KronosDivide(v2,v1,kdMod);
    D.ResultWord(v3);
    PC := 3038;
    D.Enter(7,D.Frame^);
    Exit;
  B3038:
    begin PC := 2259; Exit end;
  B3041:
    v1 := D.Global(9);
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3045;
    D.Enter(8,D.Frame^);
    Exit;
  B3045:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    Dec(D.Words[D.Check(v3)],v2);
    begin PC := 2259; Exit end;
  B3050:
    PC := 3051;
    D.Enter(8,D.Frame^);
    Exit;
  B3051:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin PC := 2259; Exit end;
  B3055:
    PC := 3056;
    D.Enter(8,D.Frame^);
    Exit;
  B3056:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3058;
    D.Enter(12,D.Frame^);
    Exit;
  B3058:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3060;
    D.Enter(7,D.Frame^);
    Exit;
  B3060:
    begin PC := 2259; Exit end;
  B3063:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3077); goto B3077 end else begin D.Step(3070); goto B3070 end;
  B3070:
    D.ResultWord(64);
    PC := 3074;
    D.Enter(17,D.Frame^);
    Exit;
  B3074:
    begin PC := 2259; Exit end;
  B3077:
    PC := 3078;
    D.Enter(11,D.Frame^);
    Exit;
  B3078:
    begin PC := 2259; Exit end;
  B3081:
    v1 := D.Words[D.Global(9)];
    v2 := LongInt(Int64(v1) + (8));
    v3 := D.Words[D.Global(10)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3095); goto B3095 end else begin D.Step(3088); goto B3088 end;
  B3088:
    D.ResultWord(64);
    PC := 3092;
    D.Enter(17,D.Frame^);
    Exit;
  B3092:
    begin PC := 2259; Exit end;
  B3095:
    PC := 3096;
    D.Enter(8,D.Frame^);
    Exit;
  B3096:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    PC := 3098;
    D.Enter(11,D.Frame^);
    Exit;
  B3098:
    v1 := D.Words[D.Global(9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3103;
    D.Invoke(D.Target(5),2);
    Exit;
  B3103:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    begin PC := 2259; Exit end;
  B3109:
    PC := 3110;
    D.Enter(8,D.Frame^);
    Exit;
  B3110:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.ResultWord(v1);
    PC := 3113;
    D.Enter(7,D.Frame^);
    Exit;
  B3113:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3115;
    D.Enter(7,D.Frame^);
    Exit;
  B3115:
    begin PC := 2259; Exit end;
  B3118:
    PC := 3119;
    D.Enter(8,D.Frame^);
    Exit;
  B3119:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := LongInt(Int64(v1) + (5));
    v3 := SarLongInt(v2,2 and 31);
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Global(9)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Global(10)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin PC := 3142; Exit end else begin D.Step(3133); goto B3133 end;
  B3133:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3135;
    D.Enter(7,D.Frame^);
    Exit;
  B3135:
    D.ResultWord(64);
    PC := 3139;
    D.Enter(17,D.Frame^);
    Exit;
  end;
  procedure Routine22_3;
  label B3139, B3142, B3145, B3151, B3152, B3153, B3159, B3165, B3169, B3180, B3181, B3189, B3191, B3195, B3198, B3201, B3207, B3208, B3209, B3215, B3221, B3225, B3236, B3237, B3239, B3242, B3243;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3139: goto B3139;
      3142: goto B3142;
      3145: goto B3145;
      3151: goto B3151;
      3152: goto B3152;
      3153: goto B3153;
      3159: goto B3159;
      3165: goto B3165;
      3169: goto B3169;
      3180: goto B3180;
      3181: goto B3181;
      3189: goto B3189;
      3191: goto B3191;
      3195: goto B3195;
      3198: goto B3198;
      3201: goto B3201;
      3207: goto B3207;
      3208: goto B3208;
      3209: goto B3209;
      3215: goto B3215;
      3221: goto B3221;
      3225: goto B3225;
      3236: goto B3236;
      3237: goto B3237;
      3239: goto B3239;
      3242: goto B3242;
      3243: goto B3243;
    else D.Trap('invalid continuation') end;
  B3139:
    begin PC := 2259; Exit end;
  B3142:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3145;
    D.Enter(4,D.Frame^);
    Exit;
  B3145:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Global(9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3151;
    D.Invoke(D.Target(5),2);
    Exit;
  B3151:
    PC := 3152;
    D.Enter(8,D.Frame^);
    Exit;
  B3152:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3153); goto B3153 end;
  B3153:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin PC := 2259; Exit end else begin D.Step(3159); goto B3159 end;
  B3159:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 3165;
    D.Invoke(D.Target(5),1);
    Exit;
  B3165:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3169;
    D.Invoke(D.Target(5),2);
    Exit;
  B3169:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(3153); goto B3153 end;
  B3180:
    PC := 3181;
    D.Enter(8,D.Frame^);
    Exit;
  B3181:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Global(9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := D.Words[D.Global(10)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(3198); goto B3198 end else begin D.Step(3189); goto B3189 end;
  B3189:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3191;
    D.Enter(7,D.Frame^);
    Exit;
  B3191:
    D.ResultWord(64);
    PC := 3195;
    D.Enter(17,D.Frame^);
    Exit;
  B3195:
    begin PC := 2259; Exit end;
  B3198:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 3201;
    D.Enter(4,D.Frame^);
    Exit;
  B3201:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) + (v2));
    v5 := D.Words[D.Global(9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3207;
    D.Invoke(D.Target(5),2);
    Exit;
  B3207:
    PC := 3208;
    D.Enter(8,D.Frame^);
    Exit;
  B3208:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    begin D.Step(3209); goto B3209 end;
  B3209:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin PC := 2259; Exit end else begin D.Step(3215); goto B3215 end;
  B3215:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 3221;
    D.Invoke(D.Target(5),1);
    Exit;
  B3221:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 3225;
    D.Invoke(D.Target(5),2);
    Exit;
  B3225:
    v1 := D.Global(9);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v2)],1);
    v3 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v3)],1);
    begin D.Step(3209); goto B3209 end;
  B3236:
    v1 := D.Argument();
    begin D.Step(3237); goto B3237 end;
  B3237:
    PC := 3239;
    D.Enter(18,D.Frame^);
    Exit;
  B3239:
    begin PC := 2259; Exit end;
  B3242:
    PC := 3243;
    D.Enter(13,D.Frame^);
    Exit;
  B3243:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B3244, B3262, B3277, B3302, B3307, B3309, B3322, B3328, B3336, B3342, B3344, B3354, B3358, B3361, B3363, B3367, B3376, B3379, B3382, B3384, B3388, B3401;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      3244: goto B3244;
      3262: goto B3262;
      3277: goto B3277;
      3302: goto B3302;
      3307: goto B3307;
      3309: goto B3309;
      3322: goto B3322;
      3328: goto B3328;
      3336: goto B3336;
      3342: goto B3342;
      3344: goto B3344;
      3354: goto B3354;
      3358: goto B3358;
      3361: goto B3361;
      3363: goto B3363;
      3367: goto B3367;
      3376: goto B3376;
      3379: goto B3379;
      3382: goto B3382;
      3384: goto B3384;
      3388: goto B3388;
      3401: goto B3401;
    else D.Trap('invalid continuation') end;
  B3244:
    D.Words[D.Global(18)] := 2147483520;
    D.Words[D.Global(19)] := 2147483520;
    D.Words[D.Global(20)] := 2147483520;
    D.Words[D.Global(3)] := 0;
    D.ResultWord(45);
    D.ResultWord(119);
    PC := 3262;
    D.Invoke(D.Target(3),3);
    Exit;
  B3262:
    v1 := D.Argument();
    D.Words[D.Global(2)] := v1;
    v2 := D.Words[D.Global(21)];
    v3 := D.Pool()+282;
    D.ForwardWords(v2,v3,3);
    v4 := D.ExternalWord(D.Target(3),3);
    v5 := Ord(v4 >= 0);
    if v5=0 then begin D.Step(3302); goto B3302 end else begin D.Step(3277); goto B3277 end;
  B3277:
    v1 := D.Words[D.Global(21)];
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.ExternalWord(D.Target(3),3);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := LongInt(Int64(0) + (0));
    v5 := LongInt(Int64(v2) + (v4));
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v5)+1)];
    if (v7<0) or (v7>255) then D.Trap('range');
    v8 := LongInt(Int64(v7) + (4));
    v9 := SarLongInt(v8,2 and 31);
    D.ForwardWords(v1,v6,v9);
    begin D.Step(3302); goto B3302 end;
  B3302:
    v1 := D.Global(20);
    v2 := D.Words[D.Global(21)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3307;
    D.Enter(1,D.Frame^);
    Exit;
  B3307:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3328); goto B3328 end else begin D.Step(3309); goto B3309 end;
  B3309:
    v1 := D.Pool()+285;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(21)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3322;
    D.Invoke(D.Target(4),5);
    Exit;
  B3322:
    D.Release(1);
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3328:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.SaveValues();
    D.ResultWord(0);
    PC := 3336;
    D.Invoke(D.Target(5),4);
    Exit;
  B3336:
    v1 := D.Argument();
    D.RestoreValues(v1);
    D.ResultWord(4096);
    D.ResultWord(0);
    PC := 3342;
    D.Enter(3,D.Frame^);
    Exit;
  B3342:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3358); goto B3358 end else begin D.Step(3344); goto B3344 end;
  B3344:
    v1 := D.Pool()+289;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 3354;
    D.Invoke(D.Target(4),5);
    Exit;
  B3354:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3358:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 3361;
    D.Enter(2,D.Frame^);
    Exit;
  B3361:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3367); goto B3367 end else begin D.Step(3363); goto B3363 end;
  B3363:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3367:
    D.Words[D.Global(15)] := 0;
    D.Words[D.Global(17)] := 0;
    D.Words[D.Global(13)] := 0;
    PC := 3376;
    D.Enter(22,D.Frame^);
    Exit;
  B3376:
    v1 := D.Words[D.Global(3)];
    if v1=0 then begin D.Step(3388); goto B3388 end else begin D.Step(3379); goto B3379 end;
  B3379:
    v1 := D.Words[D.Global(20)];
    D.ResultWord(v1);
    PC := 3382;
    D.Enter(2,D.Frame^);
    Exit;
  B3382:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3388); goto B3388 end else begin D.Step(3384); goto B3384 end;
  B3384:
    D.ResultWord(1);
    D.Trap('HALT '+IntToStr(D.Argument()));
    Exit;
  B3388:
    v1 := D.Pool()+293;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Global(15)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(45);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 3401;
    D.Invoke(D.Target(4),5);
    Exit;
  B3401:
    D.Release(1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    92..138: Routine1;
    142..166: Routine2;
    168..277: Routine3;
    279..329: Routine4;
    343..346: Routine5;
    351..354: Routine6;
    360..379: Routine7;
    385..402: Routine8;
    409..409: Routine9;
    413..454: Routine10;
    461..488: Routine11;
    492..527: Routine12;
    528..567: Routine13;
    568..630: Routine14;
    631..649: Routine15;
    650..790: Routine16;
    791..798: Routine17;
    799..1207: Routine18;
    1211..1578: Routine18_1;
    1582..1881: Routine18_2;
    1887..1899: Routine18_3;
    1900..2185: Routine19;
    2186..2208: Routine20;
    2209..2242: Routine21;
    2243..2565: Routine22;
    2568..2866: Routine22_1;
    2868..3135: Routine22_2;
    3139..3243: Routine22_3;
    3244..3401: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
