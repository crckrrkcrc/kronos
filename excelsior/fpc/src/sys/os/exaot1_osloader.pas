unit ExAot1_osLoader;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from os/osLoader.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init1(var Image: TCodeModule);
procedure Run1(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init1(var Image: TCodeModule);
  const DataBytes: array[0..215] of Byte = (
    111,115,76,111,97,100,101,114,0,0,0,0,114,101,99,111,109,112,105,108,101,32,34,37,115,34,58,32,116,105,109,101,
    32,99,111,110,102,108,105,99,116,32,119,105,116,104,32,34,37,115,34,0,105,108,108,101,103,97,108,32,118,101,114,115,
    105,111,110,32,34,37,115,34,0,0,0,0,105,108,108,101,103,97,108,32,99,112,117,32,118,101,114,115,105,111,110,32,
    34,37,115,34,0,0,0,0,34,37,115,34,35,34,37,115,34,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,
    0,0,0,0,198,7,0,0,25,1,0,0,51,5,0,0,61,7,0,0,138,6,0,0,124,7,0,0,84,0,0,0,
    170,0,0,0,76,1,0,0,106,1,0,0,152,1,0,0,17,3,0,0,128,2,0,0,206,2,0,0,122,4,0,0,
    43,4,0,0,224,4,0,0,243,5,0,0,186,5,0,0,80,6,0,0,247,6,0,0);

  begin with Image do begin
    Name := 'osLoader'; Path := Name+'.pas';
    Pool := 33; Procs := 21; Code := Procs;
    Multi := 0; Extra := 0;
    Globals := 12; SetLength(Imports,7);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 35;
    Imports[1].Target := 34;
    Imports[2].Target := 56;
    Imports[3].Target := 55;
    Imports[4].Target := 59;
    Imports[5].Target := 0;
    Imports[6].Target := 54;
  end end;

procedure Run1(var PC: Integer; const D: TDirectContext);
  procedure Routine6;
  label B84, B97, B100, B110, B123, B128, B134, B137, B149, B158, B163;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      84: goto B84;
      97: goto B97;
      100: goto B100;
      110: goto B110;
      123: goto B123;
      128: goto B128;
      134: goto B134;
      137: goto B137;
      149: goto B149;
      158: goto B158;
      163: goto B163;
    else D.Trap('invalid continuation') end;
  B84:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 132;
    v1 := D.Words[D.Check(Int64(132)+0)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    begin D.Step(97); goto B97 end;
  B97:
    v1 := D.Words[D.Check(D.Frame^+8)];
    if v1=0 then begin D.Step(128); goto B128 end else begin D.Step(100); goto B100 end;
  B100:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(123); goto B123 end else begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (16));
    D.Words[D.Check(Int64(v4)+0)] := v8;
    D.ReturnFrame();
    Exit;
  B123:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(97); goto B97 end;
  B128:
    D.Words[D.Check(D.Frame^+9)] := 135;
    v1 := D.Words[D.Check(Int64(135)+0)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    begin D.Step(134); goto B134 end;
  B134:
    v1 := D.Words[D.Check(D.Frame^+9)];
    if v1=0 then begin D.Step(163); goto B163 end else begin D.Step(137); goto B137 end;
  B137:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := D.Check(Int64(v2)+16);
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(158); goto B158 end else begin D.Step(149); goto B149 end;
  B149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v2)+0)] := v4;
    D.ReturnFrame();
    Exit;
  B158:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(134); goto B134 end;
  B163:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B170, B190, B192, B200, B203, B206, B211, B222, B231, B236, B239, B244, B254, B268, B273;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      170: goto B170;
      190: goto B190;
      192: goto B192;
      200: goto B200;
      203: goto B203;
      206: goto B206;
      211: goto B211;
      222: goto B222;
      231: goto B231;
      236: goto B236;
      239: goto B239;
      244: goto B244;
      254: goto B254;
      268: goto B268;
      273: goto B273;
    else D.Trap('invalid continuation') end;
  B170:
    D.SaveValues();
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(192); goto B192 end else begin D.Step(190); goto B190 end;
  B190:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B192:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 20300);
    if v3=0 then begin D.Step(203); goto B203 end else begin D.Step(200); goto B200 end;
  B200:
    D.Trap('TRAP 72');
    Exit;
  B203:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(236); goto B236 end else begin D.Step(211); goto B211 end;
  B211:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Check(Int64(v2)+16);
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(231); goto B231 end else begin D.Step(222); goto B222 end;
  B222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 2147483520;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B231:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(206); goto B206 end;
  B236:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(239); goto B239 end;
  B239:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(273); goto B273 end else begin D.Step(244); goto B244 end;
  B244:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.CompareText(v3,v4,v5,v6);
    v7 := Ord(v5 = v6);
    if v7=0 then begin D.Step(268); goto B268 end else begin D.Step(254); goto B254 end;
  B254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := LongInt(Int64(v7) - (16));
    D.Words[D.Check(Int64(v4)+0)] := v8;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B268:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    begin D.Step(239); goto B239 end;
  B273:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B281, B293, B299, B301, B302, B308, B310, B311, B319, B326, B331;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      281: goto B281;
      293: goto B293;
      299: goto B299;
      301: goto B301;
      302: goto B302;
      308: goto B308;
      310: goto B310;
      311: goto B311;
      319: goto B319;
      326: goto B326;
      331: goto B331;
    else D.Trap('invalid continuation') end;
  B281:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(299); goto B299 end end else begin D.Step(293); goto B293 end;
  B293:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(299); goto B299 end;
  B299:
    v1 := D.Argument();
    if v1=0 then begin D.Step(302); goto B302 end else begin D.Step(301); goto B301 end;
  B301:
    D.ReturnFrame();
    Exit;
  B302:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 308;
    D.Enter(7,D.Frame^);
    Exit;
  B308:
    v1 := D.Argument();
    if v1=0 then begin D.Step(311); goto B311 end else begin D.Step(310); goto B310 end;
  B310:
    D.ReturnFrame();
    Exit;
  B311:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 = 2147483520);
    v5 := Ord(v4=0);
    if v5=0 then begin D.Step(326); goto B326 end else begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+8)] := v4;
    begin D.Step(302); goto B302 end;
  B326:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 331;
    D.Enter(6,D.Frame^);
    Exit;
  B331:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B332;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21: LongInt;
  begin
    case PC of
      332: goto B332;
    else D.Trap('invalid continuation') end;
  B332:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(Int64(v4)+16);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+3)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := D.Words[D.Check(D.Frame^+6)];
    v13 := D.Words[D.Check(Int64(v12)+10)];
    v14 := LongInt(Int64(v13) + (v13));
    v15 := LongInt(Int64(v11) + (v14));
    D.Words[D.Check(D.Frame^+7)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+7)];
    v18 := D.Words[D.Check(Int64(v17)+0)];
    D.Words[D.Check(Int64(v16)+0)] := v18;
    v19 := D.Words[D.Check(D.Frame^+5)];
    v20 := D.Words[D.Check(D.Frame^+7)];
    v21 := LongInt(Int64(v20) + (1));
    D.Words[D.Check(Int64(v19)+0)] := v21;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B362, B369, B378, B383;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16: LongInt;
  begin
    case PC of
      362: goto B362;
      369: goto B369;
      378: goto B378;
      383: goto B383;
    else D.Trap('invalid continuation') end;
  B362:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(369); goto B369 end;
  B369:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v3<0) or (v3>31) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v2,v3)];
    if v4=0 then begin D.Step(383); goto B383 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(369); goto B369 end;
  B383:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 and (3);
    v4 := LongInt(Int64(4) - (v3));
    v5 := LongInt(Int64(v1) + (v4));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := SarLongInt(v8,2 and 31);
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := D.Words[D.Check(D.Frame^+8)];
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(Int64(v11)+0)] := v13;
    v14 := D.Words[D.Check(D.Frame^+5)];
    v15 := D.Words[D.Check(D.Frame^+8)];
    v16 := LongInt(Int64(v15) + (1));
    D.Words[D.Check(Int64(v14)+0)] := v16;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B408, B423, B448, B453, B470, B495, B500, B511, B538, B543, B552, B557, B564, B571, B600, B604, B633, B635, B638;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      408: goto B408;
      423: goto B423;
      448: goto B448;
      453: goto B453;
      470: goto B470;
      495: goto B495;
      500: goto B500;
      511: goto B511;
      538: goto B538;
      543: goto B543;
      552: goto B552;
      557: goto B557;
      564: goto B564;
      571: goto B571;
      600: goto B600;
      604: goto B604;
      633: goto B633;
      635: goto B635;
      638: goto B638;
    else D.Trap('invalid continuation') end;
  B408:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (255);
    v4 := Ord(v3 <> 2);
    if v4=0 then begin D.Step(453); goto B453 end else begin D.Step(423); goto B423 end;
  B423:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+13;
    D.ResultWord(v5);
    D.ResultWord(20);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 448;
    D.Invoke(D.Target(6),4);
    Exit;
  B448:
    D.Release(3);
    D.ResultWord(140);
    D.ReturnFrame();
    Exit;
  B453:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (-16777216);
    v4 := LongInt(RolDWord(Cardinal(v3),8 and 31));
    v5 := D.ExternalWord(D.Target(7),4);
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(500); goto B500 end else begin D.Step(470); goto B470 end;
  B470:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+19;
    D.ResultWord(v5);
    D.ResultWord(24);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    D.RestoreValues(v6);
    D.ResultWord(0);
    PC := 495;
    D.Invoke(D.Target(6),4);
    Exit;
  B495:
    D.Release(3);
    D.ResultWord(140);
    D.ReturnFrame();
    Exit;
  B500:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Check(Int64(v1)+16);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.CompareText(v2,v3,v4,v5);
    v6 := Ord(v4 <> v5);
    if v6=0 then begin D.Step(543); goto B543 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+26;
    D.ResultWord(v5);
    D.ResultWord(9);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 538;
    D.Invoke(D.Target(6),4);
    Exit;
  B538:
    D.Release(4);
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B543:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := v2 and (256);
    if v3=0 then begin D.Step(638); goto B638 end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(638); goto B638 end else begin D.Step(557); goto B557 end;
  B557:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^-3)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(638); goto B638 end else begin D.Step(564); goto B564 end;
  B564:
    v1 := D.Words[D.Check(D.Frame^-3)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 < v3);
    if v4=0 then begin D.Step(604); goto B604 end else begin D.Step(571); goto B571 end;
  B571:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+3;
    D.ResultWord(v5);
    D.ResultWord(39);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 600;
    D.Invoke(D.Target(6),4);
    Exit;
  B600:
    D.Release(4);
    begin D.Step(635); goto B635 end;
  B604:
    v1 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+0)] := v4;
    v5 := D.Pool()+3;
    D.ResultWord(v5);
    D.ResultWord(39);
    D.SaveValues();
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v6)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v6)+1)] := v8;
    D.RestoreValues(v6);
    D.ResultWord(1);
    PC := 633;
    D.Invoke(D.Target(6),4);
    Exit;
  B633:
    D.Release(4);
    begin D.Step(635); goto B635 end;
  B635:
    D.ResultWord(139);
    D.ReturnFrame();
    Exit;
  B638:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B640, B656, B658, B664, B683, B689, B691, B708, B710, B716;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      640: goto B640;
      656: goto B656;
      658: goto B658;
      664: goto B664;
      683: goto B683;
      689: goto B689;
      691: goto B691;
      708: goto B708;
      710: goto B710;
      716: goto B716;
    else D.Trap('invalid continuation') end;
  B640:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := Ord(v4 <= 1);
    if v5=0 then begin D.Step(658); goto B658 end else begin D.Step(656); goto B656 end;
  B656:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B658:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 664;
    D.Enter(8,D.Frame^);
    Exit;
  B664:
    v1 := D.Reserve(2);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+11)];
    v8 := D.Check(D.Frame^+8);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(v9)];
    D.ResultWord(v6);
    D.ResultWord(31);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 683;
    D.Enter(11,v10);
    Exit;
  B683:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(691); goto B691 end else begin D.Step(689); goto B689 end;
  B689:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B691:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v4;
    v5 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Check(D.Frame^+9);
    Dec(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+9)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(710); goto B710 end else begin D.Step(708); goto B708 end;
  B708:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B710:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+11);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 716;
    D.Enter(9,D.Frame^);
    Exit;
  B716:
    begin D.Step(664); goto B664 end;
  end;
  procedure Routine13;
  label B718, B735, B740, B769, B775, B778, B783;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      718: goto B718;
      735: goto B735;
      740: goto B740;
      769: goto B769;
      775: goto B775;
      778: goto B778;
      783: goto B783;
    else D.Trap('invalid continuation') end;
  B718:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Check(Int64(v3)+16);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+4)];
    v10 := LongInt(Int64(v7) + (v9));
    D.Words[D.Check(D.Frame^+6)] := v10;
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Check(Int64(v11)+10)];
    D.Words[D.Check(D.Frame^+8)] := v12;
    begin D.Step(735); goto B735 end;
  B735:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(783); goto B783 end else begin D.Step(740); goto B740 end;
  B740:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(D.Frame^+10)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v6) + (1));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := LongInt(Int64(v8) + (v9));
    D.Words[D.Check(D.Frame^+7)] := v10;
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(v11)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := D.Words[D.Check(Int64(v14)+11)];
    v16 := D.Words[D.Check(D.Frame^+7)];
    v17 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v15);
    D.ResultWord(v16);
    D.ResultWord(v17);
    PC := 769;
    D.Invoke(D.Target(2),28);
    Exit;
  B769:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(778); goto B778 end else begin D.Step(775); goto B775 end;
  B775:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B778:
    v1 := D.Check(D.Frame^+8);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(735); goto B735 end;
  B783:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B785, B804, B806, B812, B837, B840, B856, B862, B864, B884, B890, B892, B898, B910, B915, B922, B924, B931, B935, B937, B950, B954, B966, B971, B974, B1010, B1015, B1018, B1057, B1061, B1063, B1066;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      785: goto B785;
      804: goto B804;
      806: goto B806;
      812: goto B812;
      837: goto B837;
      840: goto B840;
      856: goto B856;
      862: goto B862;
      864: goto B864;
      884: goto B884;
      890: goto B890;
      892: goto B892;
      898: goto B898;
      910: goto B910;
      915: goto B915;
      922: goto B922;
      924: goto B924;
      931: goto B931;
      935: goto B935;
      937: goto B937;
      950: goto B950;
      954: goto B954;
      966: goto B966;
      971: goto B971;
      974: goto B974;
      1010: goto B1010;
      1015: goto B1015;
      1018: goto B1018;
      1057: goto B1057;
      1061: goto B1061;
      1063: goto B1063;
      1066: goto B1066;
    else D.Trap('invalid continuation') end;
  B785:
    D.SaveValues();
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+8);
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 804;
    D.Enter(7,D.Frame^);
    Exit;
  B804:
    v1 := D.Argument();
    if v1=0 then begin D.Step(840); goto B840 end else begin D.Step(806); goto B806 end;
  B806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(840); goto B840 end else begin D.Step(812); goto B812 end;
  B812:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := LongInt(Int64(v4) - (16));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v6;
    v7 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+1)] := v7;
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(D.Frame^+5)];
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := D.Words[D.Check(Int64(v13)+4)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(v12);
    D.ResultWord(v14);
    PC := 837;
    D.Enter(10,D.Frame^);
    Exit;
  B837:
    D.Release(3);
    D.ReturnFrame();
    Exit;
  B840:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Check(D.Frame^+8);
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Check(D.Frame^+12);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Store(v10);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 856;
    D.IndirectCall();
    Exit;
  B856:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(864); goto B864 end else begin D.Step(862); goto B862 end;
  B862:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B864:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^-2)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 884;
    D.Enter(10,D.Frame^);
    Exit;
  B884:
    D.Release(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(892); goto B892 end else begin D.Step(890); goto B890 end;
  B890:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B892:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(937); goto B937 end else begin D.Step(898); goto B898 end;
  B898:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+13)];
    v7 := Ord(v6 = 1);
    if v7<>0 then begin D.ResultWord(1); begin D.Step(922); goto B922 end end else begin D.Step(910); goto B910 end;
  B910:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := 1 and (v1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(922); goto B922 end end else begin D.Step(915); goto B915 end;
  B915:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v2 = v5);
    D.ResultWord(v6);
    begin D.Step(922); goto B922 end;
  B922:
    v1 := D.Argument();
    if v1=0 then begin D.Step(937); goto B937 end else begin D.Step(924); goto B924 end;
  B924:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(935); goto B935 end else begin D.Step(931); goto B931 end;
  B931:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+10)] := v3;
    begin D.Step(935); goto B935 end;
  B935:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B937:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (9));
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    Inc(D.Words[D.Check(v2)],v4);
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+10)];
    v7 := D.Words[D.Check(D.Frame^+8)];
    v8 := D.Words[D.Check(Int64(v7)+6)];
    v9 := Ord(v6 < v8);
    if v9=0 then begin D.Step(954); goto B954 end else begin D.Step(950); goto B950 end;
  B950:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    D.Words[D.Check(Int64(v1)+10)] := v3;
    begin D.Step(954); goto B954 end;
  B954:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Check(D.Frame^+14);
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 966;
    D.Invoke(D.Target(2),28);
    Exit;
  B966:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(974); goto B974 end else begin D.Step(971); goto B971 end;
  B971:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B974:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v2) + (v4));
    D.Words[D.Check(Int64(v1)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(D.Frame^+8)];
    v9 := D.Check(Int64(v8)+16);
    v10 := D.Words[D.Check(D.Frame^+8)];
    v11 := D.Words[D.Check(Int64(v10)+3)];
    v12 := LongInt(Int64(v9) + (v11));
    D.Words[D.Check(Int64(v7)+0)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v14) + (1));
    D.Words[D.Check(D.Frame^+13)] := v15;
    v16 := D.Words[D.Check(D.Frame^+8)];
    v17 := D.Check(Int64(v16)+16);
    D.Words[D.Check(Int64(v15)+0)] := v17;
    v18 := D.Words[D.Check(D.Frame^)];
    v19 := LongInt(Int64(v18) - (1));
    v20 := D.Words[D.Check(Int64(v19)+0)];
    v21 := D.Words[D.Check(Int64(v20)+11)];
    v22 := D.Check(D.Frame^+9);
    D.ResultWord(v21);
    D.ResultWord(v22);
    D.ResultWord(4);
    PC := 1010;
    D.Invoke(D.Target(2),28);
    Exit;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1018); goto B1018 end else begin D.Step(1015); goto B1015 end;
  B1015:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B1018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v8)+2)] := 0;
    v9 := D.Words[D.Check(D.Frame^+9)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := LongInt(Int64(v10) - (1));
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v9)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) - (1));
    v15 := D.Words[D.Check(Int64(v14)+0)];
    v16 := D.Words[D.Check(Int64(v15)+37)];
    D.Words[D.Check(D.Frame^+10)] := v16;
    v17 := D.Words[D.Check(D.Frame^+9)];
    v18 := D.Words[D.Check(D.Frame^+10)];
    v19 := D.Words[D.Check(Int64(v18)+1)];
    D.Words[D.Check(Int64(v17)+3)] := v19;
    v20 := D.Words[D.Check(D.Frame^+10)];
    v21 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v20)+1)] := v21;
    v22 := D.Words[D.Check(D.Frame^+8)];
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(Int64(v23)+0)];
    D.ResultWord(v22);
    D.ResultWord(v24);
    PC := 1057;
    D.Enter(13,D.Frame^);
    Exit;
  B1057:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    if v1=0 then begin D.Step(1063); goto B1063 end else begin D.Step(1061); goto B1061 end;
  B1061:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1063:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1066;
    D.Enter(12,D.Frame^);
    Exit;
  B1066:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1067, B1092, B1097, B1116, B1121, B1125, B1129, B1131;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1067: goto B1067;
      1092: goto B1092;
      1097: goto B1097;
      1116: goto B1116;
      1121: goto B1121;
      1125: goto B1125;
      1129: goto B1129;
      1131: goto B1131;
    else D.Trap('invalid continuation') end;
  B1067:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+2)] := 1;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (2));
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.Words[D.Check(Int64(v7)+1)];
    v9 := LongInt(Int64(v8) - (16));
    D.Words[D.Check(D.Frame^+9)] := v9;
    v10 := D.Words[D.Check(Int64(v9)+8)];
    D.Words[D.Check(D.Frame^+5)] := v10;
    begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(1131); goto B1131 end else begin D.Step(1097); goto B1097 end;
  B1097:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v3)],1);
    v4 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := D.Words[D.Check(Int64(v5)+1)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    v9 := LongInt(Int64(v8) - (1));
    v10 := D.Words[D.Check(Int64(v9)+0)];
    v11 := Ord(v6 = v10);
    if v11=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1116); goto B1116 end;
  B1116:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1121); goto B1121 end;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1125;
    D.Enter(15,v2);
    Exit;
  B1125:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    if v1=0 then begin D.Step(1092); goto B1092 end else begin D.Step(1129); goto B1129 end;
  B1129:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1131:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    if (v4<0) or (v4>v6) then D.Trap('range');
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+(v4))] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (7));
    Inc(D.Words[D.Check(v9)],1);
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1146, B1172, B1177, B1186, B1189, B1194, B1211, B1216, B1219, B1247;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      1146: goto B1146;
      1172: goto B1172;
      1177: goto B1177;
      1186: goto B1186;
      1189: goto B1189;
      1194: goto B1194;
      1211: goto B1211;
      1216: goto B1216;
      1219: goto B1219;
      1247: goto B1247;
    else D.Trap('invalid continuation') end;
  B1146:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := -(1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+37)];
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+1)];
    D.Words[D.Check(D.Frame^+8)] := v7;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1172); goto B1172 end;
  B1172:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1194); goto B1194 end else begin D.Step(1177); goto B1177 end;
  B1177:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v2 = v5);
    if v6=0 then begin D.Step(1189); goto B1189 end else begin D.Step(1186); goto B1186 end;
  B1186:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1189); goto B1189 end;
  B1189:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    begin D.Step(1172); goto B1172 end;
  B1194:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := LongInt(Int64(v3) - (1));
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+11)];
    v7 := D.Check(D.Frame^+5);
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := LongInt(Int64(v8) + (1));
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 1211;
    D.Invoke(D.Target(2),28);
    Exit;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1219); goto B1219 end else begin D.Step(1216); goto B1216 end;
  B1216:
    D.ResultWord(128);
    D.ReturnFrame();
    Exit;
  B1219:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(v1) + (2));
    v3 := D.Check(D.Frame^+5);
    D.ForwardWords(v2,v3,2);
    D.Words[D.Check(D.Frame^+7)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (16));
    D.Words[D.Check(D.Frame^+10)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) - (1));
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(Int64(v10)+14)];
    D.Words[D.Check(Int64(v9)+34)] := v11;
    v12 := D.Words[D.Check(D.Frame^+4)];
    v13 := LongInt(Int64(v12) - (1));
    v14 := D.Words[D.Check(Int64(v13)+0)];
    D.ResultWord(v14);
    PC := 1247;
    D.Enter(15,D.Frame^);
    Exit;
  B1247:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1248, B1271, B1277, B1279, B1284, B1289, B1293, B1295, B1298, B1318, B1324, B1326, B1330;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1248: goto B1248;
      1271: goto B1271;
      1277: goto B1277;
      1279: goto B1279;
      1284: goto B1284;
      1289: goto B1289;
      1293: goto B1293;
      1295: goto B1295;
      1298: goto B1298;
      1318: goto B1318;
      1324: goto B1324;
      1326: goto B1326;
      1330: goto B1330;
    else D.Trap('invalid continuation') end;
  B1248:
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := D.Check(D.Frame^+6);
    v9 := D.Check(D.Frame^+5);
    v10 := D.Check(D.Frame^+7);
    v11 := D.Words[D.Check(D.Frame^)];
    v12 := D.Words[D.Check(Int64(v11)+6)];
    D.Store(v12);
    D.ResultWord(v5);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v10);
    PC := 1271;
    D.IndirectCall();
    Exit;
  B1271:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(1279); goto B1279 end else begin D.Step(1277); goto B1277 end;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1279:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1284); goto B1284 end;
  B1284:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 and (1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(1293); goto B1293 end end else begin D.Step(1289); goto B1289 end;
  B1289:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 = 1);
    D.ResultWord(v3);
    begin D.Step(1293); goto B1293 end;
  B1293:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1298); goto B1298 end else begin D.Step(1295); goto B1295 end;
  B1295:
    D.ResultWord(130);
    D.ReturnFrame();
    Exit;
  B1298:
    v1 := D.Reserve(2);
    v2 := D.Pool()+29;
    D.Words[D.Check(Int64(v1)+1)] := v2;
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := -(1);
    v8 := D.Check(D.Frame^+5);
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1318;
    D.Enter(11,v9);
    Exit;
  B1318:
    D.Release(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    if v1=0 then begin D.Step(1326); goto B1326 end else begin D.Step(1324); goto B1324 end;
  B1324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1330;
    D.Enter(14,v2);
    Exit;
  B1330:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B1331, B1358, B1365, B1367, B1370, B1377, B1384, B1389, B1398, B1403, B1408, B1441, B1446, B1457, B1464;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1331: goto B1331;
      1358: goto B1358;
      1365: goto B1365;
      1367: goto B1367;
      1370: goto B1370;
      1377: goto B1377;
      1384: goto B1384;
      1389: goto B1389;
      1398: goto B1398;
      1403: goto B1403;
      1408: goto B1408;
      1441: goto B1441;
      1446: goto B1446;
      1457: goto B1457;
      1464: goto B1464;
    else D.Trap('invalid continuation') end;
  B1331:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Pool()+30;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Int64(0) + (4));
    v9 := SarLongInt(v8,2 and 31);
    D.ForwardWords(v5,v6,v9);
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := Ord(v10 = 2147483520);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(1365); goto B1365 end end else begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(1365); goto B1365 end;
  B1365:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1370); goto B1370 end else begin D.Step(1367); goto B1367 end;
  B1367:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B1370:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1377;
    D.Invoke(D.Target(2),19);
    Exit;
  B1377:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(1389); goto B1389 end else begin D.Step(1384); goto B1384 end;
  B1384:
    D.Words[D.Check(D.Frame^+11)] := 136;
    begin D.Step(1457); goto B1457 end;
  B1389:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Check(D.Frame^+12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 1398;
    D.Invoke(D.Target(2),28);
    Exit;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(1408); goto B1408 end else begin D.Step(1403); goto B1403 end;
  B1403:
    D.Words[D.Check(D.Frame^+11)] := 128;
    begin D.Step(1457); goto B1457 end;
  B1408:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v1)+0)] := 20300;
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v3)+4)] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v4)+2)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := -(1);
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v7)+5)] := 3;
    v8 := D.Words[D.Check(D.Frame^-1)];
    v9 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v8)+37)] := v9;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    PC := 1441;
    D.Enter(16,D.Frame^);
    Exit;
  B1441:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+11)] := v1;
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1457); goto B1457 end else begin D.Step(1446); goto B1446 end;
  B1446:
    v1 := D.Words[D.Check(D.Frame^-1)];
    D.Words[D.Check(Int64(v1)+5)] := 2;
    v2 := D.Words[D.Check(D.Frame^+12)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v3) + (v3));
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := LongInt(Int64(v4) + (v5));
    D.Words[D.Check(Int64(v2)+5)] := v6;
    begin D.Step(1457); goto B1457 end;
  B1457:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1464;
    D.Invoke(D.Target(2),20);
    Exit;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1466, B1479, B1481, B1487, B1499, B1503, B1505, B1513, B1515, B1521;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1466: goto B1466;
      1479: goto B1479;
      1481: goto B1481;
      1487: goto B1487;
      1499: goto B1499;
      1503: goto B1503;
      1505: goto B1505;
      1513: goto B1513;
      1515: goto B1515;
      1521: goto B1521;
    else D.Trap('invalid continuation') end;
  B1466:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := Ord(v3 <= 1);
    if v4=0 then begin D.Step(1481); goto B1481 end else begin D.Step(1479); goto B1479 end;
  B1479:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1481:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1487;
    D.Enter(8,D.Frame^);
    Exit;
  B1487:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(v7)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(31);
    D.ResultWord(v6);
    PC := 1499;
    D.Enter(17,v8);
    Exit;
  B1499:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    if v1=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1503); goto B1503 end;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1505:
    v1 := D.Check(D.Frame^+6);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(1515); goto B1515 end else begin D.Step(1513); goto B1513 end;
  B1513:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Check(D.Frame^+5);
    v3 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1521;
    D.Enter(9,D.Frame^);
    Exit;
  B1521:
    begin D.Step(1487); goto B1487 end;
  end;
  procedure Routine17;
  label B1523, B1547, B1553, B1555, B1573, B1579, B1581, B1587, B1589, B1600, B1615;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1523: goto B1523;
      1547: goto B1547;
      1553: goto B1553;
      1555: goto B1555;
      1573: goto B1573;
      1579: goto B1579;
      1581: goto B1581;
      1587: goto B1587;
      1589: goto B1589;
      1600: goto B1600;
      1615: goto B1615;
    else D.Trap('invalid continuation') end;
  B1523:
    D.SaveValues();
    D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+10)] := 2147483520;
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Store(v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Check(D.Frame^+9);
    v7 := D.Check(D.Frame^+11);
    v8 := D.Check(D.Frame^+13);
    v9 := D.Words[D.Check(D.Frame^)];
    v10 := D.Words[D.Check(Int64(v9)+6)];
    D.Store(v10);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 1547;
    D.IndirectCall();
    Exit;
  B1547:
    D.Release(1);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(1555); goto B1555 end else begin D.Step(1553); goto B1553 end;
  B1553:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1555:
    v1 := D.Reserve(3);
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+2)] := v3;
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v9);
    D.ResultWord(v11);
    PC := 1573;
    D.Enter(10,D.Frame^);
    Exit;
  B1573:
    D.Release(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    if v1=0 then begin D.Step(1581); goto B1581 end else begin D.Step(1579); goto B1579 end;
  B1579:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  B1581:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := v1 and (2);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1587); goto B1587 end;
  B1587:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B1589:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Check(D.Frame^+10);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 1600;
    D.Invoke(D.Target(2),28);
    Exit;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+9)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v8)+4)] := v9;
    v10 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v10);
    PC := 1615;
    D.Enter(18,D.Frame^);
    Exit;
  B1615:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1616, B1627, B1632, B1644, B1656, B1667, B1669;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1616: goto B1616;
      1627: goto B1627;
      1632: goto B1632;
      1644: goto B1644;
      1656: goto B1656;
      1667: goto B1667;
      1669: goto B1669;
    else D.Trap('invalid continuation') end;
  B1616:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1627); goto B1627 end;
  B1627:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <> v2);
    if v3=0 then begin D.Step(1669); goto B1669 end else begin D.Step(1632); goto B1632 end;
  B1632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(1656); goto B1656 end else begin D.Step(1644); goto B1644 end;
  B1644:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := D.Words[D.Check(Int64(v6)+11)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1656;
    D.Invoke(D.Target(2),29);
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    v5 := D.Check(D.Frame^+6);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(2);
    PC := 1667;
    D.Invoke(D.Target(2),29);
    Exit;
  B1667:
    begin D.Step(1627); goto B1627 end;
  B1669:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+4)] := v3;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B1674, B1705, B1712, B1714, B1717, B1724, B1733, B1738, B1751, B1754, B1767, B1771, B1774, B1781;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11: LongInt;
  begin
    case PC of
      1674: goto B1674;
      1705: goto B1705;
      1712: goto B1712;
      1714: goto B1714;
      1717: goto B1717;
      1724: goto B1724;
      1733: goto B1733;
      1738: goto B1738;
      1751: goto B1751;
      1754: goto B1754;
      1767: goto B1767;
      1771: goto B1771;
      1774: goto B1774;
      1781: goto B1781;
    else D.Trap('invalid continuation') end;
  B1674:
    D.SaveValues();
    D.Reserve(3);
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Words[D.Check(D.Frame^+9)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 2147483520;
    D.Words[D.Check(D.Frame^+12)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Pool()+31;
    v7 := D.Words[D.Check(D.Frame^+4)];
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := LongInt(Int64(0) + (4));
    v9 := SarLongInt(v8,2 and 31);
    D.ForwardWords(v5,v6,v9);
    v10 := D.Words[D.Check(D.Frame^-1)];
    v11 := Ord(v10 = 2147483520);
    if v11<>0 then begin D.ResultWord(1); begin D.Step(1712); goto B1712 end end else begin D.Step(1705); goto B1705 end;
  B1705:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(1712); goto B1712 end;
  B1712:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1717); goto B1717 end else begin D.Step(1714); goto B1714 end;
  B1714:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B1717:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1724;
    D.Invoke(D.Target(2),19);
    Exit;
  B1724:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(52) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1738); goto B1738 end else begin D.Step(1733); goto B1733 end;
  B1733:
    D.Words[D.Check(D.Frame^+10)] := 136;
    begin D.Step(1774); goto B1774 end;
  B1738:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 20300);
    if v5=0 then begin D.Step(1754); goto B1754 end else begin D.Step(1751); goto B1751 end;
  B1751:
    D.Trap('TRAP 72');
    Exit;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Pool()+32;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := -(1);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 1767;
    D.Enter(17,D.Frame^);
    Exit;
  B1767:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+10)] := v1;
    if v1=0 then begin D.Step(1774); goto B1774 end else begin D.Step(1771); goto B1771 end;
  B1771:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 1774;
    D.Enter(19,D.Frame^);
    Exit;
  B1774:
    v1 := D.Words[D.Check(D.Frame^-1)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1781;
    D.Invoke(D.Target(2),20);
    Exit;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1783, B1797, B1810, B1813, B1825, B1828, B1830, B1835, B1842, B1849, B1852;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1783: goto B1783;
      1797: goto B1797;
      1810: goto B1810;
      1813: goto B1813;
      1825: goto B1825;
      1828: goto B1828;
      1830: goto B1830;
      1835: goto B1835;
      1842: goto B1842;
      1849: goto B1849;
      1852: goto B1852;
    else D.Trap('invalid continuation') end;
  B1783:
    D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := -(1);
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 1797;
    D.Invoke(D.Target(2),33);
    Exit;
  B1797:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+37)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 20300);
    if v5=0 then begin D.Step(1813); goto B1813 end else begin D.Step(1810); goto B1810 end;
  B1810:
    D.Trap('TRAP 72');
    Exit;
  B1813:
    v1 := D.Check(D.Frame^+6);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := LongInt(Int64(v2) + (2));
    D.ForwardWords(v1,v3,2);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1828); goto B1828 end else begin D.Step(1825); goto B1825 end;
  B1825:
    D.Trap('TRAP 72');
    Exit;
  B1828:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(1830); goto B1830 end;
  B1830:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1849); goto B1849 end else begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.Store(v4);
    PC := 1842;
    D.IndirectCall();
    Exit;
  B1842:
    v1 := D.Argument();
    v2 := D.Reserve(v1);
    v3 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(1830); goto B1830 end;
  B1849:
    D.Finished^ := True;
    Exit;
  B1852:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B1853, B1864, B1870, B1872, B1875, B1881, B1893, B1896, B1907, B1915;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1853: goto B1853;
      1864: goto B1864;
      1870: goto B1870;
      1872: goto B1872;
      1875: goto B1875;
      1881: goto B1881;
      1893: goto B1893;
      1896: goto B1896;
      1907: goto B1907;
      1915: goto B1915;
    else D.Trap('invalid continuation') end;
  B1853:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1870); goto B1870 end end else begin D.Step(1864); goto B1864 end;
  B1864:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 16724);
    D.ResultWord(v3);
    begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1875); goto B1875 end else begin D.Step(1872); goto B1872 end;
  B1872:
    D.ResultWord(135);
    D.ReturnFrame();
    Exit;
  B1875:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (6));
    D.ResultWord(v2);
    PC := 1881;
    D.Invoke(D.Target(2),19);
    Exit;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+37)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 20300);
    if v5=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1893); goto B1893 end;
  B1893:
    D.Trap('TRAP 72');
    Exit;
  B1896:
    v1 := D.Check(D.Frame^+4);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v4) + (6));
    D.ResultWord(v5);
    PC := 1907;
    D.Invoke(D.Target(2),20);
    Exit;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Token(0,20);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1915;
    D.Invoke(D.Target(2),32);
    Exit;
  B1915:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B1916, B1929, B1932;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38: LongInt;
  begin
    case PC of
      1916: goto B1916;
      1929: goto B1929;
      1932: goto B1932;
    else D.Trap('invalid continuation') end;
  B1916:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3 = 2147483520);
    if v4=0 then begin D.Step(1932); goto B1932 end else begin D.Step(1929); goto B1929 end;
  B1929:
    D.Trap('TRAP 72');
    Exit;
  B1932:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := LongInt(Int64(v3) - (16));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+4)];
    v11 := LongInt(Cardinal(v10) shl (2 and 31));
    v12 := LongInt(Int64(v11) - (1));
    D.Words[D.Check(Int64(v8)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+0)];
    D.Words[D.Check(Int64(v13)+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+9)];
    v19 := LongInt(Int64(v18) - (1));
    D.Words[D.Check(Int64(v16)+5)] := v19;
    v20 := D.Words[D.Check(D.Frame^+4)];
    v21 := D.Words[D.Check(D.Frame^+7)];
    v22 := D.Words[D.Check(Int64(v21)+1)];
    D.Words[D.Check(Int64(v20)+2)] := v22;
    v23 := D.Words[D.Check(D.Frame^+4)];
    v24 := D.Words[D.Check(D.Frame^+6)];
    v25 := D.Words[D.Check(Int64(v24)+3)];
    v26 := LongInt(Cardinal(v25) shl (2 and 31));
    v27 := LongInt(Int64(v26) - (1));
    D.Words[D.Check(Int64(v23)+3)] := v27;
    v28 := D.Words[D.Check(D.Frame^+4)];
    v29 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v28)+6)] := v29;
    v30 := D.Words[D.Check(D.Frame^+4)];
    v31 := D.Words[D.Check(D.Frame^+5)];
    v32 := D.Words[D.Check(D.Frame^+6)];
    v33 := D.Words[D.Check(Int64(v32)+8)];
    v34 := LongInt(Int64(v31) - (v33));
    D.Words[D.Check(Int64(v30)+7)] := v34;
    v35 := D.Words[D.Check(D.Frame^+4)];
    v36 := D.Words[D.Check(D.Frame^+6)];
    v37 := D.Words[D.Check(Int64(v36)+8)];
    v38 := LongInt(Int64(v37) - (2));
    D.Words[D.Check(Int64(v35)+8)] := v38;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B1990, B2004, B2009, B2012;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      1990: goto B1990;
      2004: goto B2004;
      2009: goto B2009;
      2012: goto B2012;
    else D.Trap('invalid continuation') end;
  B1990:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    v1 := D.ExternalWord(D.Target(2),8);
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Global(2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(6);
    PC := 2004;
    D.Invoke(D.Target(2),28);
    Exit;
  B2004:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(2012); goto B2012 end else begin D.Step(2009); goto B2009 end;
  B2009:
    D.Trap('TRAP 72');
    Exit;
  B2012:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v1)+0)] := 20300;
    v2 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v2)+1)] := 2147483520;
    v3 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v3)+4)] := 2147483520;
    v4 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v4)+5)] := 0;
    v5 := D.Words[D.Global(2)];
    v6 := LongInt(Int64(v5) + (2));
    v7 := LongInt(Int64(v6) + (1));
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+0)] := v8;
    D.Words[D.Check(Int64(v6)+0)] := 2147483520;
    v9 := D.ExternalWord(D.Target(2),8);
    D.Words[D.Global(3)] := v9;
    v10 := D.Words[D.Global(2)];
    D.Words[D.Check(Int64(v9)+37)] := v10;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    84..163: Routine6;
    170..273: Routine7;
    281..331: Routine1;
    332..332: Routine8;
    362..383: Routine9;
    408..638: Routine10;
    640..716: Routine12;
    718..783: Routine13;
    785..1066: Routine11;
    1067..1131: Routine15;
    1146..1247: Routine14;
    1248..1330: Routine16;
    1331..1464: Routine2;
    1466..1521: Routine18;
    1523..1615: Routine17;
    1616..1669: Routine19;
    1674..1781: Routine4;
    1783..1852: Routine20;
    1853..1915: Routine3;
    1916..1932: Routine5;
    1990..2012: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
