unit ExAot313_inGen;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/inGen.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init313(var Image: TCodeModule);
procedure Run313(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init313(var Image: TCodeModule);
  const DataBytes: array[0..971] of Byte = (
    105,110,71,101,110,0,0,0,15,1,0,0,15,1,0,0,23,1,0,0,62,1,0,0,15,1,0,0,15,2,0,0,
    27,2,0,0,40,2,0,0,21,2,0,0,40,2,0,0,33,2,0,0,105,109,112,111,114,116,32,111,98,106,101,99,
    116,44,32,105,108,108,101,103,97,108,32,109,111,100,101,0,28,3,0,0,68,4,0,0,156,2,0,0,156,2,0,0,
    212,2,0,0,68,4,0,0,68,4,0,0,212,2,0,0,212,2,0,0,68,4,0,0,68,4,0,0,212,2,0,0,
    212,2,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,212,2,0,0,68,4,0,0,68,4,0,0,
    68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,
    68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,
    68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,
    68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,
    68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,
    68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,68,4,0,0,118,3,0,0,101,120,112,111,114,116,32,111,
    98,106,101,99,116,44,32,105,108,108,101,103,97,108,32,109,111,100,101,32,37,100,0,0,61,5,0,0,114,5,0,0,
    5,5,0,0,5,5,0,0,23,5,0,0,114,5,0,0,114,5,0,0,23,5,0,0,23,5,0,0,114,5,0,0,
    114,5,0,0,23,5,0,0,23,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,23,5,0,0,
    114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,
    114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,
    114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,
    114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,
    114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,
    114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,114,5,0,0,96,5,0,0,
    73,47,79,32,101,114,114,111,114,44,32,102,105,108,101,58,32,34,37,115,34,0,0,0,84,111,111,32,108,97,114,103,
    101,32,103,108,111,98,97,108,32,100,97,116,97,32,115,101,103,109,101,110,116,46,0,0,84,111,111,32,108,97,114,103,
    101,32,99,111,100,101,32,115,101,103,109,101,110,116,46,0,119,0,0,0,37,115,46,109,0,0,0,0,67,79,68,69,
    0,0,0,0,68,65,84,65,0,0,0,0,83,84,65,67,75,0,0,0,67,79,68,69,0,0,0,0,68,65,84,65,
    0,0,0,0,37,115,46,111,98,106,0,0,114,109,95,114,116,115,46,111,98,106,0,0,112,109,95,114,116,115,46,111,
    98,106,0,0,18,15,0,0,59,15,0,0,234,14,0,0,105,108,108,101,103,97,108,32,110,97,109,101,0,0,0,0,
    112,114,111,99,101,100,117,114,101,32,37,100,32,105,115,32,110,111,116,32,100,101,99,108,97,114,101,100,92,110,0,0,
    85,18,0,0,100,0,0,0,120,0,0,0,179,0,0,0,218,0,0,0,144,1,0,0,41,2,0,0,250,1,0,0,
    78,4,0,0,129,5,0,0,249,5,0,0,132,8,0,0,235,6,0,0,0,7,0,0,32,7,0,0,97,7,0,0,
    129,7,0,0,174,7,0,0,222,7,0,0,61,8,0,0,94,8,0,0,209,15,0,0,237,16,0,0,123,17,0,0,
    139,17,0,0,6,0,0,0,3,0,0,0);

  begin with Image do begin
    Name := 'inGen'; Path := Name+'.pas';
    Pool := 216; Procs := 25; Code := Procs;
    Multi := 1; Extra := 3;
    Globals := 25; SetLength(Imports,15);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 7;
    Imports[1].Target := 315;
    Imports[2].Target := 312;
    Imports[3].Target := 308;
    Imports[4].Target := 316;
    Imports[5].Target := 332;
    Imports[6].Target := 333;
    Imports[7].Target := 314;
    Imports[8].Target := 34;
    Imports[9].Target := 35;
    Imports[10].Target := 36;
    Imports[11].Target := 334;
    Imports[12].Target := 331;
    Imports[13].Target := 327;
    Imports[14].Target := 328;
  end end;

procedure Run313(var PC: Integer; const D: TDirectContext);
  procedure Routine1;
  label B100, B110, B117, B119;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      100: goto B100;
      110: goto B110;
      117: goto B117;
      119: goto B119;
    else D.Trap('invalid continuation') end;
  B100:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    D.Store(0);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(1);
    D.ResultWord(v5);
    D.ResultWord(v6);
    begin D.Step(110); goto B110 end;
  B110:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(1),10);
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 117;
    D.IndirectCall();
    Exit;
  B117:
    D.Release(1);
    begin D.Step(119); goto B119 end;
  B119:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B120, B131, B138, B145, B152, B160, B178;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      120: goto B120;
      131: goto B131;
      138: goto B138;
      145: goto B145;
      152: goto B152;
      160: goto B160;
      178: goto B178;
    else D.Trap('invalid continuation') end;
  B120:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3 <> 2147483520);
    if v4=0 then begin D.Step(178); goto B178 end else begin D.Step(131); goto B131 end;
  B131:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(178); goto B178 end else begin D.Step(138); goto B138 end;
  B138:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 <= 8);
    if v4=0 then begin D.Step(178); goto B178 end else begin D.Step(145); goto B145 end;
  B145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+12)];
    v4 := Ord(v3 < 2);
    if v4=0 then begin D.Step(178); goto B178 end else begin D.Step(152); goto B152 end;
  B152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (12));
    Inc(D.Words[D.Check(v3)],1);
    PC := 160;
    D.Invoke(D.Target(13),1);
    Exit;
  B160:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.ForwardWords(v1,v3,14);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v4)+0)] := v5;
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := -(1);
    D.Words[D.Check(Int64(v7)+11)] := v8;
    v9 := D.Words[D.Check(D.Frame^+4)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v10)+13)] := 2147483520;
    begin D.Step(178); goto B178 end;
  B178:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B179, B184, B190, B197, B202, B204, B205, B217;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      179: goto B179;
      184: goto B184;
      190: goto B190;
      197: goto B197;
      202: goto B202;
      204: goto B204;
      205: goto B205;
      217: goto B217;
    else D.Trap('invalid continuation') end;
  B179:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 10;
    begin D.Step(184); goto B184 end;
  B184:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2147483520);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(202); goto B202 end end else begin D.Step(190); goto B190 end;
  B190:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := Ord(v3 > 0);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(202); goto B202 end end else begin D.Step(197); goto B197 end;
  B197:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 <> 4);
    D.ResultWord(v4);
    begin D.Step(202); goto B202 end;
  B202:
    v1 := D.Argument();
    if v1=0 then begin D.Step(205); goto B205 end else begin D.Step(204); goto B204 end;
  B204:
    D.ReturnFrame();
    Exit;
  B205:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    D.Words[D.Check(Int64(v1)+0)] := v3;
    v4 := D.Check(D.Frame^+5);
    Dec(D.Words[D.Check(v4)],1);
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(184); goto B184 end else begin D.Step(217); goto B217 end;
  B217:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B218, B232, B236, B238, B239, B268, B271, B273, B275, B278, B279, B281, B284, B294, B301, B308, B317, B318, B324, B328, B331, B334, B338, B340, B347, B350, B353, B354, B361, B364, B367, B368, B372, B379, B382, B385, B386, B388, B391, B394, B395, B399;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17: LongInt;
  begin
    case PC of
      218: goto B218;
      232: goto B232;
      236: goto B236;
      238: goto B238;
      239: goto B239;
      268: goto B268;
      271: goto B271;
      273: goto B273;
      275: goto B275;
      278: goto B278;
      279: goto B279;
      281: goto B281;
      284: goto B284;
      294: goto B294;
      301: goto B301;
      308: goto B308;
      317: goto B317;
      318: goto B318;
      324: goto B324;
      328: goto B328;
      331: goto B331;
      334: goto B334;
      338: goto B338;
      340: goto B340;
      347: goto B347;
      350: goto B350;
      353: goto B353;
      354: goto B354;
      361: goto B361;
      364: goto B364;
      367: goto B367;
      368: goto B368;
      372: goto B372;
      379: goto B379;
      382: goto B382;
      385: goto B385;
      386: goto B386;
      388: goto B388;
      391: goto B391;
      394: goto B394;
      395: goto B395;
      399: goto B399;
    else D.Trap('invalid continuation') end;
  B218:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.Words[D.Check(D.Frame^+5)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := Ord(v3 = 2147483520);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(236); goto B236 end end else begin D.Step(232); goto B232 end;
  B232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := Ord(v2 > 0);
    D.ResultWord(v3);
    begin D.Step(236); goto B236 end;
  B236:
    v1 := D.Argument();
    if v1=0 then begin D.Step(239); goto B239 end else begin D.Step(238); goto B238 end;
  B238:
    D.ReturnFrame();
    Exit;
  B239:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+11)] := v2;
    v3 := D.Global(4);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+10)];
    v8 := LongInt(Int64(v5) + (v7));
    Inc(D.Words[D.Check(v3)],v8);
    v9 := D.Words[D.Global(3)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v9)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    v12 := LongInt(Int64(v11) + (13));
    D.Words[D.Global(3)] := v12;
    v13 := D.Words[D.Check(D.Frame^+4)];
    v14 := LongInt(Int64(v13) + (12));
    Inc(D.Words[D.Check(v14)],1);
    v15 := D.Words[D.Check(D.Frame^+4)];
    v16 := D.Words[D.Check(Int64(v15)+1)];
    v17 := Ord((v16>=0) and (v16<=4));
    D.ResultWord(v16);
    if v17=0 then begin D.Step(395); goto B395 end else begin D.Step(268); goto B268 end;
  B268:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B271:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 273;
    D.Enter(3,D.Frame^);
    Exit;
  B273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 275;
    D.Enter(2,D.Frame^);
    Exit;
  B275:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 278;
    D.Enter(4,D.Frame^);
    Exit;
  B278:
    D.ReturnFrame();
    Exit;
  B279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 281;
    D.Enter(3,D.Frame^);
    Exit;
  B281:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 284;
    D.Enter(4,D.Frame^);
    Exit;
  B284:
    D.Words[D.Check(D.Frame^+6)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(399); goto B399 end else begin D.Step(294); goto B294 end;
  B294:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := LongInt(Int64(v5) + (v3));
    D.ResultWord(v6);
    PC := 301;
    D.Enter(3,D.Frame^);
    Exit;
  B301:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    D.ResultWord(v6);
    PC := 308;
    D.Enter(4,D.Frame^);
    Exit;
  B308:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(294); goto B294 end else begin D.Step(317); goto B317 end;
  B317:
    D.ReturnFrame();
    Exit;
  B318:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.ResultWord(0); begin D.Step(328); goto B328 end end else begin D.Step(324); goto B324 end;
  B324:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 2147483520);
    D.ResultWord(v3);
    begin D.Step(328); goto B328 end;
  B328:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(334); goto B334 end else begin D.Step(331); goto B331 end;
  B331:
    D.Trap('TRAP 72');
    Exit;
  B334:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 338;
    D.Enter(3,D.Frame^);
    Exit;
  B338:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 340;
    D.Enter(3,D.Frame^);
    Exit;
  B340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(354); goto B354 end else begin D.Step(347); goto B347 end;
  B347:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 350;
    D.Enter(4,D.Frame^);
    Exit;
  B350:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 353;
    D.Enter(4,D.Frame^);
    Exit;
  B353:
    D.ReturnFrame();
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(368); goto B368 end else begin D.Step(361); goto B361 end;
  B361:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 364;
    D.Enter(4,D.Frame^);
    Exit;
  B364:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 367;
    D.Enter(4,D.Frame^);
    Exit;
  B367:
    D.ReturnFrame();
    Exit;
  B368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    PC := 372;
    D.Enter(2,D.Frame^);
    Exit;
  B372:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := Ord(v3 <= 0);
    if v4=0 then begin D.Step(386); goto B386 end else begin D.Step(379); goto B379 end;
  B379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 382;
    D.Enter(4,D.Frame^);
    Exit;
  B382:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 385;
    D.Enter(4,D.Frame^);
    Exit;
  B385:
    D.ReturnFrame();
    Exit;
  B386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 388;
    D.Enter(2,D.Frame^);
    Exit;
  B388:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    PC := 391;
    D.Enter(4,D.Frame^);
    Exit;
  B391:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 394;
    D.Enter(4,D.Frame^);
    Exit;
  B394:
    D.ReturnFrame();
    Exit;
  B395:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B399:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B400, B415, B427, B432, B438, B452, B455, B459, B466, B469, B474, B484, B496, B501, B505;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      400: goto B400;
      415: goto B415;
      427: goto B427;
      432: goto B432;
      438: goto B438;
      452: goto B452;
      455: goto B455;
      459: goto B459;
      466: goto B466;
      469: goto B469;
      474: goto B474;
      484: goto B484;
      496: goto B496;
      501: goto B501;
      505: goto B505;
    else D.Trap('invalid continuation') end;
  B400:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v2 := D.ExternalWord(D.Target(10),4);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := D.ExternalWord(D.Target(11),8);
    D.Words[D.Check(D.Frame^+10)] := v3;
    begin D.Step(415); goto B415 end;
  B415:
    D.Words[D.Check(D.Frame^+5)] := 0;
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.ExternalAddress(D.Target(10),4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.ExternalAddress(D.Target(11),8)] := v3;
    begin D.Step(427); goto B427 end;
  B427:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(501); goto B501 end else begin D.Step(432); goto B432 end;
  B432:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := Ord(v2 <> 2147483520);
    if v3=0 then begin D.Step(455); goto B455 end else begin D.Step(438); goto B438 end;
  B438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    v3 := D.Words[D.Check(Int64(v2)+11)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+11)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    v8 := LongInt(Int64(v5) + (v7));
    v9 := D.Words[D.Check(D.Frame^+6)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    v11 := LongInt(Int64(v8) + (v10));
    v12 := Ord(v3 <> v11);
    if v12=0 then begin D.Step(455); goto B455 end else begin D.Step(452); goto B452 end;
  B452:
    D.Trap('TRAP 72');
    Exit;
  B455:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 459;
    D.Invoke(D.Target(13),4);
    Exit;
  B459:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Argument();
    v4 := LongInt(Int64(v3) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v4;
    if v4=0 then begin D.Step(496); goto B496 end else begin D.Step(466); goto B466 end;
  B466:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(469); goto B469 end;
  B469:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(484); goto B484 end else begin D.Step(474); goto B474 end;
  B474:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (11));
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    begin D.Step(469); goto B469 end;
  B484:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Global(4);
    v3 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v2)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := LongInt(Int64(v4) + (10));
    v6 := D.Words[D.Check(D.Frame^+8)];
    Inc(D.Words[D.Check(v5)],v6);
    begin D.Step(496); goto B496 end;
  B496:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    begin D.Step(427); goto B427 end;
  B501:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(415); goto B415 end else begin D.Step(505); goto B505 end;
  B505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B506, B524, B527, B533, B539, B545, B551, B552;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      506: goto B506;
      524: goto B524;
      527: goto B527;
      533: goto B533;
      539: goto B539;
      545: goto B545;
      551: goto B551;
      552: goto B552;
    else D.Trap('invalid continuation') end;
  B506:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+7;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (5));
    v6 := Ord((v5>=0) and (v5<=5));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(551); goto B551 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B527:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B533:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B539:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B545:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v1)+3)] := v4;
    D.ReturnFrame();
    Exit;
  B551:
    v1 := D.Argument();
    begin D.Step(552); goto B552 end;
  B552:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B553, B565, B570, B579, B582, B590, B601, B603, B606, B619, B631, B633, B636, B653, B654, B665, B668, B677, B680, B685, B704, B710, B723, B724, B733, B736, B741, B763, B769, B781, B795, B796, B805, B808, B813, B843, B848, B873, B876, B882, B885, B886, B895, B898, B903, B909, B917, B931, B945, B952, B983, B996, B1010, B1014, B1023, B1028, B1035, B1040, B1042, B1058, B1091, B1092, B1101;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      553: goto B553;
      565: goto B565;
      570: goto B570;
      579: goto B579;
      582: goto B582;
      590: goto B590;
      601: goto B601;
      603: goto B603;
      606: goto B606;
      619: goto B619;
      631: goto B631;
      633: goto B633;
      636: goto B636;
      653: goto B653;
      654: goto B654;
      665: goto B665;
      668: goto B668;
      677: goto B677;
      680: goto B680;
      685: goto B685;
      704: goto B704;
      710: goto B710;
      723: goto B723;
      724: goto B724;
      733: goto B733;
      736: goto B736;
      741: goto B741;
      763: goto B763;
      769: goto B769;
      781: goto B781;
      795: goto B795;
      796: goto B796;
      805: goto B805;
      808: goto B808;
      813: goto B813;
      843: goto B843;
      848: goto B848;
      873: goto B873;
      876: goto B876;
      882: goto B882;
      885: goto B885;
      886: goto B886;
      895: goto B895;
      898: goto B898;
      903: goto B903;
      909: goto B909;
      917: goto B917;
      931: goto B931;
      945: goto B945;
      952: goto B952;
      983: goto B983;
      996: goto B996;
      1010: goto B1010;
      1014: goto B1014;
      1023: goto B1023;
      1028: goto B1028;
      1035: goto B1035;
      1040: goto B1040;
      1042: goto B1042;
      1058: goto B1058;
      1091: goto B1091;
      1092: goto B1092;
      1101: goto B1101;
    else D.Trap('invalid continuation') end;
  B553:
    D.SaveValues();
    D.Reserve(5);
    v1 := D.Pool()+20;
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(654); goto B654 end else begin D.Step(565); goto B565 end;
  B565:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(654); goto B654 end else begin D.Step(570); goto B570 end;
  B570:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 < 4);
    if v4=0 then begin D.Step(582); goto B582 end else begin D.Step(579); goto B579 end;
  B579:
    D.Trap('TRAP 72');
    Exit;
  B582:
    v1 := D.ExternalWord(D.Target(11),2);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 590;
    D.Invoke(D.Target(6),1);
    Exit;
  B590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (4));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.ExternalWord(D.Target(11),2);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v4);
    PC := 601;
    D.Invoke(D.Target(11),4);
    Exit;
  B601:
    v1 := D.Argument();
    if v1=0 then begin D.Step(606); goto B606 end else begin D.Step(603); goto B603 end;
  B603:
    D.Trap('TRAP 72');
    Exit;
  B606:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(11),2);
    v4 := D.Words[D.Check(Int64(v3)+1)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(v4);
    PC := 619;
    D.Invoke(D.Target(6),2);
    Exit;
  B619:
    v1 := D.ExternalWord(D.Target(11),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.ExternalWord(D.Target(11),2);
    v4 := D.Words[D.Check(Int64(v3)+3)];
    D.ResultWord(v4);
    PC := 631;
    D.Invoke(D.Target(11),5);
    Exit;
  B631:
    v1 := D.Argument();
    if v1=0 then begin D.Step(636); goto B636 end else begin D.Step(633); goto B633 end;
  B633:
    D.Trap('TRAP 72');
    Exit;
  B636:
    D.Words[D.Check(D.Frame^+11)] := 12;
    v1 := D.ExternalWord(D.Target(11),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+11)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v7);
    PC := 653;
    D.Invoke(D.Target(6),2);
    Exit;
  B653:
    D.ReturnFrame();
    Exit;
  B654:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1091); goto B1091 end else begin D.Step(665); goto B665 end;
  B665:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 4);
    if v4=0 then begin D.Step(680); goto B680 end else begin D.Step(677); goto B677 end;
  B677:
    D.Trap('TRAP 72');
    Exit;
  B680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 685;
    D.Invoke(D.Target(11),1);
    Exit;
  B685:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(11),9);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(11),10);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := LongInt(Cardinal(v6) shl (2 and 31));
    v9 := LongInt(Int64(v4) + (v8));
    v10 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(4);
    PC := 704;
    D.Invoke(D.Target(6),1);
    Exit;
  B704:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1101); goto B1101 end else begin D.Step(710); goto B710 end;
  B710:
    v1 := D.ExternalWord(D.Target(11),9);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(11),10);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := LongInt(Cardinal(v3) shl (2 and 31));
    v6 := LongInt(Int64(v1) + (v5));
    D.ResultWord(v6);
    PC := 723;
    D.Enter(7,D.Frame^);
    Exit;
  B723:
    D.ReturnFrame();
    Exit;
  B724:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 10);
    if v4=0 then begin D.Step(736); goto B736 end else begin D.Step(733); goto B733 end;
  B733:
    D.Trap('TRAP 72');
    Exit;
  B736:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 741;
    D.Invoke(D.Target(11),6);
    Exit;
  B741:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(11),19);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(11),20);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v4)+Int64(v6)*10);
    v9 := D.Words[D.Check(D.Frame^+5)];
    v10 := D.Words[D.Check(D.Frame^+4)];
    v11 := LongInt(Int64(v10) + (4));
    v12 := SarLongInt(v11,2 and 31);
    D.ResultWord(v8);
    D.ResultWord(v9);
    D.ResultWord(v12);
    PC := 763;
    D.Invoke(D.Target(6),1);
    Exit;
  B763:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1101); goto B1101 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.ExternalWord(D.Target(11),19);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(11),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    D.ResultWord(v5);
    PC := 781;
    D.Enter(7,D.Frame^);
    Exit;
  B781:
    v1 := D.ExternalWord(D.Target(11),19);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(11),20);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*10);
    v6 := LongInt(Int64(v5) + (4));
    D.ResultWord(v6);
    PC := 795;
    D.Enter(7,D.Frame^);
    Exit;
  B795:
    D.ReturnFrame();
    Exit;
  B796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 7);
    if v4=0 then begin D.Step(808); goto B808 end else begin D.Step(805); goto B805 end;
  B805:
    D.Trap('TRAP 72');
    Exit;
  B808:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 813;
    D.Invoke(D.Target(11),2);
    Exit;
  B813:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.ExternalWord(D.Target(11),13);
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+7)];
    v7 := D.ExternalWord(D.Target(11),14);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v4)+(v6))] := v9;
    v10 := D.ExternalWord(D.Target(11),11);
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+7)];
    v13 := D.ExternalWord(D.Target(11),12);
    if (v12<0) or (v12>v13) then D.Trap('range');
    v14 := D.Check(Int64(v10)+Int64(v12)*7);
    v15 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v14);
    D.ResultWord(v15);
    D.ResultWord(7);
    PC := 843;
    D.Invoke(D.Target(6),1);
    Exit;
  B843:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1101); goto B1101 end else begin D.Step(848); goto B848 end;
  B848:
    v1 := D.ExternalWord(D.Target(11),11);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(11),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+7)];
    D.Words[D.Check(Int64(v5)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+13)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+1)] := v9;
    v10 := D.Words[D.Check(D.Frame^+13)];
    v11 := D.Words[D.Check(Int64(v10)+5)];
    v12 := Ord(v11=0);
    if v12=0 then begin D.Step(876); goto B876 end else begin D.Step(873); goto B873 end;
  B873:
    D.Trap('TRAP 72');
    Exit;
  B876:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 0);
    if v3=0 then begin D.Step(1101); goto B1101 end else begin D.Step(882); goto B882 end;
  B882:
    D.Trap('TRAP 72');
    Exit;
  B885:
    D.ReturnFrame();
    Exit;
  B886:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (4));
    v3 := SarLongInt(v2,2 and 31);
    v4 := Ord(v3 <> 3);
    if v4=0 then begin D.Step(898); goto B898 end else begin D.Step(895); goto B895 end;
  B895:
    D.Trap('TRAP 72');
    Exit;
  B898:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(983); goto B983 end else begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(3);
    PC := 909;
    D.Invoke(D.Target(6),1);
    Exit;
  B909:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.ExternalWord(D.Target(11),23);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(952); goto B952 end else begin D.Step(917); goto B917 end;
  B917:
    v1 := D.ExternalAddress(D.Target(11),15);
    v2 := D.ExternalAddress(D.Target(11),16);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(12);
    PC := 931;
    D.Invoke(D.Target(2),10);
    Exit;
  B931:
    v1 := D.ExternalAddress(D.Target(11),17);
    v2 := D.ExternalAddress(D.Target(11),18);
    v3 := D.Words[D.Global(6)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    v5 := LongInt(Int64(v4) + (1));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 945;
    D.Invoke(D.Target(2),10);
    Exit;
  B945:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.ExternalAddress(D.Target(11),23)] := v3;
    begin D.Step(952); goto B952 end;
  B952:
    v1 := D.ExternalWord(D.Target(11),15);
    v2 := D.Words[D.Global(6)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := D.ExternalWord(D.Target(11),16);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*3);
    v6 := D.Words[D.Global(6)];
    D.ForwardWords(v5,v6,3);
    v7 := D.ExternalWord(D.Target(11),17);
    v8 := D.Words[D.Global(6)];
    v9 := D.Words[D.Check(Int64(v8)+2)];
    v10 := D.ExternalWord(D.Target(11),18);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Check(Int64(v11)+0)];
    D.Words[D.Check(Int64(v7)+(v9))] := v12;
    v13 := D.Words[D.Check(D.Frame^+7)];
    v14 := D.Words[D.Global(6)];
    v15 := D.Words[D.Check(Int64(v14)+2)];
    D.Words[D.Check(Int64(v13)+7)] := v15;
    D.ReturnFrame();
    Exit;
  B983:
    D.Words[D.Check(D.Frame^+10)] := 1;
    v1 := D.ExternalWord(D.Target(11),23);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(1023); goto B1023 end else begin D.Step(996); goto B996 end;
  B996:
    v1 := D.ExternalWord(D.Target(11),17);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.ExternalWord(D.Target(11),18);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v4 = v6);
    if v7=0 then begin D.Step(1014); goto B1014 end else begin D.Step(1010); goto B1010 end;
  B1010:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v1)+7)] := v2;
    D.ReturnFrame();
    Exit;
  B1014:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+13)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(996); goto B996 end else begin D.Step(1023); goto B1023 end;
  B1023:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1028;
    D.Invoke(D.Target(11),3);
    Exit;
  B1028:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(1042); goto B1042 end else begin D.Step(1035); goto B1035 end;
  B1035:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.SaveValues();
    PC := 1040;
    D.Invoke(D.Target(11),3);
    Exit;
  B1040:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(1042); goto B1042 end;
  B1042:
    v1 := D.ExternalWord(D.Target(11),15);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(11),16);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*3);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(3);
    PC := 1058;
    D.Invoke(D.Target(6),1);
    Exit;
  B1058:
    v1 := D.ExternalWord(D.Target(11),17);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(11),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(D.Frame^+7)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.Words[D.Check(Int64(v1)+(v3))] := v6;
    v7 := D.ExternalWord(D.Target(11),15);
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+7)];
    v10 := D.ExternalWord(D.Target(11),16);
    if (v9<0) or (v9>v10) then D.Trap('range');
    v11 := D.Check(Int64(v7)+Int64(v9)*3);
    D.Words[D.Check(D.Frame^+13)] := v11;
    v12 := -(1);
    D.Words[D.Check(Int64(v11)+1)] := v12;
    v13 := D.Words[D.Check(D.Frame^+13)];
    v14 := D.Words[D.Check(D.Frame^+7)];
    v15 := D.Words[D.Check(Int64(v14)+7)];
    D.Words[D.Check(Int64(v13)+2)] := v15;
    D.ReturnFrame();
    Exit;
  B1091:
    v1 := D.Argument();
    begin D.Step(1092); goto B1092 end;
  B1092:
    v1 := D.Pool()+13;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(27);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 1101;
    D.Enter(1,D.Frame^);
    Exit;
  B1101:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B1102, B1115, B1145, B1154, B1167, B1176, B1194, B1199, B1204, B1216, B1233, B1243, B1251, B1254, B1271, B1272, B1282, B1285, B1303, B1309, B1312, B1320, B1323, B1341, B1345, B1358, B1376, B1393, B1394, B1406;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13: LongInt;
  begin
    case PC of
      1102: goto B1102;
      1115: goto B1115;
      1145: goto B1145;
      1154: goto B1154;
      1167: goto B1167;
      1176: goto B1176;
      1194: goto B1194;
      1199: goto B1199;
      1204: goto B1204;
      1216: goto B1216;
      1233: goto B1233;
      1243: goto B1243;
      1251: goto B1251;
      1254: goto B1254;
      1271: goto B1271;
      1272: goto B1272;
      1282: goto B1282;
      1285: goto B1285;
      1303: goto B1303;
      1309: goto B1309;
      1312: goto B1312;
      1320: goto B1320;
      1323: goto B1323;
      1341: goto B1341;
      1345: goto B1345;
      1358: goto B1358;
      1376: goto B1376;
      1393: goto B1393;
      1394: goto B1394;
      1406: goto B1406;
    else D.Trap('invalid continuation') end;
  B1102:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+94;
    D.Words[D.Check(D.Frame^+11)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(1272); goto B1272 end else begin D.Step(1115); goto B1115 end;
  B1115:
    v1 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Check(D.Frame^+10)] := v1;
    v2 := D.ExternalWord(D.Target(11),8);
    D.Words[D.Check(Int64(v1)+1)] := v2;
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.Words[D.Check(Int64(v3)+2)] := 0;
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.ExternalWord(D.Target(11),5);
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.Words[D.Check(D.Frame^+10)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := D.Words[D.Check(D.Frame^+10)];
    v9 := D.Words[D.Check(Int64(v8)+3)];
    v10 := LongInt(Int64(v9) * (12));
    v11 := LongInt(Int64(v7) + (v10));
    v12 := D.Check(Int64(v11)+16);
    D.Words[D.Check(D.Frame^+8)] := v12;
    v13 := D.Words[D.Global(5)];
    if v13=0 then begin D.Step(1154); goto B1154 end else begin D.Step(1145); goto B1145 end;
  B1145:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+1)] := 15;
    D.ReturnFrame();
    Exit;
  B1154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(1);
    PC := 1167;
    D.Invoke(D.Target(2),10);
    Exit;
  B1167:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.ExternalWord(D.Target(11),2);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(4);
    PC := 1176;
    D.Invoke(D.Target(6),1);
    Exit;
  B1176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) + (4));
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.ExternalWord(D.Target(11),6);
    v5 := D.ExternalWord(D.Target(11),2);
    v6 := D.Words[D.Check(Int64(v5)+1)];
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v4);
    D.ResultWord(0);
    D.ResultWord(v6);
    PC := 1194;
    D.Invoke(D.Target(6),2);
    Exit;
  B1194:
    v1 := D.ExternalWord(D.Target(11),2);
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(1199); goto B1199 end;
  B1199:
    v1 := D.Words[D.Global(2)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(1243); goto B1243 end else begin D.Step(1204); goto B1204 end;
  B1204:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.ExternalWord(D.Target(10),2);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    v6 := D.Words[D.Global(2)];
    v7 := D.Words[D.Check(Int64(v6)+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(v7);
    PC := 1216;
    D.Invoke(D.Target(6),2);
    Exit;
  B1216:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(D.Frame^+9)];
    v6 := D.ExternalWord(D.Target(10),2);
    v7 := D.Words[D.Global(2)];
    v8 := D.Words[D.Check(Int64(v7)+9)];
    v9 := D.Words[D.Global(2)];
    v10 := D.Words[D.Check(Int64(v9)+10)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(v8);
    D.ResultWord(v10);
    PC := 1233;
    D.Invoke(D.Target(6),2);
    Exit;
  B1233:
    v1 := D.Check(D.Frame^+9);
    v2 := D.Words[D.Global(2)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    Inc(D.Words[D.Check(v1)],v3);
    v4 := D.Words[D.Global(2)];
    v5 := D.Words[D.Check(Int64(v4)+13)];
    D.Words[D.Global(2)] := v5;
    begin D.Step(1199); goto B1199 end;
  B1243:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.ExternalWord(D.Target(11),2);
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1254); goto B1254 end else begin D.Step(1251); goto B1251 end;
  B1251:
    D.Trap('TRAP 72');
    Exit;
  B1254:
    D.Words[D.Check(D.Frame^+8)] := 12;
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.ExternalWord(D.Target(11),3);
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Words[D.Check(Int64(v4)+3)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := LongInt(Int64(v5) * (v6));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    D.ResultWord(v7);
    PC := 1271;
    D.Invoke(D.Target(6),2);
    Exit;
  B1271:
    D.ReturnFrame();
    Exit;
  B1272:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=65));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1393); goto B1393 end else begin D.Step(1282); goto B1282 end;
  B1282:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(11),9);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(11),10);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := LongInt(Cardinal(v4) shl (2 and 31));
    v7 := LongInt(Int64(v2) + (v6));
    D.Words[D.Check(Int64(v1)+0)] := v7;
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+1)] := 15;
    D.ReturnFrame();
    Exit;
  B1303:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(1312); goto B1312 end else begin D.Step(1309); goto B1309 end;
  B1309:
    D.Trap('TRAP 72');
    Exit;
  B1312:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+7)];
    v3 := D.ExternalWord(D.Target(11),24);
    v4 := Ord(v2 >= v3);
    if v4=0 then begin D.Step(1323); goto B1323 end else begin D.Step(1320); goto B1320 end;
  B1320:
    D.Trap('TRAP 72');
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(11),19);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(11),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*10);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 39;
    D.ReturnFrame();
    Exit;
  B1341:
    v1 := D.Words[D.Global(5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1358); goto B1358 end else begin D.Step(1345); goto B1345 end;
  B1345:
    v1 := D.ExternalWord(D.Target(11),11);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+7)];
    v4 := D.ExternalWord(D.Target(11),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v1)+Int64(v3)*7);
    D.Words[D.Check(Int64(v5)+5)] := 1;
    begin D.Step(1358); goto B1358 end;
  B1358:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(11),11);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(11),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*7);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 27;
    D.ReturnFrame();
    Exit;
  B1376:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(11),15);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(11),16);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v2)+Int64(v4)*3);
    D.Words[D.Check(Int64(v1)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v7)+1)] := 11;
    D.ReturnFrame();
    Exit;
  B1393:
    v1 := D.Argument();
    begin D.Step(1394); goto B1394 end;
  B1394:
    v1 := D.Pool()+86;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+2)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1406;
    D.Enter(1,D.Frame^);
    Exit;
  B1406:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B1409, B1432, B1443, B1448, B1459, B1464, B1469, B1507, B1512, B1517, B1520, B1525, B1528;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20: LongInt;
  begin
    case PC of
      1409: goto B1409;
      1432: goto B1432;
      1443: goto B1443;
      1448: goto B1448;
      1459: goto B1459;
      1464: goto B1464;
      1469: goto B1469;
      1507: goto B1507;
      1512: goto B1512;
      1517: goto B1517;
      1520: goto B1520;
      1525: goto B1525;
      1528: goto B1528;
    else D.Trap('invalid continuation') end;
  B1409:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(3);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+7)] := v5;
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(D.Frame^+4)];
    v9 := LongInt(Int64(v7) + (v8));
    v10 := SarLongInt(v9,1 and 31);
    v11 := D.Words[D.Global(8)];
    if (v10<0) or (v10>v11) then D.Trap('range');
    v12 := D.Check(Int64(v6)+Int64(v10)*3);
    v13 := D.Words[D.Check(Int64(v12)+0)];
    D.Words[D.Check(D.Frame^+8)] := v13;
    begin D.Step(1432); goto B1432 end;
  B1432:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+8)];
    v7 := Ord(v5 < v6);
    if v7=0 then begin D.Step(1448); goto B1448 end else begin D.Step(1443); goto B1443 end;
  B1443:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1432); goto B1432 end;
  B1448:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Global(8)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v1 < v6);
    if v7=0 then begin D.Step(1464); goto B1464 end else begin D.Step(1459); goto B1459 end;
  B1459:
    v1 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(1448); goto B1448 end;
  B1464:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1507); goto B1507 end else begin D.Step(1469); goto B1469 end;
  B1469:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Global(7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Global(8)];
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    D.ForwardWords(v1,v5,3);
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Global(8)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v7)*3);
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+7)];
    v12 := D.Words[D.Global(8)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*3);
    D.ForwardWords(v9,v13,3);
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(D.Frame^+7)];
    v16 := D.Words[D.Global(8)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v14)+Int64(v15)*3);
    v18 := D.Words[D.Check(D.Frame^+9)];
    D.ForwardWords(v17,v18,3);
    v19 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v19)],1);
    v20 := D.Check(D.Frame^+7);
    Dec(D.Words[D.Check(v20)],1);
    begin D.Step(1507); goto B1507 end;
  B1507:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 > v2);
    if v3=0 then begin D.Step(1432); goto B1432 end else begin D.Step(1512); goto B1512 end;
  B1512:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1520); goto B1520 end else begin D.Step(1517); goto B1517 end;
  B1517:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1520;
    D.Enter(9,D.Frame^);
    Exit;
  B1520:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(1528); goto B1528 end else begin D.Step(1525); goto B1525 end;
  B1525:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1528;
    D.Enter(9,D.Frame^);
    Exit;
  B1528:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B1529, B1546, B1561, B1600, B1609, B1622, B1637, B1676, B1685, B1698, B1746, B1753, B1756, B1762, B1763, B1770;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24: LongInt;
  begin
    case PC of
      1529: goto B1529;
      1546: goto B1546;
      1561: goto B1561;
      1600: goto B1600;
      1609: goto B1609;
      1622: goto B1622;
      1637: goto B1637;
      1676: goto B1676;
      1685: goto B1685;
      1698: goto B1698;
      1746: goto B1746;
      1753: goto B1753;
      1756: goto B1756;
      1762: goto B1762;
      1763: goto B1763;
      1770: goto B1770;
    else D.Trap('invalid continuation') end;
  B1529:
    D.Reserve(3);
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.ExternalWord(D.Target(11),22);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1609); goto B1609 end else begin D.Step(1546); goto B1546 end;
  B1546:
    v1 := D.ExternalWord(D.Target(11),11);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(11),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1600); goto B1600 end else begin D.Step(1561); goto B1561 end;
  B1561:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.ExternalWord(D.Target(11),11);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(11),12);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*7);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(8)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*3);
    D.Words[D.Check(Int64(v13)+1)] := 4;
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Global(8)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v14)+Int64(v15)*3);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v17)+2)] := v19;
    v20 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v20)],1);
    begin D.Step(1600); goto B1600 end;
  B1600:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1546); goto B1546 end else begin D.Step(1609); goto B1609 end;
  B1609:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.ExternalWord(D.Target(11),23);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1685); goto B1685 end else begin D.Step(1622); goto B1622 end;
  B1622:
    v1 := D.ExternalWord(D.Target(11),15);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(11),16);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(1676); goto B1676 end else begin D.Step(1637); goto B1637 end;
  B1637:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.ExternalWord(D.Target(11),15);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(11),16);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*3);
    v9 := D.Words[D.Check(Int64(v8)+1)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(8)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*3);
    D.Words[D.Check(Int64(v13)+1)] := 2;
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Global(8)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v14)+Int64(v15)*3);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v17)+2)] := v19;
    v20 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v20)],1);
    begin D.Step(1676); goto B1676 end;
  B1676:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(1622); goto B1622 end else begin D.Step(1685); goto B1685 end;
  B1685:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(1746); goto B1746 end else begin D.Step(1698); goto B1698 end;
  B1698:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.ExternalWord(D.Target(11),3);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.ExternalWord(D.Target(11),4);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Check(Int64(v5)+Int64(v6)*3);
    v9 := D.Words[D.Check(Int64(v8)+0)];
    D.Words[D.Check(Int64(v4)+0)] := v9;
    v10 := D.Words[D.Global(7)];
    v11 := D.Words[D.Check(D.Frame^+5)];
    v12 := D.Words[D.Global(8)];
    if (v11<0) or (v11>v12) then D.Trap('range');
    v13 := D.Check(Int64(v10)+Int64(v11)*3);
    D.Words[D.Check(Int64(v13)+1)] := 4;
    v14 := D.Words[D.Global(7)];
    v15 := D.Words[D.Check(D.Frame^+5)];
    v16 := D.Words[D.Global(8)];
    if (v15<0) or (v15>v16) then D.Trap('range');
    v17 := D.Check(Int64(v14)+Int64(v15)*3);
    v18 := D.Words[D.Check(D.Frame^+5)];
    v19 := LongInt(Int64(v18) + (1));
    D.Words[D.Check(Int64(v17)+2)] := v19;
    v20 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v20)],1);
    v21 := D.Words[D.Check(D.Frame^+4)];
    v22 := LongInt(Int64(v21) + (1));
    D.Words[D.Check(D.Frame^+4)] := v22;
    v23 := D.Words[D.Check(D.Frame^+6)];
    v24 := Ord(v22 > v23);
    if v24=0 then begin D.Step(1698); goto B1698 end else begin D.Step(1746); goto B1746 end;
  B1746:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Global(8)];
    v3 := LongInt(Int64(v2) + (1));
    v4 := Ord(v1 <> v3);
    if v4=0 then begin D.Step(1756); goto B1756 end else begin D.Step(1753); goto B1753 end;
  B1753:
    D.Trap('TRAP 72');
    Exit;
  B1756:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(1763); goto B1763 end else begin D.Step(1762); goto B1762 end;
  B1762:
    D.ReturnFrame();
    Exit;
  B1763:
    v1 := D.Words[D.Global(8)];
    v2 := LongInt(Int64(v1) + (1));
    v3 := LongInt(Int64(v2) - (1));
    D.ResultWord(0);
    D.ResultWord(v3);
    PC := 1770;
    D.Enter(9,D.Frame^);
    Exit;
  B1770:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B1771, B1776, B1777, B1789;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1771: goto B1771;
      1776: goto B1776;
      1777: goto B1777;
      1789: goto B1789;
    else D.Trap('invalid continuation') end;
  B1771:
    v1 := D.ExternalWord(D.Target(5),8);
    if v1=0 then begin D.Step(1777); goto B1777 end else begin D.Step(1776); goto B1776 end;
  B1776:
    D.ReturnFrame();
    Exit;
  B1777:
    v1 := D.Pool()+160;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+10)];
    D.Store(v4);
    D.ResultWord(v1);
    D.ResultWord(21);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 1789;
    D.Enter(1,D.Frame^);
    Exit;
  B1789:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B1792, B1814, B1820, B1823;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1792: goto B1792;
      1814: goto B1814;
      1820: goto B1820;
      1823: goto B1823;
    else D.Trap('invalid continuation') end;
  B1792:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(D.Frame^)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := v6 and (255);
    D.Words[D.Check(Int64(v2)+5)] := v7;
    v8 := D.Words[D.Check(D.Frame^)];
    v9 := LongInt(Int64(v8) + (6));
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^)];
    v11 := D.Words[D.Check(Int64(v10)+8)];
    v12 := D.Check(D.Frame^+4);
    D.ResultWord(v11);
    D.ResultWord(v12);
    D.ResultWord(1);
    PC := 1814;
    D.Invoke(D.Target(5),31);
    Exit;
  B1814:
    v1 := D.ExternalWord(D.Target(5),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1823); goto B1823 end else begin D.Step(1820); goto B1820 end;
  B1820:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1823;
    D.Enter(12,v1);
    Exit;
  B1823:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1824, B1832, B1835, B1848, B1870, B1885, B1888;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      1824: goto B1824;
      1832: goto B1832;
      1835: goto B1835;
      1848: goto B1848;
      1870: goto B1870;
      1885: goto B1885;
      1888: goto B1888;
    else D.Trap('invalid continuation') end;
  B1824:
    D.SaveValues();
    D.Reserve(1);
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 0);
    if v2=0 then begin D.Step(1835); goto B1835 end else begin D.Step(1832); goto B1832 end;
  B1832:
    D.Trap('TRAP 72');
    Exit;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := LongInt(Int64(v2) + (v3));
    v5 := LongInt(Int64(v4) - (1));
    D.Words[D.Check(D.Frame^+9)] := v5;
    v6 := Ord(v1 <= v5);
    if v6=0 then begin D.Step(1870); goto B1870 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Bytes[D.ByteIndex(v3,v4)];
    Inc(D.Words[D.Check(v2)],v6);
    v7 := D.Words[D.Check(D.Frame^)];
    v8 := LongInt(Int64(v7) + (6));
    Inc(D.Words[D.Check(v8)],1);
    v9 := D.Words[D.Check(D.Frame^+8)];
    v10 := LongInt(Int64(v9) + (1));
    D.Words[D.Check(D.Frame^+8)] := v10;
    v11 := D.Words[D.Check(D.Frame^+9)];
    v12 := Ord(v10 > v11);
    if v12=0 then begin D.Step(1848); goto B1848 end else begin D.Step(1870); goto B1870 end;
  B1870:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := v3 and (255);
    D.Words[D.Check(Int64(v1)+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := D.Words[D.Check(D.Frame^+7)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1885;
    D.Invoke(D.Target(5),33);
    Exit;
  B1885:
    v1 := D.Words[D.Check(D.Frame^)];
    PC := 1888;
    D.Enter(12,v1);
    Exit;
  B1888:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1889, B1900, B1907, B1913, B1917;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1889: goto B1889;
      1900: goto B1900;
      1907: goto B1907;
      1913: goto B1913;
      1917: goto B1917;
    else D.Trap('invalid continuation') end;
  B1889:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v2)+5)] := 0;
    v3 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v3)+6)] := 0;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 1900;
    D.Enter(13,v5);
    Exit;
  B1900:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    D.SaveValues();
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    D.ResultWord(v3);
    PC := 1907;
    D.Invoke(D.Target(5),17);
    Exit;
  B1907:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 1913;
    D.Enter(13,v4);
    Exit;
  B1913:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 1917;
    D.Enter(13,v1);
    Exit;
  B1917:
    v1 := D.Words[D.Check(D.Frame^)];
    D.Words[D.Check(Int64(v1)+6)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1921, B1928, B1937, B1946, B1952, B1959, B1965;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1921: goto B1921;
      1928: goto B1928;
      1937: goto B1937;
      1946: goto B1946;
      1952: goto B1952;
      1959: goto B1959;
      1965: goto B1965;
    else D.Trap('invalid continuation') end;
  B1921:
    D.Reserve(2);
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    D.ResultWord(v2);
    PC := 1928;
    D.Invoke(D.Target(5),17);
    Exit;
  B1928:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := D.Words[D.Check(Int64(v4)+7)];
    D.ResultWord(v3);
    D.ResultWord(v5);
    D.ResultWord(0);
    PC := 1937;
    D.Invoke(D.Target(5),16);
    Exit;
  B1937:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+5)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1946;
    D.Enter(13,v4);
    Exit;
  B1946:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 1952;
    D.Enter(13,v3);
    Exit;
  B1952:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(0);
    PC := 1959;
    D.Invoke(D.Target(5),16);
    Exit;
  B1959:
    v1 := D.Words[D.Check(D.Frame^)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := -(v2);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 1965;
    D.Enter(13,v4);
    Exit;
  B1965:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1966, B1974, B1979, B1986, B1991, B1995, B2000, B2008, B2013;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1966: goto B1966;
      1974: goto B1974;
      1979: goto B1979;
      1986: goto B1986;
      1991: goto B1991;
      1995: goto B1995;
      2000: goto B2000;
      2008: goto B2008;
      2013: goto B2013;
    else D.Trap('invalid continuation') end;
  B1966:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(1974); goto B1974 end;
  B1974:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(1991); goto B1991 end else begin D.Step(1979); goto B1979 end;
  B1979:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(1991); goto B1991 end else begin D.Step(1986); goto B1986 end;
  B1986:
    v1 := D.Check(D.Frame^+6);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1974); goto B1974 end;
  B1991:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 1995;
    D.Enter(13,v2);
    Exit;
  B1995:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2013); goto B2013 end else begin D.Step(2000); goto B2000 end;
  B2000:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2008;
    D.Enter(13,v5);
    Exit;
  B2008:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(1995); goto B1995 end;
  B2013:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B2014, B2023, B2028, B2035, B2040, B2045, B2052, B2057, B2065, B2070, B2078, B2083, B2088, B2090, B2095, B2103, B2108;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      2014: goto B2014;
      2023: goto B2023;
      2028: goto B2028;
      2035: goto B2035;
      2040: goto B2040;
      2045: goto B2045;
      2052: goto B2052;
      2057: goto B2057;
      2065: goto B2065;
      2070: goto B2070;
      2078: goto B2078;
      2083: goto B2083;
      2088: goto B2088;
      2090: goto B2090;
      2095: goto B2095;
      2103: goto B2103;
      2108: goto B2108;
    else D.Trap('invalid continuation') end;
  B2014:
    D.SaveValues();
    D.Reserve(2);
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 0;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2023); goto B2023 end;
  B2023:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2040); goto B2040 end else begin D.Step(2028); goto B2028 end;
  B2028:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2040); goto B2040 end else begin D.Step(2035); goto B2035 end;
  B2035:
    v1 := D.Check(D.Frame^+8);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2023); goto B2023 end;
  B2040:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(2057); goto B2057 end else begin D.Step(2045); goto B2045 end;
  B2045:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(2057); goto B2057 end else begin D.Step(2052); goto B2052 end;
  B2052:
    v1 := D.Check(D.Frame^+9);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2040); goto B2040 end;
  B2057:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) + (v2));
    v4 := LongInt(Int64(v3) + (1));
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2065;
    D.Enter(13,v5);
    Exit;
  B2065:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2083); goto B2083 end else begin D.Step(2070); goto B2070 end;
  B2070:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2078;
    D.Enter(13,v5);
    Exit;
  B2078:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2065); goto B2065 end;
  B2083:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(36);
    PC := 2088;
    D.Enter(13,v1);
    Exit;
  B2088:
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(2090); goto B2090 end;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(2108); goto B2108 end else begin D.Step(2095); goto B2095 end;
  B2095:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    v5 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v4);
    PC := 2103;
    D.Enter(13,v5);
    Exit;
  B2103:
    v1 := D.Check(D.Frame^+10);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2090); goto B2090 end;
  B2108:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B2109, B2115, B2118, B2124, B2128, B2129, B2137, B2141;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      2109: goto B2109;
      2115: goto B2115;
      2118: goto B2118;
      2124: goto B2124;
      2128: goto B2128;
      2129: goto B2129;
      2137: goto B2137;
      2141: goto B2141;
    else D.Trap('invalid continuation') end;
  B2109:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 < 0);
    if v3=0 then begin D.Step(2118); goto B2118 end else begin D.Step(2115); goto B2115 end;
  B2115:
    D.Trap('TRAP 72');
    Exit;
  B2118:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 < 128);
    if v2=0 then begin D.Step(2129); goto B2129 end else begin D.Step(2124); goto B2124 end;
  B2124:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2128;
    D.Enter(13,v2);
    Exit;
  B2128:
    D.ReturnFrame();
    Exit;
  B2129:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := SarLongInt(v1,8 and 31);
    v3 := D.Check(Int64(v2)+128);
    v4 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v3);
    PC := 2137;
    D.Enter(13,v4);
    Exit;
  B2137:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v1);
    PC := 2141;
    D.Enter(13,v2);
    Exit;
  B2141:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B2142, B2148, B2149, B2154, B2170, B2174, B2179;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2142: goto B2142;
      2148: goto B2148;
      2149: goto B2149;
      2154: goto B2154;
      2170: goto B2170;
      2174: goto B2174;
      2179: goto B2179;
    else D.Trap('invalid continuation') end;
  B2142:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 = 2147483520);
    if v3=0 then begin D.Step(2149); goto B2149 end else begin D.Step(2148); goto B2148 end;
  B2148:
    D.ReturnFrame();
    Exit;
  B2149:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2154;
    D.Enter(20,v3);
    Exit;
  B2154:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^)];
    v3 := D.Words[D.Check(Int64(v2)+13)];
    D.Words[D.Check(Int64(v1)+4)] := v3;
    v4 := D.Words[D.Check(D.Frame^)];
    v5 := LongInt(Int64(v4) + (13));
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Check(D.Frame^+4)];
    v7 := D.Words[D.Check(Int64(v6)+2)];
    v8 := D.Words[D.Check(Int64(v6)+3)];
    v9 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v7);
    D.ResultWord(v8);
    PC := 2170;
    D.Enter(17,v9);
    Exit;
  B2170:
    v1 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(0);
    PC := 2174;
    D.Enter(19,v1);
    Exit;
  B2174:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^)];
    D.ResultWord(v2);
    PC := 2179;
    D.Enter(20,v3);
    Exit;
  B2179:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B2180, B2220, B2236, B2238, B2247, B2263, B2265, B2282, B2284, B2290, B2298, B2315, B2359, B2375, B2389, B2392, B2400, B2401, B2404, B2431, B2438, B2440, B2443, B2446, B2452, B2458, B2464, B2466, B2468, B2471, B2477, B2483, B2485, B2488, B2491, B2493, B2497, B2500, B2503, B2506, B2508, B2511, B2514, B2518, B2524, B2527, B2530, B2533, B2535, B2538, B2541, B2544, B2546, B2549, B2552, B2555, B2558, B2560, B2563, B2580, B2595, B2622, B2639, B2647, B2650, B2653, B2663, B2677, B2692, B2709, B2714, B2717, B2720, B2730, B2744, B2763, B2771, B2774, B2787, B2801, B2811, B2813, B2816, B2819, B2822, B2836, B2850, B2863, B2880, B2888, B2911, B2915, B2918, B2928, B2930, B2933;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      2180: goto B2180;
      2220: goto B2220;
      2236: goto B2236;
      2238: goto B2238;
      2247: goto B2247;
      2263: goto B2263;
      2265: goto B2265;
      2282: goto B2282;
      2284: goto B2284;
      2290: goto B2290;
      2298: goto B2298;
      2315: goto B2315;
      2359: goto B2359;
      2375: goto B2375;
      2389: goto B2389;
      2392: goto B2392;
      2400: goto B2400;
      2401: goto B2401;
      2404: goto B2404;
      2431: goto B2431;
      2438: goto B2438;
      2440: goto B2440;
      2443: goto B2443;
      2446: goto B2446;
      2452: goto B2452;
      2458: goto B2458;
      2464: goto B2464;
      2466: goto B2466;
      2468: goto B2468;
      2471: goto B2471;
      2477: goto B2477;
      2483: goto B2483;
      2485: goto B2485;
      2488: goto B2488;
      2491: goto B2491;
      2493: goto B2493;
      2497: goto B2497;
      2500: goto B2500;
      2503: goto B2503;
      2506: goto B2506;
      2508: goto B2508;
      2511: goto B2511;
      2514: goto B2514;
      2518: goto B2518;
      2524: goto B2524;
      2527: goto B2527;
      2530: goto B2530;
      2533: goto B2533;
      2535: goto B2535;
      2538: goto B2538;
      2541: goto B2541;
      2544: goto B2544;
      2546: goto B2546;
      2549: goto B2549;
      2552: goto B2552;
      2555: goto B2555;
      2558: goto B2558;
      2560: goto B2560;
      2563: goto B2563;
      2580: goto B2580;
      2595: goto B2595;
      2622: goto B2622;
      2639: goto B2639;
      2647: goto B2647;
      2650: goto B2650;
      2653: goto B2653;
      2663: goto B2663;
      2677: goto B2677;
      2692: goto B2692;
      2709: goto B2709;
      2714: goto B2714;
      2717: goto B2717;
      2720: goto B2720;
      2730: goto B2730;
      2744: goto B2744;
      2763: goto B2763;
      2771: goto B2771;
      2774: goto B2774;
      2787: goto B2787;
      2801: goto B2801;
      2811: goto B2811;
      2813: goto B2813;
      2816: goto B2816;
      2819: goto B2819;
      2822: goto B2822;
      2836: goto B2836;
      2850: goto B2850;
      2863: goto B2863;
      2880: goto B2880;
      2888: goto B2888;
      2911: goto B2911;
      2915: goto B2915;
      2918: goto B2918;
      2928: goto B2928;
      2930: goto B2930;
      2933: goto B2933;
    else D.Trap('invalid continuation') end;
  B2180:
    D.Reserve(21);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+201;
    D.Words[D.Check(D.Frame^+23)] := v2;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v3 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+11)] := v5;
    v6 := D.Reserve(64);
    D.Words[D.Check(D.Frame^+12)] := v6;
    D.Words[D.Check(D.Frame^+20)] := 2147483520;
    v7 := D.ExternalWord(D.Target(11),8);
    v8 := Ord(v7 >= 65536);
    if v8=0 then begin D.Step(2238); goto B2238 end else begin D.Step(2220); goto B2220 end;
  B2220:
    D.Store(0);
    v1 := D.Pool()+166;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(1),10);
    D.Store(v3);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2236;
    D.IndirectCall();
    Exit;
  B2236:
    D.Release(1);
    begin D.Step(2238); goto B2238 end;
  B2238:
    v1 := D.Words[D.Global(4)];
    v2 := Ord(v1 >= 65536);
    if v2=0 then begin D.Step(2265); goto B2265 end else begin D.Step(2247); goto B2247 end;
  B2247:
    D.Store(0);
    v1 := D.Pool()+174;
    v2 := -(1);
    v3 := D.ExternalWord(D.Target(1),10);
    D.Store(v3);
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 2263;
    D.IndirectCall();
    Exit;
  B2263:
    D.Release(1);
    begin D.Step(2265); goto B2265 end;
  B2265:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(11),17);
    v3 := D.ExternalWord(D.Target(11),18);
    if (0<0) or (0>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v2)+(0))];
    v5 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(255);
    PC := 2282;
    D.IndirectCall();
    Exit;
  B2282:
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(2284); goto B2284 end;
  B2284:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := Ord(v1 < 251);
    if v2=0 then begin D.Step(2315); goto B2315 end else begin D.Step(2290); goto B2290 end;
  B2290:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(2315); goto B2315 end else begin D.Step(2298); goto B2298 end;
  B2298:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+14)];
    if (v4<0) or (v4>255) then D.Trap('range');
    v5 := D.Bytes[D.ByteIndex(v3,v4)];
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v5);
    v6 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v6)],1);
    begin D.Step(2284); goto B2284 end;
  B2315:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(46);
    v3 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+10)];
    v5 := D.Words[D.Check(D.Frame^+14)];
    if (v5<0) or (v5>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v4,v5)] := Byte(111);
    v6 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v6)],1);
    v7 := D.Words[D.Check(D.Frame^+10)];
    v8 := D.Words[D.Check(D.Frame^+14)];
    if (v8<0) or (v8>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v7,v8)] := Byte(98);
    v9 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v9)],1);
    v10 := D.Words[D.Check(D.Frame^+10)];
    v11 := D.Words[D.Check(D.Frame^+14)];
    if (v11<0) or (v11>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v10,v11)] := Byte(106);
    v12 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v12)],1);
    begin D.Step(2359); goto B2359 end;
  B2359:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v3)],1);
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := Ord(v4 > 255);
    if v5=0 then begin D.Step(2359); goto B2359 end else begin D.Step(2375); goto B2375 end;
  B2375:
    v1 := D.Check(D.Frame^+8);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+10)];
    v3 := D.Pool()+180;
    D.ResultWord(v2);
    D.ResultWord(255);
    D.ResultWord(v3);
    D.ResultWord(1);
    D.ResultWord(1);
    PC := 2389;
    D.Invoke(D.Target(5),2);
    Exit;
  B2389:
    D.Release(1);
    PC := 2392;
    D.Enter(12,D.Frame^);
    Exit;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(2);
    D.ResultWord(4096);
    PC := 2400;
    D.Invoke(D.Target(5),28);
    Exit;
  B2400:
    PC := 2401;
    D.Enter(12,D.Frame^);
    Exit;
  B2401:
    D.ResultWord(128);
    PC := 2404;
    D.Enter(15,D.Frame^);
    Exit;
  B2404:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+21)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+181;
    D.ResultWord(v4);
    D.ResultWord(4);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+21)];
    v6 := D.Words[D.Check(D.Frame^+9)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 2431;
    D.Invoke(D.Target(7),4);
    Exit;
  B2431:
    D.Release(3);
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2438;
    D.Enter(17,D.Frame^);
    Exit;
  B2438:
    PC := 2440;
    D.Enter(16,D.Frame^);
    Exit;
  B2440:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2468); goto B2468 end else begin D.Step(2443); goto B2443 end;
  B2443:
    D.ResultWord(150);
    PC := 2446;
    D.Enter(15,D.Frame^);
    Exit;
  B2446:
    v1 := D.Pool()+183;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2452;
    D.Enter(17,D.Frame^);
    Exit;
  B2452:
    v1 := D.Pool()+185;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2458;
    D.Enter(17,D.Frame^);
    Exit;
  B2458:
    v1 := D.Pool()+187;
    D.ResultWord(v1);
    D.ResultWord(5);
    PC := 2464;
    D.Enter(17,D.Frame^);
    Exit;
  B2464:
    PC := 2466;
    D.Enter(16,D.Frame^);
    Exit;
  B2466:
    begin D.Step(2485); goto B2485 end;
  B2468:
    D.ResultWord(150);
    PC := 2471;
    D.Enter(15,D.Frame^);
    Exit;
  B2471:
    v1 := D.Pool()+189;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2477;
    D.Enter(17,D.Frame^);
    Exit;
  B2477:
    v1 := D.Pool()+191;
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 2483;
    D.Enter(17,D.Frame^);
    Exit;
  B2483:
    PC := 2485;
    D.Enter(16,D.Frame^);
    Exit;
  B2485:
    D.ResultWord(152);
    PC := 2488;
    D.Enter(15,D.Frame^);
    Exit;
  B2488:
    D.ResultWord(96);
    PC := 2491;
    D.Enter(13,D.Frame^);
    Exit;
  B2491:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 2493;
    D.Enter(13,D.Frame^);
    Exit;
  B2493:
    v1 := D.Words[D.Global(4)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 2497;
    D.Enter(13,D.Frame^);
    Exit;
  B2497:
    D.ResultWord(1);
    PC := 2500;
    D.Enter(19,D.Frame^);
    Exit;
  B2500:
    D.ResultWord(1);
    PC := 2503;
    D.Enter(19,D.Frame^);
    Exit;
  B2503:
    D.ResultWord(0);
    PC := 2506;
    D.Enter(19,D.Frame^);
    Exit;
  B2506:
    PC := 2508;
    D.Enter(16,D.Frame^);
    Exit;
  B2508:
    D.ResultWord(152);
    PC := 2511;
    D.Enter(15,D.Frame^);
    Exit;
  B2511:
    D.ResultWord(96);
    PC := 2514;
    D.Enter(13,D.Frame^);
    Exit;
  B2514:
    v1 := D.ExternalWord(D.Target(11),8);
    D.ResultWord(v1);
    PC := 2518;
    D.Enter(13,D.Frame^);
    Exit;
  B2518:
    v1 := D.ExternalWord(D.Target(11),8);
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 2524;
    D.Enter(13,D.Frame^);
    Exit;
  B2524:
    D.ResultWord(2);
    PC := 2527;
    D.Enter(19,D.Frame^);
    Exit;
  B2527:
    D.ResultWord(2);
    PC := 2530;
    D.Enter(19,D.Frame^);
    Exit;
  B2530:
    D.ResultWord(0);
    PC := 2533;
    D.Enter(19,D.Frame^);
    Exit;
  B2533:
    PC := 2535;
    D.Enter(16,D.Frame^);
    Exit;
  B2535:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(2560); goto B2560 end else begin D.Step(2538); goto B2538 end;
  B2538:
    D.ResultWord(152);
    PC := 2541;
    D.Enter(15,D.Frame^);
    Exit;
  B2541:
    D.ResultWord(116);
    PC := 2544;
    D.Enter(13,D.Frame^);
    Exit;
  B2544:
    D.ResultWord(0);
    PC := 2546;
    D.Enter(13,D.Frame^);
    Exit;
  B2546:
    D.ResultWord(64);
    PC := 2549;
    D.Enter(13,D.Frame^);
    Exit;
  B2549:
    D.ResultWord(3);
    PC := 2552;
    D.Enter(19,D.Frame^);
    Exit;
  B2552:
    D.ResultWord(3);
    PC := 2555;
    D.Enter(19,D.Frame^);
    Exit;
  B2555:
    D.ResultWord(0);
    PC := 2558;
    D.Enter(19,D.Frame^);
    Exit;
  B2558:
    PC := 2560;
    D.Enter(16,D.Frame^);
    Exit;
  B2560:
    D.ResultWord(140);
    PC := 2563;
    D.Enter(15,D.Frame^);
    Exit;
  B2563:
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.ExternalWord(D.Target(11),22);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2663); goto B2663 end else begin D.Step(2580); goto B2580 end;
  B2580:
    v1 := D.ExternalWord(D.Target(11),11);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(11),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2653); goto B2653 end else begin D.Step(2595); goto B2595 end;
  B2595:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(11),17);
    v3 := D.ExternalWord(D.Target(11),11);
    v4 := D.Words[D.Check(D.Frame^+14)];
    v5 := D.ExternalWord(D.Target(11),12);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v3)+Int64(v4)*7);
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := D.ExternalWord(D.Target(11),18);
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Words[D.Check(Int64(v2)+(v7))];
    v10 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v9);
    D.ResultWord(v10);
    D.ResultWord(255);
    PC := 2622;
    D.IndirectCall();
    Exit;
  B2622:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(11),13);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.ExternalWord(D.Target(11),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 2639;
    D.IndirectCall();
    Exit;
  B2639:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2647;
    D.Enter(18,D.Frame^);
    Exit;
  B2647:
    D.ResultWord(0);
    PC := 2650;
    D.Enter(19,D.Frame^);
    Exit;
  B2650:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2653); goto B2653 end;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2580); goto B2580 end else begin D.Step(2663); goto B2663 end;
  B2663:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.ExternalWord(D.Target(11),23);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2730); goto B2730 end else begin D.Step(2677); goto B2677 end;
  B2677:
    v1 := D.ExternalWord(D.Target(11),15);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(11),16);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 >= 0);
    if v6=0 then begin D.Step(2720); goto B2720 end else begin D.Step(2692); goto B2692 end;
  B2692:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(11),17);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.ExternalWord(D.Target(11),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 2709;
    D.IndirectCall();
    Exit;
  B2709:
    v1 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2714;
    D.Enter(17,D.Frame^);
    Exit;
  B2714:
    D.ResultWord(0);
    PC := 2717;
    D.Enter(19,D.Frame^);
    Exit;
  B2717:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(2720); goto B2720 end;
  B2720:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2677); goto B2677 end else begin D.Step(2730); goto B2730 end;
  B2730:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2787); goto B2787 end else begin D.Step(2744); goto B2744 end;
  B2744:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(11),3);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.ExternalWord(D.Target(11),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 2763;
    D.IndirectCall();
    Exit;
  B2763:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2771;
    D.Enter(18,D.Frame^);
    Exit;
  B2771:
    D.ResultWord(0);
    PC := 2774;
    D.Enter(19,D.Frame^);
    Exit;
  B2774:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v2) + (1));
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := Ord(v3 > v4);
    if v5=0 then begin D.Step(2744); goto B2744 end else begin D.Step(2787); goto B2787 end;
  B2787:
    v1 := D.Global(7);
    v2 := D.Global(8);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(12);
    PC := 2801;
    D.Invoke(D.Target(2),10);
    Exit;
  B2801:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+13)] := v2;
    v3 := D.ExternalWord(D.Target(13),5);
    D.ResultWord(v3);
    PC := 2811;
    D.Enter(20,D.Frame^);
    Exit;
  B2811:
    PC := 2813;
    D.Enter(16,D.Frame^);
    Exit;
  B2813:
    D.ResultWord(144);
    PC := 2816;
    D.Enter(15,D.Frame^);
    Exit;
  B2816:
    D.ResultWord(0);
    PC := 2819;
    D.Enter(19,D.Frame^);
    Exit;
  B2819:
    D.ResultWord(1);
    PC := 2822;
    D.Enter(19,D.Frame^);
    Exit;
  B2822:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.ExternalWord(D.Target(11),22);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(2928); goto B2928 end else begin D.Step(2836); goto B2836 end;
  B2836:
    v1 := D.ExternalWord(D.Target(11),11);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(11),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(2918); goto B2918 end else begin D.Step(2850); goto B2850 end;
  B2850:
    v1 := D.ExternalWord(D.Target(11),11);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(11),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+5)];
    if v5=0 then begin D.Step(2918); goto B2918 end else begin D.Step(2863); goto B2863 end;
  B2863:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(11),13);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.ExternalWord(D.Target(11),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 2880;
    D.IndirectCall();
    Exit;
  B2880:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 2888;
    D.Enter(18,D.Frame^);
    Exit;
  B2888:
    v1 := D.ExternalWord(D.Target(13),3);
    v2 := D.ExternalWord(D.Target(11),11);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.ExternalWord(D.Target(11),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.ExternalWord(D.Target(13),4);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v1)+(v6))];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    D.Words[D.Check(D.Frame^+15)] := v9;
    D.ResultWord(v9);
    PC := 2911;
    D.Enter(13,D.Frame^);
    Exit;
  B2911:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 2915;
    D.Enter(13,D.Frame^);
    Exit;
  B2915:
    D.ResultWord(0);
    PC := 2918;
    D.Enter(19,D.Frame^);
    Exit;
  B2918:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2836); goto B2836 end else begin D.Step(2928); goto B2928 end;
  B2928:
    PC := 2930;
    D.Enter(16,D.Frame^);
    Exit;
  B2930:
    D.ResultWord(144);
    PC := 2933;
    D.Enter(15,D.Frame^);
    Exit;
  B2933:
    D.ResultWord(0);
    PC := 2936;
    D.Enter(19,D.Frame^);
    Exit;
  end;
  procedure Routine11_1;
  label B2936, B2939, B2944, B2946, B2948, B2951, B2953, B2956, B2964, B2966, B2968, B2982, B2985, B2993, B2995, B3012, B3039, B3043, B3051, B3058, B3063, B3065, B3075, B3078, B3086, B3088, B3094, B3102, B3108, B3110, B3118, B3125, B3130, B3132, B3135, B3149, B3168, B3176, B3179, B3182, B3185, B3199, B3203, B3208, B3213, B3215, B3225, B3227, B3230, B3233, B3236, B3250, B3264, B3278, B3293, B3310, B3318, B3341, B3345, B3348, B3358, B3360, B3363, B3366, B3368, B3370, B3372, B3374, B3376, B3379, B3382, B3384, B3387, B3390, B3392, B3394, B3396, B3407, B3410, B3413, B3415, B3419, B3421, B3427, B3429, B3431, B3436, B3450, B3468, B3482, B3484, B3503, B3520, B3534, B3536, B3538;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10: LongInt;
  begin
    case PC of
      2936: goto B2936;
      2939: goto B2939;
      2944: goto B2944;
      2946: goto B2946;
      2948: goto B2948;
      2951: goto B2951;
      2953: goto B2953;
      2956: goto B2956;
      2964: goto B2964;
      2966: goto B2966;
      2968: goto B2968;
      2982: goto B2982;
      2985: goto B2985;
      2993: goto B2993;
      2995: goto B2995;
      3012: goto B3012;
      3039: goto B3039;
      3043: goto B3043;
      3051: goto B3051;
      3058: goto B3058;
      3063: goto B3063;
      3065: goto B3065;
      3075: goto B3075;
      3078: goto B3078;
      3086: goto B3086;
      3088: goto B3088;
      3094: goto B3094;
      3102: goto B3102;
      3108: goto B3108;
      3110: goto B3110;
      3118: goto B3118;
      3125: goto B3125;
      3130: goto B3130;
      3132: goto B3132;
      3135: goto B3135;
      3149: goto B3149;
      3168: goto B3168;
      3176: goto B3176;
      3179: goto B3179;
      3182: goto B3182;
      3185: goto B3185;
      3199: goto B3199;
      3203: goto B3203;
      3208: goto B3208;
      3213: goto B3213;
      3215: goto B3215;
      3225: goto B3225;
      3227: goto B3227;
      3230: goto B3230;
      3233: goto B3233;
      3236: goto B3236;
      3250: goto B3250;
      3264: goto B3264;
      3278: goto B3278;
      3293: goto B3293;
      3310: goto B3310;
      3318: goto B3318;
      3341: goto B3341;
      3345: goto B3345;
      3348: goto B3348;
      3358: goto B3358;
      3360: goto B3360;
      3363: goto B3363;
      3366: goto B3366;
      3368: goto B3368;
      3370: goto B3370;
      3372: goto B3372;
      3374: goto B3374;
      3376: goto B3376;
      3379: goto B3379;
      3382: goto B3382;
      3384: goto B3384;
      3387: goto B3387;
      3390: goto B3390;
      3392: goto B3392;
      3394: goto B3394;
      3396: goto B3396;
      3407: goto B3407;
      3410: goto B3410;
      3413: goto B3413;
      3415: goto B3415;
      3419: goto B3419;
      3421: goto B3421;
      3427: goto B3427;
      3429: goto B3429;
      3431: goto B3431;
      3436: goto B3436;
      3450: goto B3450;
      3468: goto B3468;
      3482: goto B3482;
      3484: goto B3484;
      3503: goto B3503;
      3520: goto B3520;
      3534: goto B3534;
      3536: goto B3536;
      3538: goto B3538;
    else D.Trap('invalid continuation') end;
  B2936:
    D.ResultWord(2);
    PC := 2939;
    D.Enter(19,D.Frame^);
    Exit;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(255);
    PC := 2944;
    D.Enter(17,D.Frame^);
    Exit;
  B2944:
    D.ResultWord(0);
    PC := 2946;
    D.Enter(13,D.Frame^);
    Exit;
  B2946:
    D.ResultWord(0);
    PC := 2948;
    D.Enter(13,D.Frame^);
    Exit;
  B2948:
    D.ResultWord(0);
    PC := 2951;
    D.Enter(19,D.Frame^);
    Exit;
  B2951:
    PC := 2953;
    D.Enter(16,D.Frame^);
    Exit;
  B2953:
    D.ResultWord(136);
    PC := 2956;
    D.Enter(15,D.Frame^);
    Exit;
  B2956:
    D.Words[D.Check(D.Frame^+14)] := 49313;
    v1 := LongInt(RorDWord(Cardinal(49313),8 and 31));
    D.ResultWord(v1);
    PC := 2964;
    D.Enter(13,D.Frame^);
    Exit;
  B2964:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 2966;
    D.Enter(13,D.Frame^);
    Exit;
  B2966:
    PC := 2968;
    D.Enter(16,D.Frame^);
    Exit;
  B2968:
    D.Words[D.Check(D.Frame^+15)] := 1;
    v1 := D.ExternalWord(D.Target(11),23);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 1);
    if v3=0 then begin D.Step(3075); goto B3075 end else begin D.Step(2982); goto B2982 end;
  B2982:
    D.ResultWord(136);
    PC := 2985;
    D.Enter(15,D.Frame^);
    Exit;
  B2985:
    D.Words[D.Check(D.Frame^+14)] := 49311;
    v1 := LongInt(RorDWord(Cardinal(49311),8 and 31));
    D.ResultWord(v1);
    PC := 2993;
    D.Enter(13,D.Frame^);
    Exit;
  B2993:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 2995;
    D.Enter(13,D.Frame^);
    Exit;
  B2995:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(11),17);
    v3 := D.Words[D.Check(D.Frame^+15)];
    v4 := D.ExternalWord(D.Target(11),18);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 3012;
    D.IndirectCall();
    Exit;
  B3012:
    v1 := D.Reserve(1);
    D.Words[D.Check(D.Frame^+22)] := v1;
    v2 := D.Reserve(2);
    v3 := D.Words[D.Check(D.Frame^+11)];
    D.Words[D.Check(Int64(v2)+1)] := v3;
    D.Words[D.Check(Int64(v2)+0)] := 255;
    v4 := D.Pool()+193;
    D.ResultWord(v4);
    D.ResultWord(6);
    D.SaveValues();
    v5 := D.Words[D.Check(D.Frame^+22)];
    v6 := D.Words[D.Check(D.Frame^+12)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.RestoreValues(v5);
    D.ResultWord(0);
    PC := 3039;
    D.Invoke(D.Target(7),4);
    Exit;
  B3039:
    D.Release(3);
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(3043); goto B3043 end;
  B3043:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3063); goto B3063 end else begin D.Step(3051); goto B3051 end;
  B3051:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 3058;
    D.Enter(13,D.Frame^);
    Exit;
  B3058:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3043); goto B3043 end;
  B3063:
    PC := 3065;
    D.Enter(16,D.Frame^);
    Exit;
  B3065:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+15)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2982); goto B2982 end else begin D.Step(3075); goto B3075 end;
  B3075:
    D.ResultWord(136);
    PC := 3078;
    D.Enter(15,D.Frame^);
    Exit;
  B3078:
    D.Words[D.Check(D.Frame^+14)] := 49311;
    v1 := LongInt(RorDWord(Cardinal(49311),8 and 31));
    D.ResultWord(v1);
    PC := 3086;
    D.Enter(13,D.Frame^);
    Exit;
  B3086:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3088;
    D.Enter(13,D.Frame^);
    Exit;
  B3088:
    v1 := D.ExternalWord(D.Target(1),14);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3102); goto B3102 end else begin D.Step(3094); goto B3094 end;
  B3094:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+195;
    D.ForwardWords(v1,v2,3);
    begin D.Step(3108); goto B3108 end;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Pool()+198;
    D.ForwardWords(v1,v2,3);
    begin D.Step(3108); goto B3108 end;
  B3108:
    D.Words[D.Check(D.Frame^+14)] := 0;
    begin D.Step(3110); goto B3110 end;
  B3110:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    if v3=0 then begin D.Step(3130); goto B3130 end else begin D.Step(3118); goto B3118 end;
  B3118:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Words[D.Check(D.Frame^+14)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 3125;
    D.Enter(13,D.Frame^);
    Exit;
  B3125:
    v1 := D.Check(D.Frame^+14);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3110); goto B3110 end;
  B3130:
    PC := 3132;
    D.Enter(16,D.Frame^);
    Exit;
  B3132:
    D.ResultWord(176);
    PC := 3135;
    D.Enter(15,D.Frame^);
    Exit;
  B3135:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.ExternalWord(D.Target(11),5);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3225); goto B3225 end else begin D.Step(3149); goto B3149 end;
  B3149:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(11),3);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.ExternalWord(D.Target(11),4);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*3);
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    D.ResultWord(255);
    PC := 3168;
    D.IndirectCall();
    Exit;
  B3168:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3176;
    D.Enter(18,D.Frame^);
    Exit;
  B3176:
    D.ResultWord(0);
    PC := 3179;
    D.Enter(19,D.Frame^);
    Exit;
  B3179:
    D.ResultWord(97);
    PC := 3182;
    D.Enter(13,D.Frame^);
    Exit;
  B3182:
    D.ResultWord(136);
    PC := 3185;
    D.Enter(13,D.Frame^);
    Exit;
  B3185:
    v1 := D.ExternalWord(D.Target(11),3);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(11),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(D.Frame^+15)] := v5;
    D.ResultWord(v5);
    PC := 3199;
    D.Enter(13,D.Frame^);
    Exit;
  B3199:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3203;
    D.Enter(13,D.Frame^);
    Exit;
  B3203:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 3208;
    D.Enter(13,D.Frame^);
    Exit;
  B3208:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RorDWord(Cardinal(v1),24 and 31));
    D.ResultWord(v2);
    PC := 3213;
    D.Enter(13,D.Frame^);
    Exit;
  B3213:
    D.ResultWord(1);
    PC := 3215;
    D.Enter(13,D.Frame^);
    Exit;
  B3215:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3149); goto B3149 end else begin D.Step(3225); goto B3225 end;
  B3225:
    PC := 3227;
    D.Enter(16,D.Frame^);
    Exit;
  B3227:
    D.ResultWord(146);
    PC := 3230;
    D.Enter(15,D.Frame^);
    Exit;
  B3230:
    D.ResultWord(0);
    PC := 3233;
    D.Enter(19,D.Frame^);
    Exit;
  B3233:
    D.ResultWord(1);
    PC := 3236;
    D.Enter(19,D.Frame^);
    Exit;
  B3236:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.ExternalWord(D.Target(11),22);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+21)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(3358); goto B3358 end else begin D.Step(3250); goto B3250 end;
  B3250:
    v1 := D.ExternalWord(D.Target(11),11);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(11),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3348); goto B3348 end else begin D.Step(3264); goto B3264 end;
  B3264:
    v1 := D.ExternalWord(D.Target(11),11);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(11),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3348); goto B3348 end else begin D.Step(3278); goto B3278 end;
  B3278:
    v1 := D.ExternalWord(D.Target(11),11);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := D.ExternalWord(D.Target(11),12);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*7);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 = 1);
    if v6=0 then begin D.Step(3348); goto B3348 end else begin D.Step(3293); goto B3293 end;
  B3293:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(11),13);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.ExternalWord(D.Target(11),14);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v3))];
    v6 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    D.ResultWord(255);
    PC := 3310;
    D.IndirectCall();
    Exit;
  B3310:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    D.ResultWord(255);
    D.ResultWord(v2);
    D.ResultWord(255);
    PC := 3318;
    D.Enter(18,D.Frame^);
    Exit;
  B3318:
    v1 := D.ExternalWord(D.Target(13),3);
    v2 := D.ExternalWord(D.Target(11),11);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.ExternalWord(D.Target(11),12);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.Check(Int64(v2)+Int64(v3)*7);
    v6 := D.Words[D.Check(Int64(v5)+3)];
    v7 := D.ExternalWord(D.Target(13),4);
    if (v6<0) or (v6>v7) then D.Trap('range');
    v8 := D.Words[D.Check(Int64(v1)+(v6))];
    v9 := D.Words[D.Check(Int64(v8)+11)];
    D.Words[D.Check(D.Frame^+15)] := v9;
    D.ResultWord(v9);
    PC := 3341;
    D.Enter(13,D.Frame^);
    Exit;
  B3341:
    v1 := D.Words[D.Check(D.Frame^+15)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3345;
    D.Enter(13,D.Frame^);
    Exit;
  B3345:
    D.ResultWord(0);
    PC := 3348;
    D.Enter(19,D.Frame^);
    Exit;
  B3348:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3250); goto B3250 end else begin D.Step(3358); goto B3358 end;
  B3358:
    PC := 3360;
    D.Enter(16,D.Frame^);
    Exit;
  B3360:
    D.ResultWord(160);
    PC := 3363;
    D.Enter(15,D.Frame^);
    Exit;
  B3363:
    D.ResultWord(1);
    PC := 3366;
    D.Enter(19,D.Frame^);
    Exit;
  B3366:
    D.ResultWord(0);
    PC := 3368;
    D.Enter(13,D.Frame^);
    Exit;
  B3368:
    D.ResultWord(0);
    PC := 3370;
    D.Enter(13,D.Frame^);
    Exit;
  B3370:
    D.ResultWord(0);
    PC := 3372;
    D.Enter(13,D.Frame^);
    Exit;
  B3372:
    D.ResultWord(0);
    PC := 3374;
    D.Enter(13,D.Frame^);
    Exit;
  B3374:
    PC := 3376;
    D.Enter(16,D.Frame^);
    Exit;
  B3376:
    D.ResultWord(156);
    PC := 3379;
    D.Enter(15,D.Frame^);
    Exit;
  B3379:
    D.ResultWord(200);
    PC := 3382;
    D.Enter(13,D.Frame^);
    Exit;
  B3382:
    D.ResultWord(0);
    PC := 3384;
    D.Enter(13,D.Frame^);
    Exit;
  B3384:
    D.ResultWord(80);
    PC := 3387;
    D.Enter(13,D.Frame^);
    Exit;
  B3387:
    D.ResultWord(2);
    PC := 3390;
    D.Enter(19,D.Frame^);
    Exit;
  B3390:
    D.ResultWord(0);
    PC := 3392;
    D.Enter(13,D.Frame^);
    Exit;
  B3392:
    D.ResultWord(0);
    PC := 3394;
    D.Enter(13,D.Frame^);
    Exit;
  B3394:
    PC := 3396;
    D.Enter(16,D.Frame^);
    Exit;
  B3396:
    D.Words[D.Check(D.Frame^+14)] := 2;
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    begin D.Step(3407); goto B3407 end;
  B3407:
    D.ResultWord(160);
    PC := 3410;
    D.Enter(15,D.Frame^);
    Exit;
  B3410:
    D.ResultWord(1);
    PC := 3413;
    D.Enter(19,D.Frame^);
    Exit;
  B3413:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3415;
    D.Enter(13,D.Frame^);
    Exit;
  B3415:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3419;
    D.Enter(13,D.Frame^);
    Exit;
  B3419:
    D.Words[D.Check(D.Frame^+15)] := 0;
    begin D.Step(3421); goto B3421 end;
  B3421:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 = 2147483520);
    if v2=0 then begin D.Step(3431); goto B3431 end else begin D.Step(3427); goto B3427 end;
  B3427:
    PC := 3429;
    D.Enter(16,D.Frame^);
    Exit;
  B3429:
    begin PC := 3637; Exit end;
  B3431:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3520); goto B3520 end else begin D.Step(3436); goto B3436 end;
  B3436:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 > 1024);
    if v7=0 then begin D.Step(3484); goto B3484 end else begin D.Step(3450); goto B3450 end;
  B3450:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+15)];
    v8 := LongInt(Int64(1024) - (v7));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v8);
    PC := 3468;
    D.Enter(14,D.Frame^);
    Exit;
  B3468:
    v1 := D.Check(D.Frame^+17);
    v2 := D.Words[D.Check(D.Frame^+15)];
    v3 := LongInt(Int64(1024) - (v2));
    Inc(D.Words[D.Check(v1)],v3);
    D.Words[D.Check(D.Frame^+15)] := 1024;
    PC := 3482;
    D.Enter(16,D.Frame^);
    Exit;
  B3482:
    begin PC := 3637; Exit end;
  B3484:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(Int64(v7)+8)];
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := LongInt(Int64(v8) - (v9));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 3503;
    D.Enter(14,D.Frame^);
    Exit;
  B3503:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+8)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v3) - (v4));
    Inc(D.Words[D.Check(v1)],v5);
    D.Words[D.Check(D.Frame^+18)] := 1;
    D.Words[D.Check(D.Frame^+17)] := 0;
    begin D.Step(3421); goto B3421 end;
  B3520:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    v3 := D.Words[D.Check(D.Frame^+17)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+15)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := Ord(v6 > 1024);
    if v7=0 then begin D.Step(3538); goto B3538 end else begin D.Step(3534); goto B3534 end;
  B3534:
    PC := 3536;
    D.Enter(16,D.Frame^);
    Exit;
  B3536:
    begin PC := 3637; Exit end;
  B3538:
    v1 := D.ExternalWord(D.Target(10),2);
    v2 := D.ExternalWord(D.Target(10),3);
    v3 := D.Words[D.Check(D.Frame^+20)];
    v4 := D.Words[D.Check(Int64(v3)+9)];
    v5 := D.Words[D.Check(D.Frame^+17)];
    v6 := LongInt(Int64(v4) + (v5));
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(Int64(v7)+10)];
    v9 := D.Words[D.Check(D.Frame^+17)];
    v10 := LongInt(Int64(v8) - (v9));
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v6);
    D.ResultWord(v10);
    PC := 3557;
    D.Enter(14,D.Frame^);
    Exit;
  end;
  procedure Routine11_2;
  label B3557, B3579, B3581, B3584, B3605, B3608, B3611, B3617, B3619, B3621, B3623, B3630, B3637, B3644, B3650, B3651, B3656, B3665, B3668, B3671, B3673, B3677, B3691, B3696, B3700, B3706, B3730, B3735, B3741, B3756, B3768, B3774, B3777, B3787, B3789, B3796, B3799, B3814, B3818, B3837, B3839, B3842, B3852, B3854, B3856, B3858, B3877, B3879, B3882, B3892, B3894, B3896, B3898, B3899, B3902, B3912, B3914, B3922, B3931, B3934, B3940, B3943, B3949, B3961, B3979, B3984, B3990, B3996, B4006, B4013, B4015, B4018, B4021, B4024, B4026, B4029, B4032, B4034, B4036, B4038, B4040, B4042, B4047, B4048;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      3557: goto B3557;
      3579: goto B3579;
      3581: goto B3581;
      3584: goto B3584;
      3605: goto B3605;
      3608: goto B3608;
      3611: goto B3611;
      3617: goto B3617;
      3619: goto B3619;
      3621: goto B3621;
      3623: goto B3623;
      3630: goto B3630;
      3637: goto B3637;
      3644: goto B3644;
      3650: goto B3650;
      3651: goto B3651;
      3656: goto B3656;
      3665: goto B3665;
      3668: goto B3668;
      3671: goto B3671;
      3673: goto B3673;
      3677: goto B3677;
      3691: goto B3691;
      3696: goto B3696;
      3700: goto B3700;
      3706: goto B3706;
      3730: goto B3730;
      3735: goto B3735;
      3741: goto B3741;
      3756: goto B3756;
      3768: goto B3768;
      3774: goto B3774;
      3777: goto B3777;
      3787: goto B3787;
      3789: goto B3789;
      3796: goto B3796;
      3799: goto B3799;
      3814: goto B3814;
      3818: goto B3818;
      3837: goto B3837;
      3839: goto B3839;
      3842: goto B3842;
      3852: goto B3852;
      3854: goto B3854;
      3856: goto B3856;
      3858: goto B3858;
      3877: goto B3877;
      3879: goto B3879;
      3882: goto B3882;
      3892: goto B3892;
      3894: goto B3894;
      3896: goto B3896;
      3898: goto B3898;
      3899: goto B3899;
      3902: goto B3902;
      3912: goto B3912;
      3914: goto B3914;
      3922: goto B3922;
      3931: goto B3931;
      3934: goto B3934;
      3940: goto B3940;
      3943: goto B3943;
      3949: goto B3949;
      3961: goto B3961;
      3979: goto B3979;
      3984: goto B3984;
      3990: goto B3990;
      3996: goto B3996;
      4006: goto B4006;
      4013: goto B4013;
      4015: goto B4015;
      4018: goto B4018;
      4021: goto B4021;
      4024: goto B4024;
      4026: goto B4026;
      4029: goto B4029;
      4032: goto B4032;
      4034: goto B4034;
      4036: goto B4036;
      4038: goto B4038;
      4040: goto B4040;
      4042: goto B4042;
      4047: goto B4047;
      4048: goto B4048;
    else D.Trap('invalid continuation') end;
  B3557:
    v1 := D.Check(D.Frame^+15);
    v2 := D.Words[D.Check(D.Frame^+20)];
    v3 := D.Words[D.Check(Int64(v2)+10)];
    v4 := D.Words[D.Check(D.Frame^+17)];
    v5 := LongInt(Int64(v3) - (v4));
    Inc(D.Words[D.Check(v1)],v5);
    D.Words[D.Check(D.Frame^+17)] := 0;
    D.Words[D.Check(D.Frame^+18)] := 0;
    v6 := D.Words[D.Check(D.Frame^+20)];
    v7 := D.Words[D.Check(Int64(v6)+1)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(3630); goto B3630 end else begin D.Step(3579); goto B3579 end;
  B3579:
    PC := 3581;
    D.Enter(16,D.Frame^);
    Exit;
  B3581:
    D.ResultWord(156);
    PC := 3584;
    D.Enter(15,D.Frame^);
    Exit;
  B3584:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+11)];
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := LongInt(Int64(v2) - (v3));
    v5 := D.Words[D.Check(D.Frame^+20)];
    v6 := D.Words[D.Check(Int64(v5)+8)];
    v7 := LongInt(Int64(v4) + (v6));
    v8 := LongInt(Int64(v7) + (1));
    v9 := LongInt(Int64(52224) + (v8));
    D.Words[D.Check(D.Frame^+16)] := v9;
    v10 := LongInt(RorDWord(Cardinal(v9),8 and 31));
    D.ResultWord(v10);
    PC := 3605;
    D.Enter(13,D.Frame^);
    Exit;
  B3605:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 3608;
    D.Enter(13,D.Frame^);
    Exit;
  B3608:
    D.ResultWord(82);
    PC := 3611;
    D.Enter(13,D.Frame^);
    Exit;
  B3611:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 3617;
    D.Enter(19,D.Frame^);
    Exit;
  B3617:
    D.ResultWord(0);
    PC := 3619;
    D.Enter(13,D.Frame^);
    Exit;
  B3619:
    D.ResultWord(0);
    PC := 3621;
    D.Enter(13,D.Frame^);
    Exit;
  B3621:
    PC := 3623;
    D.Enter(16,D.Frame^);
    Exit;
  B3623:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    begin D.Step(3637); goto B3637 end;
  B3630:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    begin PC := 3421; Exit end;
  B3637:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 = 2147483520);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3650); goto B3650 end else begin D.Step(3644); goto B3644 end;
  B3644:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+15)];
    Inc(D.Words[D.Check(v1)],v2);
    begin PC := 3407; Exit end;
  B3650:
    PC := 3651;
    D.Enter(10,D.Frame^);
    Exit;
  B3651:
    D.Words[D.Check(D.Frame^+14)] := 0;
    D.Words[D.Check(D.Frame^+17)] := 0;
    begin D.Step(3656); goto B3656 end;
  B3656:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.ExternalWord(D.Target(11),8);
    v3 := Ord(v1 >= v2);
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3922); goto B3922 end else begin D.Step(3665); goto B3665 end;
  B3665:
    D.ResultWord(160);
    PC := 3668;
    D.Enter(15,D.Frame^);
    Exit;
  B3668:
    D.ResultWord(2);
    PC := 3671;
    D.Enter(19,D.Frame^);
    Exit;
  B3671:
    v1 := D.Words[D.Check(D.Frame^+14)];
    D.ResultWord(v1);
    PC := 3673;
    D.Enter(13,D.Frame^);
    Exit;
  B3673:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3677;
    D.Enter(13,D.Frame^);
    Exit;
  B3677:
    v1 := D.ExternalWord(D.Target(11),8);
    v2 := D.Words[D.Check(D.Frame^+14)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+18)] := v3;
    v4 := Ord(v3 > 1024);
    if v4=0 then begin D.Step(3696); goto B3696 end else begin D.Step(3691); goto B3691 end;
  B3691:
    D.Words[D.Check(D.Frame^+18)] := 1024;
    begin D.Step(3696); goto B3696 end;
  B3696:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(D.Frame^+19)] := v1;
    begin D.Step(3700); goto B3700 end;
  B3700:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3735); goto B3735 end else begin D.Step(3706); goto B3706 end;
  B3706:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Global(7)];
    v7 := D.Words[D.Check(D.Frame^+19)];
    v8 := D.Words[D.Global(8)];
    if (v7<0) or (v7>v8) then D.Trap('range');
    v9 := D.Check(Int64(v6)+Int64(v7)*3);
    v10 := D.Words[D.Check(Int64(v9)+1)];
    v11 := LongInt(Int64(v5) + (v10));
    v12 := D.Words[D.Check(D.Frame^+14)];
    v13 := D.Words[D.Check(D.Frame^+18)];
    v14 := LongInt(Int64(v12) + (v13));
    v15 := Ord(v11 <= v14);
    if v15=0 then begin D.Step(3735); goto B3735 end else begin D.Step(3730); goto B3730 end;
  B3730:
    v1 := D.Check(D.Frame^+19);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3700); goto B3700 end;
  B3735:
    v1 := D.Words[D.Check(D.Frame^+19)];
    v2 := D.Words[D.Global(8)];
    v3 := Ord(v1 <= v2);
    if v3=0 then begin D.Step(3768); goto B3768 end else begin D.Step(3741); goto B3741 end;
  B3741:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := D.Words[D.Check(D.Frame^+18)];
    v8 := LongInt(Int64(v6) + (v7));
    v9 := Ord(v5 < v8);
    if v9=0 then begin D.Step(3768); goto B3768 end else begin D.Step(3756); goto B3756 end;
  B3756:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(D.Frame^+14)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Words[D.Check(D.Frame^+18)] := v7;
    begin D.Step(3768); goto B3768 end;
  B3768:
    v1 := D.Words[D.Check(D.Frame^+18)];
    v2 := Ord(v1 <= 0);
    if v2=0 then begin D.Step(3777); goto B3777 end else begin D.Step(3774); goto B3774 end;
  B3774:
    D.Trap('TRAP 72');
    Exit;
  B3777:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.ExternalWord(D.Target(11),7);
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3787;
    D.Enter(14,D.Frame^);
    Exit;
  B3787:
    PC := 3789;
    D.Enter(16,D.Frame^);
    Exit;
  B3789:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := D.Words[D.Check(D.Frame^+19)];
    v3 := Ord(v1 < v2);
    if v3=0 then begin D.Step(3914); goto B3914 end else begin D.Step(3796); goto B3796 end;
  B3796:
    D.ResultWord(156);
    PC := 3799;
    D.Enter(15,D.Frame^);
    Exit;
  B3799:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := LongInt(Int64(v5) - (2));
    v7 := Ord((v6>=0) and (v6<=2));
    D.ResultWord(v6);
    if v7=0 then begin D.Step(3898); goto B3898 end else begin D.Step(3814); goto B3814 end;
  B3814:
    v1 := D.Words[D.Check(D.Frame^+23)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3818:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(52224) + (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := LongInt(RorDWord(Cardinal(v8),8 and 31));
    D.ResultWord(v9);
    PC := 3837;
    D.Enter(13,D.Frame^);
    Exit;
  B3837:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3839;
    D.Enter(13,D.Frame^);
    Exit;
  B3839:
    D.ResultWord(82);
    PC := 3842;
    D.Enter(13,D.Frame^);
    Exit;
  B3842:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    PC := 3852;
    D.Enter(19,D.Frame^);
    Exit;
  B3852:
    D.ResultWord(0);
    PC := 3854;
    D.Enter(13,D.Frame^);
    Exit;
  B3854:
    D.ResultWord(0);
    PC := 3856;
    D.Enter(13,D.Frame^);
    Exit;
  B3856:
    begin D.Step(3902); goto B3902 end;
  B3858:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := LongInt(Int64(51200) + (v5));
    v7 := D.Words[D.Check(D.Frame^+14)];
    v8 := LongInt(Int64(v6) - (v7));
    D.Words[D.Check(D.Frame^+15)] := v8;
    v9 := LongInt(RorDWord(Cardinal(v8),8 and 31));
    D.ResultWord(v9);
    PC := 3877;
    D.Enter(13,D.Frame^);
    Exit;
  B3877:
    v1 := D.Words[D.Check(D.Frame^+15)];
    D.ResultWord(v1);
    PC := 3879;
    D.Enter(13,D.Frame^);
    Exit;
  B3879:
    D.ResultWord(82);
    PC := 3882;
    D.Enter(13,D.Frame^);
    Exit;
  B3882:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Global(8)];
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Check(Int64(v1)+Int64(v2)*3);
    v5 := D.Words[D.Check(Int64(v4)+2)];
    D.ResultWord(v5);
    PC := 3892;
    D.Enter(19,D.Frame^);
    Exit;
  B3892:
    D.ResultWord(0);
    PC := 3894;
    D.Enter(13,D.Frame^);
    Exit;
  B3894:
    D.ResultWord(0);
    PC := 3896;
    D.Enter(13,D.Frame^);
    Exit;
  B3896:
    begin D.Step(3902); goto B3902 end;
  B3898:
    v1 := D.Argument();
    begin D.Step(3899); goto B3899 end;
  B3899:
    D.Trap('TRAP 69');
    Exit;
  B3902:
    v1 := D.Check(D.Frame^+17);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+17)];
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := Ord(v2 = v3);
    if v4=0 then begin D.Step(3799); goto B3799 end else begin D.Step(3912); goto B3912 end;
  B3912:
    PC := 3914;
    D.Enter(16,D.Frame^);
    Exit;
  B3914:
    v1 := D.Check(D.Frame^+14);
    v2 := D.Words[D.Check(D.Frame^+18)];
    Inc(D.Words[D.Check(v1)],v2);
    begin D.Step(3656); goto B3656 end;
  B3922:
    v1 := D.Global(7);
    v2 := D.Global(8);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    D.ResultWord(12);
    PC := 3931;
    D.Invoke(D.Target(2),10);
    Exit;
  B3931:
    D.ResultWord(148);
    PC := 3934;
    D.Enter(15,D.Frame^);
    Exit;
  B3934:
    v1 := D.Words[D.Global(2)];
    D.Words[D.Check(D.Frame^+20)] := v1;
    D.ResultWord(0);
    PC := 3940;
    D.Enter(19,D.Frame^);
    Exit;
  B3940:
    D.ResultWord(1);
    PC := 3943;
    D.Enter(19,D.Frame^);
    Exit;
  B3943:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := Ord(v1 <> 2147483520);
    if v2=0 then begin D.Step(4013); goto B4013 end else begin D.Step(3949); goto B3949 end;
  B3949:
    D.Words[D.Check(D.Frame^+14)] := 0;
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.Words[D.Check(D.Frame^+24)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4006); goto B4006 end else begin D.Step(3961); goto B3961 end;
  B3961:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := LongInt(Int64(v1) + (5));
    v3 := D.Words[D.Check(D.Frame^+14)];
    v4 := D.Check(v2);
    if (v3<0) or (v3>D.Words[D.Check(v4+1)]) then D.Trap('dynamic array range');
    v5 := D.Words[v4];
    v6 := D.Words[D.Check(Int64(v5)+(v3))];
    v7 := D.Words[D.Check(D.Frame^+20)];
    v8 := D.Words[D.Check(Int64(v7)+11)];
    v9 := LongInt(RolDWord(Cardinal(v8),16 and 31));
    v10 := LongInt(Int64(v6) + (v9));
    D.Words[D.Check(D.Frame^+17)] := v10;
    D.ResultWord(v10);
    PC := 3979;
    D.Enter(13,D.Frame^);
    Exit;
  B3979:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(RorDWord(Cardinal(v1),8 and 31));
    D.ResultWord(v2);
    PC := 3984;
    D.Enter(13,D.Frame^);
    Exit;
  B3984:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(RorDWord(Cardinal(v1),16 and 31));
    D.ResultWord(v2);
    PC := 3990;
    D.Enter(13,D.Frame^);
    Exit;
  B3990:
    v1 := D.Words[D.Check(D.Frame^+17)];
    v2 := LongInt(RorDWord(Cardinal(v1),24 and 31));
    D.ResultWord(v2);
    PC := 3996;
    D.Enter(13,D.Frame^);
    Exit;
  B3996:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+14)] := v2;
    v3 := D.Words[D.Check(D.Frame^+24)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(3961); goto B3961 end else begin D.Step(4006); goto B4006 end;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+13)];
    D.Words[D.Check(D.Frame^+20)] := v2;
    begin D.Step(3943); goto B3943 end;
  B4013:
    PC := 4015;
    D.Enter(16,D.Frame^);
    Exit;
  B4015:
    D.ResultWord(138);
    PC := 4018;
    D.Enter(15,D.Frame^);
    Exit;
  B4018:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(4038); goto B4038 end else begin D.Step(4021); goto B4021 end;
  B4021:
    D.ResultWord(193);
    PC := 4024;
    D.Enter(13,D.Frame^);
    Exit;
  B4024:
    D.ResultWord(0);
    PC := 4026;
    D.Enter(13,D.Frame^);
    Exit;
  B4026:
    D.ResultWord(1);
    PC := 4029;
    D.Enter(19,D.Frame^);
    Exit;
  B4029:
    D.ResultWord(1);
    PC := 4032;
    D.Enter(19,D.Frame^);
    Exit;
  B4032:
    D.ResultWord(2);
    PC := 4034;
    D.Enter(13,D.Frame^);
    Exit;
  B4034:
    D.ResultWord(0);
    PC := 4036;
    D.Enter(13,D.Frame^);
    Exit;
  B4036:
    begin D.Step(4040); goto B4040 end;
  B4038:
    D.ResultWord(0);
    PC := 4040;
    D.Enter(13,D.Frame^);
    Exit;
  B4040:
    PC := 4042;
    D.Enter(16,D.Frame^);
    Exit;
  B4042:
    v1 := D.Check(D.Frame^+8);
    D.ResultWord(v1);
    PC := 4047;
    D.Invoke(D.Target(5),3);
    Exit;
  B4047:
    PC := 4048;
    D.Enter(12,D.Frame^);
    Exit;
  B4048:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B4049, B4061, B4067, B4070, B4073, B4079, B4085, B4089, B4093, B4106, B4147, B4162, B4170, B4176, B4190, B4192, B4203, B4208, B4214, B4220, B4249, B4259;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30, v31, v32, v33, v34, v35, v36, v37, v38, v39, v40: LongInt;
  begin
    case PC of
      4049: goto B4049;
      4061: goto B4061;
      4067: goto B4067;
      4070: goto B4070;
      4073: goto B4073;
      4079: goto B4079;
      4085: goto B4085;
      4089: goto B4089;
      4093: goto B4093;
      4106: goto B4106;
      4147: goto B4147;
      4162: goto B4162;
      4170: goto B4170;
      4176: goto B4176;
      4190: goto B4190;
      4192: goto B4192;
      4203: goto B4203;
      4208: goto B4208;
      4214: goto B4214;
      4220: goto B4220;
      4249: goto B4249;
      4259: goto B4259;
    else D.Trap('invalid continuation') end;
  B4049:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 <> 2147483520);
    if v5=0 then begin D.ResultWord(0); begin D.Step(4067); goto B4067 end end else begin D.Step(4061); goto B4061 end;
  B4061:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := D.Words[D.Check(Int64(v2)+2)];
    v4 := Ord(v3 = 69);
    D.ResultWord(v4);
    begin D.Step(4067); goto B4067 end;
  B4067:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4073); goto B4073 end else begin D.Step(4070); goto B4070 end;
  B4070:
    D.Trap('TRAP 72');
    Exit;
  B4073:
    v1 := D.ExternalWord(D.Target(11),23);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4089); goto B4089 end else begin D.Step(4079); goto B4079 end;
  B4079:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.SaveValues();
    PC := 4085;
    D.Invoke(D.Target(11),3);
    Exit;
  B4085:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    begin D.Step(4093); goto B4093 end;
  B4089:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.Words[D.Check(Int64(v2)+7)] := 0;
    begin D.Step(4093); goto B4093 end;
  B4093:
    v1 := D.ExternalWord(D.Target(11),17);
    v2 := D.ExternalWord(D.Target(11),18);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := Ord(v3 < 0);
    if v4=0 then begin D.Step(4147); goto B4147 end else begin D.Step(4106); goto B4106 end;
  B4106:
    v1 := D.ExternalWord(D.Target(11),17);
    v2 := D.ExternalWord(D.Target(11),18);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.Words[D.Check(Int64(v1)+(0))] := v5;
    v6 := D.ExternalWord(D.Target(11),15);
    v7 := D.ExternalWord(D.Target(11),16);
    if (0<0) or (0>v7) then D.Trap('range');
    v8 := D.Check(Int64(v6)+Int64(0)*3);
    v9 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := v9;
    v10 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Check(Int64(v10)+0)] := 1;
    v11 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Check(Int64(v11)+3)] := 0;
    v12 := D.ExternalWord(D.Target(11),2);
    D.Words[D.Check(Int64(v12)+1)] := 0;
    begin D.Step(4170); goto B4170 end;
  B4147:
    v1 := D.ExternalWord(D.Target(11),17);
    v2 := D.ExternalWord(D.Target(11),18);
    if (0<0) or (0>v2) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(0))];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := Ord(v3 <> v6);
    if v7=0 then begin D.Step(4170); goto B4170 end else begin D.Step(4162); goto B4162 end;
  B4162:
    v1 := D.Pool()+204;
    v2 := -(1);
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 4170;
    D.Enter(1,D.Frame^);
    Exit;
  B4170:
    v1 := D.ExternalWord(D.Target(11),8);
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4214); goto B4214 end else begin D.Step(4176); goto B4176 end;
  B4176:
    v1 := D.ExternalWord(D.Target(1),8);
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.ExternalWord(D.Target(11),6);
    v6 := D.ExternalWord(D.Target(11),7);
    D.ResultWord(v4);
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4190;
    D.IndirectCall();
    Exit;
  B4190:
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(4192); goto B4192 end;
  B4192:
    v1 := D.ExternalWord(D.Target(11),6);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.ExternalWord(D.Target(11),7);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Bytes[D.ByteIndex(v1,v2)];
    if v4=0 then begin D.Step(4208); goto B4208 end else begin D.Step(4203); goto B4203 end;
  B4203:
    v1 := D.Check(D.Frame^+7);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4192); goto B4192 end;
  B4208:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.ExternalAddress(D.Target(11),8)] := v2;
    begin D.Step(4214); goto B4214 end;
  B4214:
    v1 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(9);
    PC := 4220;
    D.Invoke(D.Target(2),8);
    Exit;
  B4220:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+2)] := 70;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.Words[D.Check(Int64(v2)+4)] := v5;
    v6 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v6)+6)] := 2147483520;
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v7)+3)] := 2147483520;
    v8 := D.Words[D.Check(D.Frame^+6)];
    v9 := -(1);
    D.Words[D.Check(Int64(v8)+7)] := v9;
    v10 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v10)+1)] := 0;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := LongInt(Int64(v11) + (5));
    D.ResultWord(v12);
    D.ResultWord(9);
    PC := 4249;
    D.Invoke(D.Target(2),8);
    Exit;
  B4249:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.Words[D.Check(Int64(v2)+2)] := 4;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.ResultWord(v4);
    D.SaveValues();
    PC := 4259;
    D.Invoke(D.Target(11),2);
    Exit;
  B4259:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+7)] := v2;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    D.Words[D.Check(Int64(v5)+1)] := 0;
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := D.Words[D.Check(Int64(v6)+5)];
    v8 := D.Words[D.Check(D.Frame^+5)];
    v9 := D.Words[D.Check(Int64(v8)+0)];
    v10 := D.Words[D.Check(Int64(v9)+0)];
    D.Words[D.Check(Int64(v7)+0)] := v10;
    v11 := D.Words[D.Check(D.Frame^+6)];
    v12 := D.Words[D.Check(Int64(v11)+5)];
    D.Words[D.Check(Int64(v12)+5)] := 2147483520;
    v13 := D.Words[D.Check(D.Frame^+6)];
    v14 := D.Words[D.Check(Int64(v13)+5)];
    D.Words[D.Check(Int64(v14)+6)] := 2147483520;
    v15 := D.Words[D.Check(D.Frame^+6)];
    v16 := D.Words[D.Check(Int64(v15)+5)];
    D.Words[D.Check(Int64(v16)+4)] := 2147483520;
    v17 := D.Words[D.Check(D.Frame^+6)];
    v18 := D.Words[D.Check(Int64(v17)+5)];
    D.Words[D.Check(Int64(v18)+3)] := 2147483520;
    v19 := D.ExternalWord(D.Target(11),11);
    v20 := D.Words[D.Check(D.Frame^+6)];
    v21 := D.Words[D.Check(Int64(v20)+5)];
    v22 := D.Words[D.Check(Int64(v21)+7)];
    v23 := D.ExternalWord(D.Target(11),12);
    if (v22<0) or (v22>v23) then D.Trap('range');
    v24 := D.Check(Int64(v19)+Int64(v22)*7);
    D.Words[D.Check(Int64(v24)+5)] := 1;
    v25 := D.ExternalWord(D.Target(11),11);
    v26 := D.Words[D.Check(D.Frame^+6)];
    v27 := D.Words[D.Check(Int64(v26)+5)];
    v28 := D.Words[D.Check(Int64(v27)+7)];
    v29 := D.ExternalWord(D.Target(11),12);
    if (v28<0) or (v28>v29) then D.Trap('range');
    v30 := D.Check(Int64(v25)+Int64(v28)*7);
    D.Words[D.Check(Int64(v30)+0)] := 0;
    v31 := D.ExternalWord(D.Target(11),13);
    v32 := D.Words[D.Check(D.Frame^+6)];
    v33 := D.Words[D.Check(Int64(v32)+5)];
    v34 := D.Words[D.Check(Int64(v33)+7)];
    v35 := D.ExternalWord(D.Target(11),14);
    if (v34<0) or (v34>v35) then D.Trap('range');
    v36 := D.Words[D.Check(D.Frame^+5)];
    v37 := D.Words[D.Check(Int64(v36)+0)];
    v38 := D.Words[D.Check(Int64(v37)+0)];
    D.Words[D.Check(Int64(v31)+(v34))] := v38;
    v39 := D.Words[D.Check(D.Frame^+5)];
    v40 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v39)+0)] := v40;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B4333, B4343, B4347, B4365, B4376, B4395, B4404, B4420, B4433, B4444, B4446, B4456, B4465, B4467, B4474;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4333: goto B4333;
      4343: goto B4343;
      4347: goto B4347;
      4365: goto B4365;
      4376: goto B4376;
      4395: goto B4395;
      4404: goto B4404;
      4420: goto B4420;
      4433: goto B4433;
      4444: goto B4444;
      4446: goto B4446;
      4456: goto B4456;
      4465: goto B4465;
      4467: goto B4467;
      4474: goto B4474;
    else D.Trap('invalid continuation') end;
  B4333:
    D.SaveValues();
    D.Reserve(1);
    D.Words[D.Global(5)] := 1;
    v1 := D.Check(D.Frame^+7);
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 4343;
    D.Enter(21,D.Frame^);
    Exit;
  B4343:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4347;
    D.Invoke(D.Target(12),1);
    Exit;
  B4347:
    v1 := D.ExternalAddress(D.Target(13),3);
    v2 := D.ExternalAddress(D.Target(13),4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(11),2);
    v5 := D.Words[D.Check(Int64(v4)+0)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v5);
    D.ResultWord(4);
    PC := 4365;
    D.Invoke(D.Target(2),10);
    Exit;
  B4365:
    D.Words[D.Check(D.Frame^+8)] := 0;
    v1 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := Ord(v1 >= 0);
    if v2=0 then begin D.Step(4395); goto B4395 end else begin D.Step(4376); goto B4376 end;
  B4376:
    v1 := D.ExternalWord(D.Target(13),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(13),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 2147483520;
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := LongInt(Int64(v4) + (1));
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Words[D.Check(D.Frame^+9)];
    v7 := Ord(v5 > v6);
    if v7=0 then begin D.Step(4376); goto B4376 end else begin D.Step(4395); goto B4395 end;
  B4395:
    D.Words[D.Global(4)] := 2;
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := Ord(v2 = v3);
    D.ResultWord(v1);
    D.ResultWord(v4);
    PC := 4404;
    D.Invoke(D.Target(14),1);
    Exit;
  B4404:
    D.Words[D.Global(2)] := 2147483520;
    v1 := D.Global(2);
    D.Words[D.Global(3)] := v1;
    D.Words[D.Check(D.Frame^+8)] := 0;
    v2 := D.ExternalWord(D.Target(13),4);
    D.Words[D.Check(D.Frame^+9)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(4465); goto B4465 end else begin D.Step(4420); goto B4420 end;
  B4420:
    v1 := D.ExternalWord(D.Target(13),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(13),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(4446); goto B4446 end else begin D.Step(4433); goto B4433 end;
  B4433:
    v1 := D.Pool()+208;
    v2 := D.Reserve(0);
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.Store(v3);
    D.ResultWord(v1);
    D.ResultWord(30);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 4444;
    D.Enter(1,D.Frame^);
    Exit;
  B4444:
    D.Release(1);
    begin D.Step(4446); goto B4446 end;
  B4446:
    v1 := D.ExternalWord(D.Target(13),3);
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.ExternalWord(D.Target(13),4);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v4);
    PC := 4456;
    D.Enter(4,D.Frame^);
    Exit;
  B4456:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+8)] := v2;
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(4420); goto B4420 end else begin D.Step(4465); goto B4465 end;
  B4465:
    v1 := D.Words[D.Global(2)];
    D.ResultWord(v1);
    PC := 4467;
    D.Enter(5,D.Frame^);
    Exit;
  B4467:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v3 = v4);
    D.ResultWord(v5);
    PC := 4474;
    D.Enter(11,D.Frame^);
    Exit;
  B4474:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B4475, B4486, B4490;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4475: goto B4475;
      4486: goto B4486;
      4490: goto B4490;
    else D.Trap('invalid continuation') end;
  B4475:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Global(5)] := 0;
    v3 := D.Check(D.Frame^+5);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4486;
    D.Enter(21,D.Frame^);
    Exit;
  B4486:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4490;
    D.Invoke(D.Target(12),1);
    Exit;
  B4490:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B4491, B4516, B4537, B4553, B4572, B4587, B4608, B4628, B4647, B4668;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4491: goto B4491;
      4516: goto B4516;
      4537: goto B4537;
      4553: goto B4553;
      4572: goto B4572;
      4587: goto B4587;
      4608: goto B4608;
      4628: goto B4628;
      4647: goto B4647;
      4668: goto B4668;
    else D.Trap('invalid continuation') end;
  B4491:
    D.Words[D.ExternalAddress(D.Target(13),5)] := 2147483520;
    D.Words[D.ExternalAddress(D.Target(11),21)] := 0;
    v1 := D.ExternalAddress(D.Target(11),9);
    v2 := D.ExternalAddress(D.Target(11),10);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(16);
    PC := 4516;
    D.Invoke(D.Target(2),10);
    Exit;
  B4516:
    D.Words[D.ExternalAddress(D.Target(11),22)] := 0;
    v1 := D.ExternalAddress(D.Target(11),11);
    v2 := D.ExternalAddress(D.Target(11),12);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(28);
    PC := 4537;
    D.Invoke(D.Target(2),10);
    Exit;
  B4537:
    v1 := D.ExternalAddress(D.Target(11),13);
    v2 := D.ExternalAddress(D.Target(11),14);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(4);
    PC := 4553;
    D.Invoke(D.Target(2),10);
    Exit;
  B4553:
    D.Words[D.ExternalAddress(D.Target(11),23)] := 0;
    v1 := D.ExternalAddress(D.Target(11),15);
    v2 := D.ExternalAddress(D.Target(11),16);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(12);
    PC := 4572;
    D.Invoke(D.Target(2),10);
    Exit;
  B4572:
    v1 := D.ExternalAddress(D.Target(11),17);
    v2 := D.ExternalAddress(D.Target(11),18);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(4);
    PC := 4587;
    D.Invoke(D.Target(2),10);
    Exit;
  B4587:
    D.Words[D.ExternalAddress(D.Target(11),24)] := 0;
    v1 := D.ExternalAddress(D.Target(11),19);
    v2 := D.ExternalAddress(D.Target(11),20);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(20);
    D.ResultWord(40);
    PC := 4608;
    D.Invoke(D.Target(2),10);
    Exit;
  B4608:
    D.Words[D.ExternalAddress(D.Target(11),8)] := 0;
    v1 := D.ExternalAddress(D.Target(11),6);
    v2 := D.ExternalAddress(D.Target(11),7);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(100);
    D.ResultWord(1);
    PC := 4628;
    D.Invoke(D.Target(2),10);
    Exit;
  B4628:
    D.Words[D.ExternalAddress(D.Target(11),5)] := 0;
    v1 := D.ExternalAddress(D.Target(11),3);
    v2 := D.ExternalAddress(D.Target(11),4);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    D.ResultWord(12);
    PC := 4647;
    D.Invoke(D.Target(2),10);
    Exit;
  B4647:
    D.Words[D.ExternalAddress(D.Target(10),4)] := 0;
    v1 := D.ExternalAddress(D.Target(10),2);
    v2 := D.ExternalAddress(D.Target(10),3);
    v3 := -(1);
    D.Words[D.Check(Int64(v2)+0)] := v3;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1000);
    D.ResultWord(1);
    PC := 4668;
    D.Invoke(D.Target(2),10);
    Exit;
  B4668:
    v1 := D.Token(0,22);
    D.Words[D.ExternalAddress(D.Target(1),4)] := v1;
    v2 := D.Token(0,23);
    D.Words[D.ExternalAddress(D.Target(1),3)] := v2;
    v3 := D.Token(0,8);
    D.Words[D.ExternalAddress(D.Target(1),5)] := v3;
    v4 := D.Token(0,6);
    D.Words[D.ExternalAddress(D.Target(1),6)] := v4;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B4693;
  var v1, v2: LongInt;
  begin
    case PC of
      4693: goto B4693;
    else D.Trap('invalid continuation') end;
  B4693:
    D.Words[D.Global(2)] := 2147483520;
    D.Words[D.Global(3)] := 2147483520;
    D.Words[D.Global(7)] := 2147483520;
    v1 := -(1);
    D.Words[D.Global(8)] := v1;
    v2 := D.Token(0,24);
    D.Words[D.ExternalAddress(D.Target(1),2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    100..119: Routine1;
    120..178: Routine2;
    179..217: Routine3;
    218..399: Routine4;
    400..505: Routine5;
    506..552: Routine7;
    553..1101: Routine6;
    1102..1406: Routine8;
    1409..1528: Routine9;
    1529..1770: Routine10;
    1771..1789: Routine12;
    1792..1823: Routine13;
    1824..1888: Routine14;
    1889..1917: Routine15;
    1921..1965: Routine16;
    1966..2013: Routine17;
    2014..2108: Routine18;
    2109..2141: Routine19;
    2142..2179: Routine20;
    2180..2933: Routine11;
    2936..3538: Routine11_1;
    3557..4048: Routine11_2;
    4049..4259: Routine21;
    4333..4474: Routine22;
    4475..4490: Routine23;
    4491..4668: Routine24;
    4693..4693: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
