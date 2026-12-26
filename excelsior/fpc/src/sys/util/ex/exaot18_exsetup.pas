unit ExAot18_exSetUp;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from ex/exSetUp.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init18(var Image: TCodeModule);
procedure Run18(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init18(var Image: TCodeModule);
  const DataBytes: array[0..1407] of Byte = (
    101,120,83,101,116,85,112,0,69,88,46,83,69,84,85,80,0,0,0,0,35,105,47,111,32,101,114,114,111,114,58,32,
    0,0,0,0,35,0,0,0,32,37,37,115,0,0,0,0,72,73,84,32,65,78,89,32,75,69,89,0,68,79,78,69,
    0,0,0,0,99,97,110,39,116,32,99,108,111,115,101,32,102,105,108,101,32,34,37,115,34,0,0,0,110,111,32,109,
    101,109,111,114,121,32,102,111,114,32,98,117,102,102,101,114,0,0,0,0,99,97,110,39,116,32,114,101,97,100,32,102,
    105,108,101,32,34,37,115,34,0,0,0,0,105,108,108,101,103,97,108,32,109,97,99,114,111,115,32,105,110,32,102,105,
    108,101,32,34,37,115,34,0,110,111,32,109,101,109,111,114,121,32,102,111,114,32,98,117,102,102,101,114,0,0,0,0,
    99,97,110,39,116,32,119,114,105,116,101,32,102,105,108,101,32,34,37,115,34,0,0,0,114,0,0,0,99,97,110,39,
    116,32,108,111,111,107,117,112,32,102,105,108,101,32,34,37,115,34,0,0,99,97,110,39,116,32,114,101,97,100,32,102,
    105,108,101,32,34,37,115,34,0,0,0,0,115,101,101,107,32,101,114,114,111,114,32,105,110,32,34,37,115,34,0,0,
    119,0,0,0,99,97,110,39,116,32,99,114,101,97,116,101,32,102,105,108,101,32,34,37,115,34,0,0,99,97,110,39,
    116,32,119,114,105,116,101,32,32,102,105,108,101,32,34,37,115,34,0,0,99,97,110,39,116,32,115,101,116,32,101,111,
    102,32,105,110,32,102,105,108,101,32,34,37,115,34,0,0,63,0,0,0,32,37,99,0,43,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,43,0,124,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,32,32,124,0,43,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,
    45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,43,0,
    32,32,61,32,0,0,0,0,32,32,32,32,117,115,101,32,65,82,82,79,87,83,32,116,111,32,109,111,118,101,32,32,
    32,92,110,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,92,110,0,
    32,46,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,45,46,32,92,110,0,32,124,32,32,
    32,32,69,88,73,84,32,32,32,32,32,32,32,32,32,32,32,32,32,124,32,92,110,0,32,124,32,32,32,32,76,73,
    78,69,83,32,32,32,32,32,37,51,100,32,32,32,32,124,32,92,110,0,32,124,32,32,32,32,67,79,76,85,77,78,
    83,32,32,32,37,51,100,32,32,32,32,124,32,92,110,0,32,124,32,32,32,32,84,65,66,32,74,85,77,80,32,32,
    37,51,100,32,32,32,32,124,32,92,110,0,32,124,32,32,32,32,85,80,32,65,82,69,65,32,32,32,37,51,100,32,
    32,32,32,124,32,92,110,0,32,124,32,32,32,32,68,87,32,65,82,69,65,32,32,32,37,51,100,32,32,32,32,124,
    32,92,110,0,32,124,32,32,32,32,80,65,71,69,32,74,85,77,80,32,37,51,100,32,32,32,32,124,32,92,110,0,
    32,124,32,32,32,32,73,78,83,32,32,32,32,32,32,32,37,51,100,32,32,32,32,124,32,92,110,0,32,124,32,32,
    32,32,66,69,76,76,32,32,32,32,32,32,37,51,100,32,32,32,32,124,32,92,110,0,32,124,32,32,32,32,73,78,
    70,79,76,73,78,69,32,32,37,51,100,32,32,32,32,124,32,92,110,0,32,124,32,32,32,32,80,65,82,65,71,82,
    65,80,72,32,37,51,100,32,32,32,32,124,32,92,110,0,32,124,32,32,32,32,76,69,70,84,32,32,77,82,71,32,
    37,51,100,32,32,32,32,124,32,92,110,0,32,124,32,32,32,32,82,73,71,72,84,32,77,82,71,32,37,51,100,32,
    32,32,32,124,32,92,110,0,32,124,32,32,32,32,83,65,86,69,32,32,32,32,32,32,32,32,32,32,32,32,32,124,
    32,92,110,0,32,124,32,32,32,32,82,69,67,65,76,76,32,32,32,32,32,32,32,32,32,32,32,124,32,92,110,0,
    32,124,32,32,32,32,79,82,73,71,73,78,65,76,32,32,32,32,32,32,32,32,32,124,32,92,110,0,32,124,32,32,
    32,32,73,78,83,84,65,76,76,32,32,32,32,32,32,32,32,32,32,124,32,92,110,0,32,124,95,95,95,95,95,95,
    95,95,95,95,95,95,95,95,95,95,95,95,95,95,95,124,32,92,110,0,32,32,67,82,32,116,111,32,115,101,108,101,
    99,116,32,111,114,32,101,110,116,101,114,32,92,110,0,0,32,32,69,83,67,32,116,111,32,101,120,105,116,32,32,32,
    32,32,32,32,32,32,32,32,92,110,0,0,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,32,
    32,32,32,32,0,0,0,0,61,0,0,0,61,37,100,32,0,0,0,0,61,37,100,0,32,32,32,32,0,0,0,0,
    37,51,100,0,165,7,0,0,170,7,0,0,175,7,0,0,180,7,0,0,185,7,0,0,190,7,0,0,195,7,0,0,
    206,7,0,0,217,7,0,0,228,7,0,0,233,7,0,0,238,7,0,0,99,97,110,39,116,32,111,112,101,110,32,112,
    97,116,104,115,32,34,37,115,34,0,0,0,134,8,0,0,56,8,0,0,76,0,0,0,87,0,0,0,174,0,0,0,
    180,0,0,0,192,0,0,0,239,0,0,0,220,0,0,0,91,2,0,0,198,1,0,0,217,1,0,0,62,3,0,0,
    113,3,0,0,9,4,0,0,125,4,0,0,96,5,0,0,173,6,0,0,14,7,0,0,2,0,0,0,12,0,0,0);

  begin with Image do begin
    Name := 'exSetUp'; Path := Name+'.pas';
    Pool := 331; Procs := 19; Code := Procs;
    Multi := 1; Extra := 12;
    Globals := 18; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 38;
    Imports[1].Target := 46;
    Imports[2].Target := 55;
    Imports[3].Target := 37;
    Imports[4].Target := 8;
    Imports[5].Target := 36;
    Imports[6].Target := 56;
    Imports[7].Target := 6;
    Imports[8].Target := 7;
    Imports[9].Target := 61;
  end end;

procedure Run18(var PC: Integer; const D: TDirectContext);
  procedure Routine2;
  label B76, B86;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      76: goto B76;
      86: goto B86;
    else D.Trap('invalid continuation') end;
  B76:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 86;
    D.Invoke(D.Target(2),8);
    Exit;
  B86:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B87, B89, B95, B105, B107, B114, B117, B119, B124, B130, B143, B158, B168, B173;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      87: goto B87;
      89: goto B89;
      95: goto B95;
      105: goto B105;
      107: goto B107;
      114: goto B114;
      117: goto B117;
      119: goto B119;
      124: goto B124;
      130: goto B130;
      143: goto B143;
      158: goto B158;
      168: goto B168;
      173: goto B173;
    else D.Trap('invalid continuation') end;
  B87:
    D.SaveValues();
    PC := 89;
    D.Enter(2,D.Frame^);
    Exit;
  B89:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(107); goto B107 end else begin D.Step(95); goto B95 end;
  B95:
    v1 := D.Pool()+5;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 105;
    D.Invoke(D.Target(2),5);
    Exit;
  B105:
    begin D.Step(117); goto B117 end;
  B107:
    v1 := D.Pool()+9;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    begin D.Step(114); goto B114 end;
  B114:
    PC := 117;
    D.Invoke(D.Target(2),5);
    Exit;
  B117:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    begin D.Step(119); goto B119 end;
  B119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 124;
    D.Invoke(D.Target(2),5);
    Exit;
  B124:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(143); goto B143 end else begin D.Step(130); goto B130 end;
  B130:
    v1 := D.ExternalWord(D.Target(5),9);
    v2 := D.Pool()+10;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 143;
    D.Invoke(D.Target(2),7);
    Exit;
  B143:
    v1 := D.ExternalWord(D.Target(2),5);
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(2),5);
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := LongInt(Int64(v5) - (13));
    D.ResultWord(v3);
    D.ResultWord(v6);
    PC := 158;
    D.Invoke(D.Target(2),8);
    Exit;
  B158:
    v1 := D.Pool()+12;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(11);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 168;
    D.Invoke(D.Target(2),5);
    Exit;
  B168:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 173;
    D.Invoke(D.Target(3),1);
    Exit;
  B173:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B174, B175, B179;
  begin
    case PC of
      174: goto B174;
      175: goto B175;
      179: goto B179;
    else D.Trap('invalid continuation') end;
  B174:
    PC := 175;
    D.Enter(2,D.Frame^);
    Exit;
  B175:
    D.ResultWord(0);
    PC := 179;
    D.Invoke(D.Target(2),13);
    Exit;
  B179:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B180, B181, B191;
  var v1, v2: LongInt;
  begin
    case PC of
      180: goto B180;
      181: goto B181;
      191: goto B191;
    else D.Trap('invalid continuation') end;
  B180:
    PC := 181;
    D.Enter(4,D.Frame^);
    Exit;
  B181:
    v1 := D.Pool()+15;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 191;
    D.Invoke(D.Target(2),5);
    Exit;
  B191:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B192, B198, B204, B217, B219;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      192: goto B192;
      198: goto B198;
      204: goto B204;
      217: goto B217;
      219: goto B219;
    else D.Trap('invalid continuation') end;
  B192:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    D.ResultWord(v2);
    PC := 198;
    D.Invoke(D.Target(5),3);
    Exit;
  B198:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(219); goto B219 end else begin D.Step(204); goto B204 end;
  B204:
    v1 := D.Pool()+17;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 217;
    D.Enter(3,D.Frame^);
    Exit;
  B217:
    D.Release(1);
    begin D.Step(219); goto B219 end;
  B219:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B220, B226, B238;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      220: goto B220;
      226: goto B226;
      238: goto B238;
    else D.Trap('invalid continuation') end;
  B220:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(238); goto B238 end else begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 238;
    D.Invoke(D.Target(7),2);
    Exit;
  B238:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B239, B252, B260, B261, B271, B276, B285, B286, B292, B298, B311, B314, B315, B319, B359, B366, B368, B374, B381, B383, B389, B396, B398, B411, B414, B415, B417, B422, B447, B452, B453;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14: LongInt;
  begin
    case PC of
      239: goto B239;
      252: goto B252;
      260: goto B260;
      261: goto B261;
      271: goto B271;
      276: goto B276;
      285: goto B285;
      286: goto B286;
      292: goto B292;
      298: goto B298;
      311: goto B311;
      314: goto B314;
      315: goto B315;
      319: goto B319;
      359: goto B359;
      366: goto B366;
      368: goto B368;
      374: goto B374;
      381: goto B381;
      383: goto B383;
      389: goto B389;
      396: goto B396;
      398: goto B398;
      411: goto B411;
      414: goto B414;
      415: goto B415;
      417: goto B417;
      422: goto B422;
      447: goto B447;
      452: goto B452;
      453: goto B453;
    else D.Trap('invalid continuation') end;
  B239:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 252;
    D.Invoke(D.Target(5),18);
    Exit;
  B252:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := Ord(v1 <= 256);
    if v2=0 then begin D.Step(261); goto B261 end else begin D.Step(260); goto B260 end;
  B260:
    D.ReturnFrame();
    Exit;
  B261:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 271;
    D.Invoke(D.Target(7),1);
    Exit;
  B271:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(286); goto B286 end else begin D.Step(276); goto B276 end;
  B276:
    v1 := D.Pool()+23;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 285;
    D.Enter(3,D.Frame^);
    Exit;
  B285:
    D.ReturnFrame();
    Exit;
  B286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 292;
    D.Invoke(D.Target(5),30);
    Exit;
  B292:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(315); goto B315 end else begin D.Step(298); goto B298 end;
  B298:
    v1 := D.Pool()+29;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 311;
    D.Enter(3,D.Frame^);
    Exit;
  B311:
    D.Release(1);
    PC := 314;
    D.Enter(8,D.Frame^);
    Exit;
  B314:
    D.ReturnFrame();
    Exit;
  B315:
    D.Words[D.Check(D.Frame^+8)] := 256;
    begin D.Step(319); goto B319 end;
  B319:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>65535) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Words[D.Check(D.Frame^+12)] := v7;
    v8 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+8)];
    if (v10<0) or (v10>65535) then D.Trap('range');
    v11 := D.Bytes[D.ByteIndex(v9,v10)];
    D.Words[D.Check(D.Frame^+11)] := v11;
    v12 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v12)],2);
    v13 := D.Words[D.Check(D.Frame^+10)];
    v14 := Ord(v13 = 204);
    if v14=0 then begin D.Step(368); goto B368 end else begin D.Step(359); goto B359 end;
  B359:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 366;
    D.Invoke(D.Target(1),11);
    Exit;
  B366:
    begin D.Step(415); goto B415 end;
  B368:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 187);
    if v2=0 then begin D.Step(383); goto B383 end else begin D.Step(374); goto B374 end;
  B374:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 381;
    D.Invoke(D.Target(1),12);
    Exit;
  B381:
    begin D.Step(415); goto B415 end;
  B383:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 = 136);
    if v2=0 then begin D.Step(398); goto B398 end else begin D.Step(389); goto B389 end;
  B389:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 396;
    D.Invoke(D.Target(1),13);
    Exit;
  B396:
    begin D.Step(415); goto B415 end;
  B398:
    v1 := D.Pool()+35;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 411;
    D.Enter(3,D.Frame^);
    Exit;
  B411:
    D.Release(1);
    PC := 414;
    D.Enter(8,D.Frame^);
    Exit;
  B414:
    D.ReturnFrame();
    Exit;
  B415:
    D.Words[D.Check(D.Frame^+9)] := 0;
    begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(447); goto B447 end else begin D.Step(422); goto B422 end;
  B422:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Check(D.Frame^+11);
    Dec(D.Words[D.Check(v8)],1);
    begin D.Step(417); goto B417 end;
  B447:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 >= v2);
    if v3=0 then begin D.Step(319); goto B319 end else begin D.Step(452); goto B452 end;
  B452:
    PC := 453;
    D.Enter(8,D.Frame^);
    Exit;
  B453:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B454, B460, B472;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      454: goto B454;
      460: goto B460;
      472: goto B472;
    else D.Trap('invalid continuation') end;
  B454:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(472); goto B472 end else begin D.Step(460); goto B460 end;
  B460:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := LongInt(Int64(v4) + (3));
    v6 := SarLongInt(v5,2 and 31);
    D.ResultWord(v2);
    D.ResultWord(v6);
    PC := 472;
    D.Invoke(D.Target(7),2);
    Exit;
  B472:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B473, B479, B483, B486, B489, B500, B503, B508, B511, B569, B574, B602;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27: LongInt;
  begin
    case PC of
      473: goto B473;
      479: goto B479;
      483: goto B483;
      486: goto B486;
      489: goto B489;
      500: goto B500;
      503: goto B503;
      508: goto B508;
      511: goto B511;
      569: goto B569;
      574: goto B574;
      602: goto B602;
    else D.Trap('invalid continuation') end;
  B473:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(0 < v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(483); goto B483 end end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 <= 255);
    D.ResultWord(v2);
    begin D.Step(483); goto B483 end;
  B483:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(489); goto B489 end else begin D.Step(486); goto B486 end;
  B486:
    D.Trap('TRAP 72');
    Exit;
  B489:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := LongInt(Int64(v2) + (4));
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    v8 := Ord(v5 >= v7);
    if v8=0 then begin D.Step(503); goto B503 end else begin D.Step(500); goto B500 end;
  B500:
    D.Trap('TRAP 72');
    Exit;
  B503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(511); goto B511 end else begin D.Step(508); goto B508 end;
  B508:
    D.Trap('TRAP 72');
    Exit;
  B511:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v5);
    v6 := D.Words[D.Check(D.Frame^)];
    v7 := LongInt(Int64(v6) + (8));
    Inc(D.Words[D.Check(v7)],1);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := D.Words[D.Check(Int64(v8)+5)];
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    if (v11<0) or (v11>65535) then D.Trap('range');
    v12 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v9,v11)] := Byte(v12);
    v13 := D.Words[D.Check(D.Frame^)];
    v14 := LongInt(Int64(v13) + (8));
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    v17 := D.Words[D.Check(D.Frame^)];
    v18 := D.Words[D.Check(Int64(v17)+8)];
    if (v18<0) or (v18>65535) then D.Trap('range');
    v19 := D.Words[D.Check(D.Frame^+5)];
    D.Bytes[D.ByteIndex(v16,v18)] := Byte(v19);
    v20 := D.Words[D.Check(D.Frame^)];
    v21 := LongInt(Int64(v20) + (8));
    Inc(D.Words[D.Check(v21)],1);
    v22 := D.Words[D.Check(D.Frame^)];
    v23 := D.Words[D.Check(Int64(v22)+5)];
    v24 := D.Words[D.Check(D.Frame^)];
    v25 := D.Words[D.Check(Int64(v24)+8)];
    if (v25<0) or (v25>65535) then D.Trap('range');
    D.Bytes[D.ByteIndex(v23,v25)] := Byte(0);
    v26 := D.Words[D.Check(D.Frame^)];
    v27 := LongInt(Int64(v26) + (8));
    Inc(D.Words[D.Check(v27)],1);
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(569); goto B569 end;
  B569:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(602); goto B602 end else begin D.Step(574); goto B574 end;
  B574:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    if (v4<0) or (v4>65535) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    if (v6<0) or (v6>65535) then D.Trap('range');
    v7 := D.Bytes[D.ByteIndex(v5,v6)];
    D.Bytes[D.ByteIndex(v2,v4)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (8));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v10)],1);
    v11 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v11)],1);
    begin D.Step(569); goto B569 end;
  B602:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B603, B621, B629, B643, B657, B672, B682, B687, B696, B697, B702, B719, B728, B736, B741, B747, B755, B760, B766, B774, B779, B785, B794, B805, B811, B824, B827, B828, B829;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      603: goto B603;
      621: goto B621;
      629: goto B629;
      643: goto B643;
      657: goto B657;
      672: goto B672;
      682: goto B682;
      687: goto B687;
      696: goto B696;
      697: goto B697;
      702: goto B702;
      719: goto B719;
      728: goto B728;
      736: goto B736;
      741: goto B741;
      747: goto B747;
      755: goto B755;
      760: goto B760;
      766: goto B766;
      774: goto B774;
      779: goto B779;
      785: goto B785;
      794: goto B794;
      805: goto B805;
      811: goto B811;
      824: goto B824;
      827: goto B827;
      828: goto B828;
      829: goto B829;
    else D.Trap('invalid continuation') end;
  B603:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 256;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(621); goto B621 end;
  B621:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 629;
    D.Invoke(D.Target(1),14);
    Exit;
  B629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (4));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+10);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 643;
    D.Invoke(D.Target(1),15);
    Exit;
  B643:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (4));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := D.Check(D.Frame^+6);
    v7 := D.Check(D.Frame^+10);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 657;
    D.Invoke(D.Target(1),16);
    Exit;
  B657:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (4));
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+11)];
    v6 := LongInt(Int64(v5) + (1));
    D.Words[D.Check(D.Frame^+11)] := v6;
    v7 := D.Words[D.Check(D.Frame^+12)];
    v8 := Ord(v6 > v7);
    if v8=0 then begin D.Step(621); goto B621 end else begin D.Step(672); goto B672 end;
  B672:
    v1 := D.Check(D.Frame^+5);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) + (3));
    v4 := SarLongInt(v3,2 and 31);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 682;
    D.Invoke(D.Target(7),1);
    Exit;
  B682:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(697); goto B697 end else begin D.Step(687); goto B687 end;
  B687:
    v1 := D.Pool()+42;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 696;
    D.Enter(3,D.Frame^);
    Exit;
  B696:
    D.ReturnFrame();
    Exit;
  B697:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(702); goto B702 end;
  B702:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+8)] := v4;
    v5 := D.Words[D.Check(D.Frame^+12)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(702); goto B702 end else begin D.Step(719); goto B719 end;
  B719:
    D.Words[D.Check(D.Frame^+8)] := 256;
    D.Words[D.Check(D.Frame^+11)] := 0;
    D.Words[D.Check(D.Frame^+12)] := 255;
    begin D.Step(728); goto B728 end;
  B728:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 736;
    D.Invoke(D.Target(1),14);
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(747); goto B747 end else begin D.Step(741); goto B741 end;
  B741:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(204);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 747;
    D.Enter(11,D.Frame^);
    Exit;
  B747:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 755;
    D.Invoke(D.Target(1),15);
    Exit;
  B755:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(766); goto B766 end else begin D.Step(760); goto B760 end;
  B760:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(187);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 766;
    D.Enter(11,D.Frame^);
    Exit;
  B766:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Check(D.Frame^+6);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 774;
    D.Invoke(D.Target(1),16);
    Exit;
  B774:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(785); goto B785 end else begin D.Step(779); goto B779 end;
  B779:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(136);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 785;
    D.Enter(11,D.Frame^);
    Exit;
  B785:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(728); goto B728 end else begin D.Step(794); goto B794 end;
  B794:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := LongInt(Int64(v3) - (48));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    D.ResultWord(v4);
    PC := 805;
    D.Invoke(D.Target(5),33);
    Exit;
  B805:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(828); goto B828 end else begin D.Step(811); goto B811 end;
  B811:
    v1 := D.Pool()+48;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 824;
    D.Enter(3,D.Frame^);
    Exit;
  B824:
    D.Release(1);
    PC := 827;
    D.Enter(10,D.Frame^);
    Exit;
  B827:
    D.ReturnFrame();
    Exit;
  B828:
    PC := 829;
    D.Enter(10,D.Frame^);
    Exit;
  B829:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B830;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18: LongInt;
  begin
    case PC of
      830: goto B830;
    else D.Trap('invalid continuation') end;
  B830:
    D.Reserve(1);
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.ExternalWord(D.Target(2),5);
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.Words[D.Check(Int64(v4)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+5)] := 8;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+8)] := 1;
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+6)] := 1;
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v10)+7)] := 1;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+2)] := 2;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v12)+3)] := 2;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := D.Words[D.Check(Int64(v13)+0)];
    v15 := LongInt(Int64(v14) - (9));
    D.Words[D.Check(Int64(v13)+4)] := v15;
    v16 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v16)+9)] := 5;
    v17 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v17)+10)] := 0;
    v18 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v18)+11)] := 63;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B881, B900, B908, B921, B924, B925, B932, B938, B951, B954, B955, B963, B970, B972, B978, B984, B991, B993, B999, B1005, B1011, B1024, B1028, B1030, B1032;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      881: goto B881;
      900: goto B900;
      908: goto B908;
      921: goto B921;
      924: goto B924;
      925: goto B925;
      932: goto B932;
      938: goto B938;
      951: goto B951;
      954: goto B954;
      955: goto B955;
      963: goto B963;
      970: goto B970;
      972: goto B972;
      978: goto B978;
      984: goto B984;
      991: goto B991;
      993: goto B993;
      999: goto B999;
      1005: goto B1005;
      1011: goto B1011;
      1024: goto B1024;
      1028: goto B1028;
      1030: goto B1030;
      1032: goto B1032;
    else D.Trap('invalid continuation') end;
  B881:
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Words[D.Global(4)];
    D.Store(v1);
    v2 := D.Check(D.Frame^+4);
    v3 := D.Pool()+2;
    v4 := D.Pool()+54;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(8);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 900;
    D.Invoke(D.Target(5),63);
    Exit;
  B900:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(925); goto B925 end else begin D.Step(908); goto B908 end;
  B908:
    v1 := D.Pool()+55;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 921;
    D.Enter(3,D.Frame^);
    Exit;
  B921:
    D.Release(1);
    PC := 924;
    D.Enter(12,D.Frame^);
    Exit;
  B924:
    D.ReturnFrame();
    Exit;
  B925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 932;
    D.Invoke(D.Target(5),30);
    Exit;
  B932:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(955); goto B955 end else begin D.Step(938); goto B938 end;
  B938:
    v1 := D.Pool()+61;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(20);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 951;
    D.Enter(3,D.Frame^);
    Exit;
  B951:
    D.Release(1);
    PC := 954;
    D.Enter(12,D.Frame^);
    Exit;
  B954:
    D.ReturnFrame();
    Exit;
  B955:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(970); goto B970 end end else begin D.Step(963); goto B963 end;
  B963:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(970); goto B970 end;
  B970:
    v1 := D.Argument();
    if v1=0 then begin D.Step(978); goto B978 end else begin D.Step(972); goto B972 end;
  B972:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(978); goto B978 end;
  B978:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 10);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(991); goto B991 end end else begin D.Step(984); goto B984 end;
  B984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(991); goto B991 end;
  B991:
    v1 := D.Argument();
    if v1=0 then begin D.Step(999); goto B999 end else begin D.Step(993); goto B993 end;
  B993:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(999); goto B999 end;
  B999:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 1005;
    D.Invoke(D.Target(5),16);
    Exit;
  B1005:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1028); goto B1028 end else begin D.Step(1011); goto B1011 end;
  B1011:
    v1 := D.Pool()+67;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(18);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1024;
    D.Enter(3,D.Frame^);
    Exit;
  B1024:
    D.Release(1);
    begin D.Step(1030); goto B1030 end;
  B1028:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1030;
    D.Enter(7,D.Frame^);
    Exit;
  B1030:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1032;
    D.Enter(6,D.Frame^);
    Exit;
  B1032:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1033, B1052, B1060, B1073, B1076, B1083, B1089, B1102, B1106, B1107, B1109, B1115, B1119, B1125, B1138, B1140, B1142, B1147, B1148;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1033: goto B1033;
      1052: goto B1052;
      1060: goto B1060;
      1073: goto B1073;
      1076: goto B1076;
      1083: goto B1083;
      1089: goto B1089;
      1102: goto B1102;
      1106: goto B1106;
      1107: goto B1107;
      1109: goto B1109;
      1115: goto B1115;
      1119: goto B1119;
      1125: goto B1125;
      1138: goto B1138;
      1140: goto B1140;
      1142: goto B1142;
      1147: goto B1147;
      1148: goto B1148;
    else D.Trap('invalid continuation') end;
  B1033:
    D.Reserve(1);
    D.Words[D.Check(D.Frame^+4)] := 2147483520;
    v1 := D.Check(D.Frame^+4);
    D.Store(v1);
    v2 := D.Pool()+2;
    v3 := D.Pool()+72;
    D.ResultWord(v2);
    D.ResultWord(8);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 1052;
    D.Invoke(D.Target(5),2);
    Exit;
  B1052:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1076); goto B1076 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Pool()+73;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1073;
    D.Enter(3,D.Frame^);
    Exit;
  B1073:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  B1076:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(48);
    PC := 1083;
    D.Invoke(D.Target(5),31);
    Exit;
  B1083:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1107); goto B1107 end else begin D.Step(1089); goto B1089 end;
  B1089:
    v1 := D.Pool()+79;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(22);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1102;
    D.Enter(3,D.Frame^);
    Exit;
  B1102:
    D.Release(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1106;
    D.Enter(6,D.Frame^);
    Exit;
  B1106:
    D.ReturnFrame();
    Exit;
  B1107:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1109;
    D.Enter(9,D.Frame^);
    Exit;
  B1109:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    PC := 1115;
    D.Invoke(D.Target(5),17);
    Exit;
  B1115:
    v1 := D.Argument();
    D.RestoreValues(v1);
    PC := 1119;
    D.Invoke(D.Target(5),20);
    Exit;
  B1119:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1140); goto B1140 end else begin D.Step(1125); goto B1125 end;
  B1125:
    v1 := D.Pool()+85;
    v2 := D.Reserve(0);
    v3 := D.Pool()+2;
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1138;
    D.Enter(3,D.Frame^);
    Exit;
  B1138:
    D.Release(1);
    begin D.Step(1140); goto B1140 end;
  B1140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1142;
    D.Enter(6,D.Frame^);
    Exit;
  B1142:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1148); goto B1148 end else begin D.Step(1147); goto B1147 end;
  B1147:
    PC := 1148;
    D.Enter(5,D.Frame^);
    Exit;
  B1148:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1149, B1166, B1176, B1181, B1187, B1191, B1193, B1197, B1199, B1205, B1206, B1212, B1224, B1232, B1243, B1249, B1260, B1266, B1277, B1315, B1319, B1325, B1333, B1338, B1349, B1354, B1375;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1149: goto B1149;
      1166: goto B1166;
      1176: goto B1176;
      1181: goto B1181;
      1187: goto B1187;
      1191: goto B1191;
      1193: goto B1193;
      1197: goto B1197;
      1199: goto B1199;
      1205: goto B1205;
      1206: goto B1206;
      1212: goto B1212;
      1224: goto B1224;
      1232: goto B1232;
      1243: goto B1243;
      1249: goto B1249;
      1260: goto B1260;
      1266: goto B1266;
      1277: goto B1277;
      1315: goto B1315;
      1319: goto B1319;
      1325: goto B1325;
      1333: goto B1333;
      1338: goto B1338;
      1349: goto B1349;
      1354: goto B1354;
      1375: goto B1375;
    else D.Trap('invalid continuation') end;
  B1149:
    D.Reserve(6);
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v1 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Reserve(2);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.ResultWord(19);
    D.ResultWord(15);
    PC := 1166;
    D.Invoke(D.Target(2),8);
    Exit;
  B1166:
    v1 := D.Pool()+92;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1176;
    D.Invoke(D.Target(2),5);
    Exit;
  B1176:
    v1 := D.Check(D.Frame^+7);
    D.ResultWord(v1);
    PC := 1181;
    D.Invoke(D.Target(3),1);
    Exit;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(32 < v1);
    if v2=0 then begin D.ResultWord(0); begin D.Step(1191); goto B1191 end end else begin D.Step(1187); goto B1187 end;
  B1187:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 < 127);
    D.ResultWord(v2);
    begin D.Step(1191); goto B1191 end;
  B1191:
    v1 := D.Argument();
    if v1<>0 then begin D.ResultWord(1); begin D.Step(1197); goto B1197 end end else begin D.Step(1193); goto B1193 end;
  B1193:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 27);
    D.ResultWord(v2);
    begin D.Step(1197); goto B1197 end;
  B1197:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1176); goto B1176 end else begin D.Step(1199); goto B1199 end;
  B1199:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(1206); goto B1206 end else begin D.Step(1205); goto B1205 end;
  B1205:
    D.ReturnFrame();
    Exit;
  B1206:
    D.ResultWord(19);
    D.ResultWord(15);
    PC := 1212;
    D.Invoke(D.Target(2),8);
    Exit;
  B1212:
    v1 := D.Pool()+93;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1224;
    D.Invoke(D.Target(2),5);
    Exit;
  B1224:
    D.Release(1);
    D.ResultWord(20);
    D.ResultWord(6);
    PC := 1232;
    D.Invoke(D.Target(2),8);
    Exit;
  B1232:
    v1 := D.Pool()+94;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1243;
    D.Invoke(D.Target(2),5);
    Exit;
  B1243:
    D.ResultWord(21);
    D.ResultWord(6);
    PC := 1249;
    D.Invoke(D.Target(2),8);
    Exit;
  B1249:
    v1 := D.Pool()+108;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1260;
    D.Invoke(D.Target(2),5);
    Exit;
  B1260:
    D.ResultWord(22);
    D.ResultWord(6);
    PC := 1266;
    D.Invoke(D.Target(2),8);
    Exit;
  B1266:
    v1 := D.Pool()+122;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(55);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1277;
    D.Invoke(D.Target(2),5);
    Exit;
  B1277:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Pool()+136;
    D.ForwardWords(v1,v2,2);
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.Bytes[D.ByteIndex(v3,0)] := Byte(v4);
    v5 := D.Reserve(5);
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+1)] := v6;
    D.Words[D.Check(Int64(v5)+0)] := 7;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v5)+3)] := v7;
    D.Words[D.Check(Int64(v5)+2)] := 255;
    D.Words[D.Check(Int64(v5)+4)] := 21;
    v8 := -(1);
    D.ResultWord(8);
    D.ResultWord(58);
    D.ResultWord(2147483520);
    D.ResultWord(2147483520);
    D.ResultWord(v8);
    PC := 1315;
    D.Invoke(D.Target(6),2);
    Exit;
  B1315:
    D.Release(5);
    D.Words[D.Check(D.Frame^+4)] := 0;
    begin D.Step(1319); goto B1319 end;
  B1319:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 255);
    if v2=0 then begin D.Step(1338); goto B1338 end else begin D.Step(1325); goto B1325 end;
  B1325:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(1338); goto B1338 end else begin D.Step(1333); goto B1333 end;
  B1333:
    v1 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1319); goto B1319 end;
  B1338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Check(D.Frame^+6);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1349;
    D.Invoke(D.Target(1),13);
    Exit;
  B1349:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1375); goto B1375 end else begin D.Step(1354); goto B1354 end;
  B1354:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>65535) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+4);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v7)],1);
    begin D.Step(1349); goto B1349 end;
  B1375:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1376, B1381, B1394, B1405, B1416, B1427, B1441, B1457, B1473, B1489, B1505, B1521, B1537, B1553, B1569, B1585, B1601, B1617, B1630, B1641, B1652, B1663, B1674, B1685, B1696, B1707, B1708;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1376: goto B1376;
      1381: goto B1381;
      1394: goto B1394;
      1405: goto B1405;
      1416: goto B1416;
      1427: goto B1427;
      1441: goto B1441;
      1457: goto B1457;
      1473: goto B1473;
      1489: goto B1489;
      1505: goto B1505;
      1521: goto B1521;
      1537: goto B1537;
      1553: goto B1553;
      1569: goto B1569;
      1585: goto B1585;
      1601: goto B1601;
      1617: goto B1617;
      1630: goto B1630;
      1641: goto B1641;
      1652: goto B1652;
      1663: goto B1663;
      1674: goto B1674;
      1685: goto B1685;
      1696: goto B1696;
      1707: goto B1707;
      1708: goto B1708;
    else D.Trap('invalid continuation') end;
  B1376:
    D.Reserve(1);
    PC := 1381;
    D.Invoke(D.Target(2),9);
    Exit;
  B1381:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+138;
    v3 := -(1);
    D.ResultWord(v2);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1394;
    D.Invoke(D.Target(2),5);
    Exit;
  B1394:
    v1 := D.Pool()+145;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1405;
    D.Invoke(D.Target(2),5);
    Exit;
  B1405:
    v1 := D.Pool()+152;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1416;
    D.Invoke(D.Target(2),5);
    Exit;
  B1416:
    v1 := D.Pool()+159;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1427;
    D.Invoke(D.Target(2),5);
    Exit;
  B1427:
    v1 := D.Pool()+166;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1441;
    D.Invoke(D.Target(2),5);
    Exit;
  B1441:
    D.Release(1);
    v1 := D.Pool()+173;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1457;
    D.Invoke(D.Target(2),5);
    Exit;
  B1457:
    D.Release(1);
    v1 := D.Pool()+180;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1473;
    D.Invoke(D.Target(2),5);
    Exit;
  B1473:
    D.Release(1);
    v1 := D.Pool()+187;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1489;
    D.Invoke(D.Target(2),5);
    Exit;
  B1489:
    D.Release(1);
    v1 := D.Pool()+194;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1505;
    D.Invoke(D.Target(2),5);
    Exit;
  B1505:
    D.Release(1);
    v1 := D.Pool()+201;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1521;
    D.Invoke(D.Target(2),5);
    Exit;
  B1521:
    D.Release(1);
    v1 := D.Pool()+208;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1537;
    D.Invoke(D.Target(2),5);
    Exit;
  B1537:
    D.Release(1);
    v1 := D.Pool()+215;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1553;
    D.Invoke(D.Target(2),5);
    Exit;
  B1553:
    D.Release(1);
    v1 := D.Pool()+222;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1569;
    D.Invoke(D.Target(2),5);
    Exit;
  B1569:
    D.Release(1);
    v1 := D.Pool()+229;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1585;
    D.Invoke(D.Target(2),5);
    Exit;
  B1585:
    D.Release(1);
    v1 := D.Pool()+236;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1601;
    D.Invoke(D.Target(2),5);
    Exit;
  B1601:
    D.Release(1);
    v1 := D.Pool()+243;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+11)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1617;
    D.Invoke(D.Target(2),5);
    Exit;
  B1617:
    D.Release(1);
    v1 := D.Pool()+250;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1630;
    D.Invoke(D.Target(2),5);
    Exit;
  B1630:
    v1 := D.Pool()+257;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1641;
    D.Invoke(D.Target(2),5);
    Exit;
  B1641:
    v1 := D.Pool()+264;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1652;
    D.Invoke(D.Target(2),5);
    Exit;
  B1652:
    v1 := D.Pool()+271;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1663;
    D.Invoke(D.Target(2),5);
    Exit;
  B1663:
    v1 := D.Pool()+278;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1674;
    D.Invoke(D.Target(2),5);
    Exit;
  B1674:
    v1 := D.Pool()+285;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1685;
    D.Invoke(D.Target(2),5);
    Exit;
  B1685:
    v1 := D.Pool()+292;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(26);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1696;
    D.Invoke(D.Target(2),5);
    Exit;
  B1696:
    v1 := D.Pool()+299;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(24);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1707;
    D.Invoke(D.Target(2),5);
    Exit;
  B1707:
    PC := 1708;
    D.Enter(4,D.Frame^);
    Exit;
  B1708:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1709, B1717, B1722, B1723, B1731, B1737, B1743, B1749, B1755, B1761, B1762, B1767, B1768, B1775, B1785, B1786, B1791, B1796, B1802;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1709: goto B1709;
      1717: goto B1717;
      1722: goto B1722;
      1723: goto B1723;
      1731: goto B1731;
      1737: goto B1737;
      1743: goto B1743;
      1749: goto B1749;
      1755: goto B1755;
      1761: goto B1761;
      1762: goto B1762;
      1767: goto B1767;
      1768: goto B1768;
      1775: goto B1775;
      1785: goto B1785;
      1786: goto B1786;
      1791: goto B1791;
      1796: goto B1796;
      1802: goto B1802;
    else D.Trap('invalid continuation') end;
  B1709:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(3) + (v1));
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 1717;
    D.Invoke(D.Target(2),8);
    Exit;
  B1717:
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 1722;
    D.Invoke(D.Target(3),1);
    Exit;
  B1722:
    PC := 1723;
    D.Enter(4,D.Frame^);
    Exit;
  B1723:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(3) + (v1));
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 1731;
    D.Invoke(D.Target(2),8);
    Exit;
  B1731:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 128);
    if v2=0 then begin D.Step(1743); goto B1743 end else begin D.Step(1737); goto B1737 end;
  B1737:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Global(5)] := v2;
    begin D.Step(1786); goto B1786 end;
  B1743:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 129);
    if v2=0 then begin D.Step(1755); goto B1755 end else begin D.Step(1749); goto B1749 end;
  B1749:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Global(5)] := v2;
    begin D.Step(1786); goto B1786 end;
  B1755:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 27);
    if v2=0 then begin D.Step(1762); goto B1762 end else begin D.Step(1761); goto B1761 end;
  B1761:
    D.ReturnFrame();
    Exit;
  B1762:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(1768); goto B1768 end else begin D.Step(1767); goto B1767 end;
  B1767:
    D.ReturnFrame();
    Exit;
  B1768:
    v1 := D.Words[D.Global(5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(8190) shr (v1 and 31)));
    if v2=0 then begin D.Step(1786); goto B1786 end else begin D.Step(1775); goto B1775 end;
  B1775:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (48));
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(1786); goto B1786 end else begin D.Step(1785); goto B1785 end;
  B1785:
    D.ReturnFrame();
    Exit;
  B1786:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1796); goto B1796 end else begin D.Step(1791); goto B1791 end;
  B1791:
    D.Words[D.Global(5)] := 16;
    begin D.Step(1709); goto B1709 end;
  B1796:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 > 16);
    if v2=0 then begin D.Step(1709); goto B1709 end else begin D.Step(1802); goto B1802 end;
  B1802:
    D.Words[D.Global(5)] := 0;
    begin D.Step(1709); goto B1709 end;
  end;
  procedure Routine18;
  label B1806, B1820, B1830, B1832, B1844, B1854, B1862, B1868, B1872, B1880, B1892, B1902, B1914, B1921, B1926, B1934, B1944, B1954, B1957, B1962, B1967, B1972, B1977, B1982, B1987, B1998, B2009, B2020, B2025, B2030, B2035, B2039, B2045, B2052, B2054, B2060, B2066, B2073, B2075, B2081, B2089, B2101;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1806: goto B1806;
      1820: goto B1820;
      1830: goto B1830;
      1832: goto B1832;
      1844: goto B1844;
      1854: goto B1854;
      1862: goto B1862;
      1868: goto B1868;
      1872: goto B1872;
      1880: goto B1880;
      1892: goto B1892;
      1902: goto B1902;
      1914: goto B1914;
      1921: goto B1921;
      1926: goto B1926;
      1934: goto B1934;
      1944: goto B1944;
      1954: goto B1954;
      1957: goto B1957;
      1962: goto B1962;
      1967: goto B1967;
      1972: goto B1972;
      1977: goto B1977;
      1982: goto B1982;
      1987: goto B1987;
      1998: goto B1998;
      2009: goto B2009;
      2020: goto B2020;
      2025: goto B2025;
      2030: goto B2030;
      2035: goto B2035;
      2039: goto B2039;
      2045: goto B2045;
      2052: goto B2052;
      2054: goto B2054;
      2060: goto B2060;
      2066: goto B2066;
      2073: goto B2073;
      2075: goto B2075;
      2081: goto B2081;
      2089: goto B2089;
      2101: goto B2101;
    else D.Trap('invalid continuation') end;
  B1806:
    D.Reserve(4);
    v1 := D.Pool()+313;
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(3) + (v2));
    D.ResultWord(v3);
    D.ResultWord(19);
    PC := 1820;
    D.Invoke(D.Target(2),8);
    Exit;
  B1820:
    v1 := D.Pool()+306;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1830;
    D.Invoke(D.Target(2),5);
    Exit;
  B1830:
    D.Words[D.Check(D.Frame^+5)] := 0;
    begin D.Step(1832); goto B1832 end;
  B1832:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) - (48));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(1023) shr (v2 and 31)));
    if v3=0 then begin D.Step(1862); goto B1862 end else begin D.Step(1844); goto B1844 end;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := Ord(v4 <= 99);
    if v5=0 then begin D.Step(1862); goto B1862 end else begin D.Step(1854); goto B1854 end;
  B1854:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) * (10));
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    D.Words[D.Check(D.Frame^+5)] := v4;
    begin D.Step(1872); goto B1872 end;
  B1862:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 136);
    if v2=0 then begin D.Step(1872); goto B1872 end else begin D.Step(1868); goto B1868 end;
  B1868:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := KronosDivide(v1,10,kdDiv);
    D.Words[D.Check(D.Frame^+5)] := v2;
    begin D.Step(1872); goto B1872 end;
  B1872:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(3) + (v1));
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 1880;
    D.Invoke(D.Target(2),8);
    Exit;
  B1880:
    v1 := D.Pool()+307;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1892;
    D.Invoke(D.Target(2),5);
    Exit;
  B1892:
    D.Release(1);
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(3) + (v1));
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 1902;
    D.Invoke(D.Target(2),8);
    Exit;
  B1902:
    v1 := D.Pool()+309;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1914;
    D.Invoke(D.Target(2),5);
    Exit;
  B1914:
    D.Release(1);
    v1 := D.Global(6);
    D.ResultWord(v1);
    PC := 1921;
    D.Invoke(D.Target(3),1);
    Exit;
  B1921:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(1832); goto B1832 end else begin D.Step(1926); goto B1926 end;
  B1926:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(3) + (v1));
    D.ResultWord(v2);
    D.ResultWord(19);
    PC := 1934;
    D.Invoke(D.Target(2),8);
    Exit;
  B1934:
    v1 := D.Pool()+310;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1944;
    D.Invoke(D.Target(2),5);
    Exit;
  B1944:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(2035); goto B2035 end else begin D.Step(1954); goto B1954 end;
  B1954:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1957:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    begin D.Step(2039); goto B2039 end;
  B1962:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+1)] := v2;
    begin D.Step(2039); goto B2039 end;
  B1967:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+5)] := v2;
    begin D.Step(2039); goto B2039 end;
  B1972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+2)] := v2;
    begin D.Step(2039); goto B2039 end;
  B1977:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    begin D.Step(2039); goto B2039 end;
  B1982:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+4)] := v2;
    begin D.Step(2039); goto B2039 end;
  B1987:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(Int64(v1)+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(2039); goto B2039 end;
  B1998:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(Int64(v1)+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(2039); goto B2039 end;
  B2009:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := Ord(v2 <> 0);
    D.Words[D.Check(Int64(v1)+8)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 <> 0);
    D.Words[D.Check(D.Frame^+5)] := v5;
    begin D.Step(2039); goto B2039 end;
  B2020:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+9)] := v2;
    begin D.Step(2039); goto B2039 end;
  B2025:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+10)] := v2;
    begin D.Step(2039); goto B2039 end;
  B2030:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    begin D.Step(2039); goto B2039 end;
  B2035:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B2039:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 < 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2052); goto B2052 end end else begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(2052); goto B2052 end;
  B2052:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2060); goto B2060 end else begin D.Step(2054); goto B2054 end;
  B2054:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := D.Words[D.Check(Int64(v2)+2)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    begin D.Step(2060); goto B2060 end;
  B2060:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 10);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(2073); goto B2073 end end else begin D.Step(2066); goto B2066 end;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.ExternalWord(D.Target(2),5);
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := Ord(v2 > v4);
    D.ResultWord(v5);
    begin D.Step(2073); goto B2073 end;
  B2073:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2081); goto B2081 end else begin D.Step(2075); goto B2075 end;
  B2075:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(2),5);
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(2081); goto B2081 end;
  B2081:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(3) + (v1));
    D.ResultWord(v2);
    D.ResultWord(16);
    PC := 2089;
    D.Invoke(D.Target(2),8);
    Exit;
  B2089:
    v1 := D.Pool()+312;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(3);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2101;
    D.Invoke(D.Target(2),5);
    Exit;
  B2101:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2104, B2106, B2108, B2114, B2116, B2118, B2119, B2126, B2128, B2130, B2137, B2142, B2143, B2145, B2150, B2151, B2153, B2155, B2160, B2161, B2163, B2168, B2169, B2171, B2177, B2178, B2180;
  var v1, v2: LongInt;
  begin
    case PC of
      2104: goto B2104;
      2106: goto B2106;
      2108: goto B2108;
      2114: goto B2114;
      2116: goto B2116;
      2118: goto B2118;
      2119: goto B2119;
      2126: goto B2126;
      2128: goto B2128;
      2130: goto B2130;
      2137: goto B2137;
      2142: goto B2142;
      2143: goto B2143;
      2145: goto B2145;
      2150: goto B2150;
      2151: goto B2151;
      2153: goto B2153;
      2155: goto B2155;
      2160: goto B2160;
      2161: goto B2161;
      2163: goto B2163;
      2168: goto B2168;
      2169: goto B2169;
      2171: goto B2171;
      2177: goto B2177;
      2178: goto B2178;
      2180: goto B2180;
    else D.Trap('invalid continuation') end;
  B2104:
    PC := 2106;
    D.Enter(16,D.Frame^);
    Exit;
  B2106:
    PC := 2108;
    D.Enter(17,D.Frame^);
    Exit;
  B2108:
    v1 := D.Words[D.Global(6)];
    v2 := Ord(v1 = 27);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(2116); goto B2116 end end else begin D.Step(2114); goto B2114 end;
  B2114:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    D.ResultWord(v2);
    begin D.Step(2116); goto B2116 end;
  B2116:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2119); goto B2119 end else begin D.Step(2118); goto B2118 end;
  B2118:
    D.ReturnFrame();
    Exit;
  B2119:
    v1 := D.Words[D.Global(5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(8190) shr (v1 and 31)));
    if v2=0 then begin D.Step(2130); goto B2130 end else begin D.Step(2126); goto B2126 end;
  B2126:
    PC := 2128;
    D.Enter(18,D.Frame^);
    Exit;
  B2128:
    begin D.Step(2106); goto B2106 end;
  B2130:
    v1 := D.Words[D.Global(5)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(57344) shr (v1 and 31)));
    if v2=0 then begin D.Step(2171); goto B2171 end else begin D.Step(2137); goto B2137 end;
  B2137:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 13);
    if v2=0 then begin D.Step(2145); goto B2145 end else begin D.Step(2142); goto B2142 end;
  B2142:
    PC := 2143;
    D.Enter(14,D.Frame^);
    Exit;
  B2143:
    begin D.Step(2163); goto B2163 end;
  B2145:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 14);
    if v2=0 then begin D.Step(2155); goto B2155 end else begin D.Step(2150); goto B2150 end;
  B2150:
    PC := 2151;
    D.Enter(13,D.Frame^);
    Exit;
  B2151:
    PC := 2153;
    D.Enter(16,D.Frame^);
    Exit;
  B2153:
    begin D.Step(2163); goto B2163 end;
  B2155:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 15);
    if v2=0 then begin D.Step(2163); goto B2163 end else begin D.Step(2160); goto B2160 end;
  B2160:
    PC := 2161;
    D.Enter(12,D.Frame^);
    Exit;
  B2161:
    PC := 2163;
    D.Enter(16,D.Frame^);
    Exit;
  B2163:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(2106); goto B2106 end else begin D.Step(2168); goto B2168 end;
  B2168:
    PC := 2169;
    D.Enter(5,D.Frame^);
    Exit;
  B2169:
    begin D.Step(2106); goto B2106 end;
  B2171:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(2106); goto B2106 end else begin D.Step(2177); goto B2177 end;
  B2177:
    PC := 2178;
    D.Enter(15,D.Frame^);
    Exit;
  B2178:
    PC := 2180;
    D.Enter(16,D.Frame^);
    Exit;
  B2180:
    begin D.Step(2106); goto B2106 end;
  end;
  procedure Routine0;
  label B2182, B2195, B2201, B2216, B2222, B2223;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2182: goto B2182;
      2195: goto B2195;
      2201: goto B2201;
      2216: goto B2216;
      2222: goto B2222;
      2223: goto B2223;
    else D.Trap('invalid continuation') end;
  B2182:
    D.Words[D.Global(4)] := 2147483520;
    v1 := D.Global(4);
    v2 := D.ExternalWord(D.Target(9),1);
    v3 := LongInt(Int64(v2) + (9));
    D.ResultWord(v1);
    D.ResultWord(v3);
    D.ResultWord(3);
    PC := 2195;
    D.Invoke(D.Target(5),62);
    Exit;
  B2195:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2222); goto B2222 end else begin D.Step(2201); goto B2201 end;
  B2201:
    v1 := D.Pool()+325;
    v2 := D.Reserve(0);
    v3 := D.ExternalWord(D.Target(9),1);
    v4 := LongInt(Int64(v3) + (9));
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 2216;
    D.Enter(3,D.Frame^);
    Exit;
  B2216:
    D.Release(1);
    v1 := D.ExternalWord(D.Target(5),4);
    D.Words[D.Global(4)] := v1;
    begin D.Step(2222); goto B2222 end;
  B2222:
    PC := 2223;
    D.Enter(13,D.Frame^);
    Exit;
  B2223:
    D.Words[D.Global(5)] := 0;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    76..86: Routine2;
    87..173: Routine3;
    174..179: Routine4;
    180..191: Routine5;
    192..219: Routine6;
    220..238: Routine8;
    239..453: Routine7;
    454..472: Routine10;
    473..602: Routine11;
    603..829: Routine9;
    830..830: Routine12;
    881..1032: Routine13;
    1033..1148: Routine14;
    1149..1375: Routine15;
    1376..1708: Routine16;
    1709..1802: Routine17;
    1806..2101: Routine18;
    2104..2180: Routine1;
    2182..2223: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
