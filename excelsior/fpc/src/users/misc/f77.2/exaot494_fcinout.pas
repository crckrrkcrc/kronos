unit ExAot494_fcInOut;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from f77.2/fcInOut.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init494(var Image: TCodeModule);
procedure Run494(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init494(var Image: TCodeModule);
  const DataBytes: array[0..1343] of Byte = (
    102,99,73,110,79,117,116,0,102,3,0,0,106,3,0,0,111,3,0,0,111,3,0,0,111,3,0,0,91,3,0,0,
    111,3,0,0,98,3,0,0,111,3,0,0,111,3,0,0,111,3,0,0,111,3,0,0,111,3,0,0,111,3,0,0,
    94,3,0,0,111,3,0,0,111,3,0,0,111,3,0,0,88,3,0,0,135,3,0,0,45,3,0,0,193,3,0,0,
    199,3,0,0,206,3,0,0,213,3,0,0,245,3,0,0,252,3,0,0,109,4,0,0,115,4,0,0,122,4,0,0,
    129,4,0,0,144,4,0,0,151,4,0,0,52,4,0,0,58,4,0,0,64,4,0,0,70,4,0,0,80,4,0,0,
    86,4,0,0,67,5,0,0,73,5,0,0,80,5,0,0,87,5,0,0,104,5,0,0,111,5,0,0,4,5,0,0,
    10,5,0,0,16,5,0,0,22,5,0,0,38,5,0,0,44,5,0,0,154,11,0,0,98,11,0,0,111,11,0,0,
    154,11,0,0,154,11,0,0,15,11,0,0,28,11,0,0,154,11,0,0,154,11,0,0,188,10,0,0,201,10,0,0,
    154,11,0,0,137,13,0,0,142,13,0,0,173,13,0,0,173,13,0,0,173,13,0,0,173,13,0,0,173,13,0,0,
    147,13,0,0,173,13,0,0,152,13,0,0,157,13,0,0,173,13,0,0,173,13,0,0,173,13,0,0,173,13,0,0,
    173,13,0,0,162,13,0,0,173,13,0,0,173,13,0,0,167,13,0,0,101,14,0,0,106,14,0,0,206,14,0,0,
    201,14,0,0,206,14,0,0,206,14,0,0,206,14,0,0,85,14,0,0,206,14,0,0,90,14,0,0,146,14,0,0,
    206,14,0,0,206,14,0,0,206,14,0,0,206,14,0,0,206,14,0,0,111,14,0,0,206,14,0,0,206,14,0,0,
    95,14,0,0,206,14,0,0,82,14,0,0,206,14,0,0,59,14,0,0,68,15,0,0,73,15,0,0,73,15,0,0,
    73,15,0,0,73,15,0,0,73,15,0,0,73,15,0,0,64,15,0,0,73,15,0,0,73,15,0,0,73,15,0,0,
    73,15,0,0,73,15,0,0,73,15,0,0,73,15,0,0,73,15,0,0,58,15,0,0,73,15,0,0,55,15,0,0,
    73,15,0,0,32,15,0,0,136,16,0,0,141,16,0,0,176,16,0,0,196,16,0,0,201,16,0,0,156,16,0,0,
    186,16,0,0,126,16,0,0,201,16,0,0,110,16,0,0,151,16,0,0,201,16,0,0,171,16,0,0,166,16,0,0,
    181,16,0,0,161,16,0,0,146,16,0,0,201,16,0,0,131,16,0,0,201,16,0,0,191,16,0,0,97,16,0,0,
    201,16,0,0,74,16,0,0,71,17,0,0,76,17,0,0,76,17,0,0,76,17,0,0,76,17,0,0,76,17,0,0,
    76,17,0,0,67,17,0,0,76,17,0,0,76,17,0,0,76,17,0,0,76,17,0,0,76,17,0,0,76,17,0,0,
    76,17,0,0,76,17,0,0,76,17,0,0,76,17,0,0,64,17,0,0,76,17,0,0,41,17,0,0,222,17,0,0,
    227,17,0,0,227,17,0,0,227,17,0,0,227,17,0,0,227,17,0,0,227,17,0,0,218,17,0,0,227,17,0,0,
    227,17,0,0,227,17,0,0,227,17,0,0,227,17,0,0,227,17,0,0,227,17,0,0,227,17,0,0,227,17,0,0,
    227,17,0,0,215,17,0,0,227,17,0,0,192,17,0,0,117,18,0,0,122,18,0,0,122,18,0,0,122,18,0,0,
    122,18,0,0,122,18,0,0,122,18,0,0,113,18,0,0,122,18,0,0,122,18,0,0,122,18,0,0,122,18,0,0,
    122,18,0,0,122,18,0,0,122,18,0,0,122,18,0,0,122,18,0,0,122,18,0,0,110,18,0,0,122,18,0,0,
    87,18,0,0,217,21,0,0,196,22,0,0,212,22,0,0,212,22,0,0,212,22,0,0,227,21,0,0,212,22,0,0,
    244,21,0,0,6,22,0,0,212,22,0,0,24,22,0,0,42,22,0,0,212,22,0,0,60,22,0,0,76,22,0,0,
    212,22,0,0,142,22,0,0,212,22,0,0,101,22,0,0,101,22,0,0,101,22,0,0,212,22,0,0,151,22,0,0,
    160,22,0,0,169,22,0,0,178,22,0,0,187,22,0,0,212,22,0,0,212,22,0,0,212,22,0,0,212,22,0,0,
    212,22,0,0,94,22,0,0,151,20,0,0,186,21,0,0,190,21,0,0,59,21,0,0,190,21,0,0,162,20,0,0,
    190,21,0,0,180,20,0,0,199,20,0,0,190,21,0,0,218,20,0,0,237,20,0,0,190,21,0,0,0,21,0,0,
    17,21,0,0,190,21,0,0,190,21,0,0,47,21,0,0,190,21,0,0,190,21,0,0,190,21,0,0,36,21,0,0,
    98,21,0,0,117,21,0,0,175,21,0,0,136,21,0,0,155,21,0,0,138,23,0,0,152,12,0,0,210,12,0,0,
    44,13,0,0,18,14,0,0,245,14,0,0,33,16,0,0,3,17,0,0,49,18,0,0,154,17,0,0,28,23,0,0,
    188,0,0,0,236,0,0,0,93,1,0,0,244,1,0,0,46,2,0,0,74,2,0,0,132,2,0,0,198,2,0,0,
    235,2,0,0,16,3,0,0,157,3,0,0,15,4,0,0,165,4,0,0,125,5,0,0,14,6,0,0,196,5,0,0,
    45,10,0,0,86,10,0,0,130,10,0,0,163,11,0,0,103,13,0,0,174,13,0,0,234,13,0,0,134,15,0,0,
    160,15,0,0,203,15,0,0,246,15,0,0,200,18,0,0,226,18,0,0,237,18,0,0,33,19,0,0,69,19,0,0,
    117,19,0,0,161,19,0,0,164,19,0,0,65,20,0,0,11,0,0,0,21,0,0,0,7,0,0,0,5,0,0,0,
    6,0,0,0,5,0,0,0,5,0,0,0,5,0,0,0,4,0,0,0,5,0,0,0,3,0,0,0,5,0,0,0);

  begin with Image do begin
    Name := 'fcInOut'; Path := Name+'.pas';
    Pool := 277; Procs := 47; Code := Procs;
    Multi := 6; Extra := 46;
    Globals := 26; SetLength(Imports,10);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 721;
    Imports[1].Target := 492;
    Imports[2].Target := 719;
    Imports[3].Target := 710;
    Imports[4].Target := 709;
    Imports[5].Target := 720;
    Imports[6].Target := 708;
    Imports[7].Target := 498;
    Imports[8].Target := 495;
    Imports[9].Target := 718;
  end end;

procedure Run494(var PC: Integer; const D: TDirectContext);
  procedure Routine11;
  label B188, B191, B199, B203, B205, B210, B217, B226, B228, B232, B234;
  var v1, v2: LongInt;
  begin
    case PC of
      188: goto B188;
      191: goto B191;
      199: goto B199;
      203: goto B203;
      205: goto B205;
      210: goto B210;
      217: goto B217;
      226: goto B226;
      228: goto B228;
      232: goto B232;
      234: goto B234;
    else D.Trap('invalid continuation') end;
  B188:
    PC := 191;
    D.Invoke(D.Target(1),1);
    Exit;
  B191:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 54);
    if v2=0 then begin D.Step(205); goto B205 end else begin D.Step(199); goto B199 end;
  B199:
    D.ResultWord(4);
    PC := 203;
    D.Invoke(D.Target(1),9);
    Exit;
  B203:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B205:
    v1 := D.ExternalWord(D.Target(1),2);
    if v1<>0 then begin D.ResultWord(1); begin D.Step(226); goto B226 end end else begin D.Step(210); goto B210 end;
  B210:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := Ord(v1 < 1);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(226); goto B226 end end else begin D.Step(217); goto B217 end;
  B217:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := Ord(v1 > 99999);
    D.ResultWord(v2);
    begin D.Step(226); goto B226 end;
  B226:
    v1 := D.Argument();
    if v1=0 then begin D.Step(234); goto B234 end else begin D.Step(228); goto B228 end;
  B228:
    D.ResultWord(4);
    PC := 232;
    D.Invoke(D.Target(1),9);
    Exit;
  B232:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B234:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B236, B250, B256, B261, B263, B272, B277, B279, B284, B290, B294, B296, B302, B307, B309, B315, B321, B327, B331, B333, B338, B340, B345, B347;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      236: goto B236;
      250: goto B250;
      256: goto B256;
      261: goto B261;
      263: goto B263;
      272: goto B272;
      277: goto B277;
      279: goto B279;
      284: goto B284;
      290: goto B290;
      294: goto B294;
      296: goto B296;
      302: goto B302;
      307: goto B307;
      309: goto B309;
      315: goto B315;
      321: goto B321;
      327: goto B327;
      331: goto B331;
      333: goto B333;
      338: goto B338;
      340: goto B340;
      345: goto B345;
      347: goto B347;
    else D.Trap('invalid continuation') end;
  B236:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 21);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := Ord(v4 = 58);
    if v5=0 then begin D.Step(263); goto B263 end else begin D.Step(250); goto B250 end;
  B250:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 9;
    PC := 256;
    D.Invoke(D.Target(1),1);
    Exit;
  B256:
    v1 := -(1);
    D.ResultWord(v1);
    PC := 261;
    D.Invoke(D.Target(5),40);
    Exit;
  B261:
    begin D.Step(347); goto B347 end;
  B263:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 272;
    D.Invoke(D.Target(4),1);
    Exit;
  B272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(279); goto B279 end else begin D.Step(277); goto B277 end;
  B277:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B279:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(309); goto B309 end else begin D.Step(284); goto B284 end;
  B284:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 4);
    if v3=0 then begin D.Step(296); goto B296 end else begin D.Step(290); goto B290 end;
  B290:
    D.ResultWord(14);
    PC := 294;
    D.Invoke(D.Target(1),9);
    Exit;
  B294:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B296:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(347); goto B347 end else begin D.Step(302); goto B302 end;
  B302:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 307;
    D.Invoke(D.Target(5),40);
    Exit;
  B307:
    begin D.Step(347); goto B347 end;
  B309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(340); goto B340 end else begin D.Step(315); goto B315 end;
  B315:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 < 3);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(331); goto B331 end end else begin D.Step(321); goto B321 end;
  B321:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 6);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(331); goto B331 end end else begin D.Step(327); goto B327 end;
  B327:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 7);
    D.ResultWord(v3);
    begin D.Step(331); goto B331 end;
  B331:
    v1 := D.Argument();
    if v1=0 then begin D.Step(347); goto B347 end else begin D.Step(333); goto B333 end;
  B333:
    D.ResultWord(53);
    PC := 338;
    D.Invoke(D.Target(1),9);
    Exit;
  B338:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B340:
    D.ResultWord(27);
    PC := 345;
    D.Invoke(D.Target(1),9);
    Exit;
  B345:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B347:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B349, B362, B368, B370, B378, B385, B401, B408, B417, B419, B423, B426, B428, B431, B433, B442, B447, B449, B454, B460, B464, B466, B473, B479, B485, B489, B491, B496, B498;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      349: goto B349;
      362: goto B362;
      368: goto B368;
      370: goto B370;
      378: goto B378;
      385: goto B385;
      401: goto B401;
      408: goto B408;
      417: goto B417;
      419: goto B419;
      423: goto B423;
      426: goto B426;
      428: goto B428;
      431: goto B431;
      433: goto B433;
      442: goto B442;
      447: goto B447;
      449: goto B449;
      454: goto B454;
      460: goto B460;
      464: goto B464;
      466: goto B466;
      473: goto B473;
      479: goto B479;
      485: goto B485;
      489: goto B489;
      491: goto B491;
      496: goto B496;
      498: goto B498;
    else D.Trap('invalid continuation') end;
  B349:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Global(2);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 8);
    v4 := D.ExternalWord(D.Target(1),8);
    v5 := Ord(v4 = 58);
    if v5=0 then begin D.Step(370); goto B370 end else begin D.Step(362); goto B362 end;
  B362:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 9;
    PC := 368;
    D.Invoke(D.Target(1),1);
    Exit;
  B368:
    begin D.Step(498); goto B498 end;
  B370:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 54);
    if v2=0 then begin D.Step(433); goto B433 end else begin D.Step(378); goto B378 end;
  B378:
    v1 := D.ExternalWord(D.Target(1),2);
    v2 := Ord(v1 <> 5);
    if v2=0 then begin D.Step(433); goto B433 end else begin D.Step(385); goto B385 end;
  B385:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+1)] := 2;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    v5 := D.ExternalWord(D.Target(1),2);
    if v5<>0 then begin D.ResultWord(1); begin D.Step(417); goto B417 end end else begin D.Step(401); goto B401 end;
  B401:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := Ord(v1 < 0);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(417); goto B417 end end else begin D.Step(408); goto B408 end;
  B408:
    v1 := D.ExternalWord(D.Target(1),3);
    v2 := Ord(v1 > 99999);
    D.ResultWord(v2);
    begin D.Step(417); goto B417 end;
  B417:
    v1 := D.Argument();
    if v1=0 then begin D.Step(428); goto B428 end else begin D.Step(419); goto B419 end;
  B419:
    D.ResultWord(4);
    PC := 423;
    D.Invoke(D.Target(1),9);
    Exit;
  B423:
    PC := 426;
    D.Invoke(D.Target(1),1);
    Exit;
  B426:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B428:
    PC := 431;
    D.Invoke(D.Target(1),1);
    Exit;
  B431:
    begin D.Step(498); goto B498 end;
  B433:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 442;
    D.Invoke(D.Target(4),1);
    Exit;
  B442:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(449); goto B449 end else begin D.Step(447); goto B447 end;
  B447:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B449:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(473); goto B473 end else begin D.Step(454); goto B454 end;
  B454:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(466); goto B466 end else begin D.Step(460); goto B460 end;
  B460:
    D.ResultWord(14);
    PC := 464;
    D.Invoke(D.Target(1),9);
    Exit;
  B464:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v2;
    begin D.Step(498); goto B498 end;
  B473:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(491); goto B491 end else begin D.Step(479); goto B479 end;
  B479:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 > 7);
    if v3=0 then begin D.Step(498); goto B498 end else begin D.Step(485); goto B485 end;
  B485:
    D.ResultWord(15);
    PC := 489;
    D.Invoke(D.Target(1),9);
    Exit;
  B489:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B491:
    D.ResultWord(27);
    PC := 496;
    D.Invoke(D.Target(1),9);
    Exit;
  B496:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B498:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B500, B506, B511, B516, B519, B524, B530, B535, B537, B539, B544, B547, B548, B550, B552, B557;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      500: goto B500;
      506: goto B506;
      511: goto B511;
      516: goto B516;
      519: goto B519;
      524: goto B524;
      530: goto B530;
      535: goto B535;
      537: goto B537;
      539: goto B539;
      544: goto B544;
      547: goto B547;
      548: goto B548;
      550: goto B550;
      552: goto B552;
      557: goto B557;
    else D.Trap('invalid continuation') end;
  B500:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    if v2=0 then begin D.Step(516); goto B516 end else begin D.Step(506); goto B506 end;
  B506:
    D.ResultWord(47);
    PC := 511;
    D.Invoke(D.Target(1),9);
    Exit;
  B511:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(516); goto B516 end;
  B516:
    PC := 519;
    D.Invoke(D.Target(1),1);
    Exit;
  B519:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(8)<32) and Odd(Cardinal(v1) shr (8 and 31)));
    if v2=0 then begin D.Step(548); goto B548 end else begin D.Step(524); goto B524 end;
  B524:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 5);
    if v3=0 then begin D.Step(548); goto B548 end else begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.ResultWord(v2);
    PC := 535;
    D.Invoke(D.Target(5),45);
    Exit;
  B535:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 537;
    D.Enter(12,D.Frame^);
    Exit;
  B537:
    v1 := D.Argument();
    if v1=0 then begin D.Step(544); goto B544 end else begin D.Step(539); goto B539 end;
  B539:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(544); goto B544 end;
  B544:
    PC := 547;
    D.Invoke(D.Target(5),46);
    Exit;
  B547:
    D.ReturnFrame();
    Exit;
  B548:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 550;
    D.Enter(12,D.Frame^);
    Exit;
  B550:
    v1 := D.Argument();
    if v1=0 then begin D.Step(557); goto B557 end else begin D.Step(552); goto B552 end;
  B552:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(557); goto B557 end;
  B557:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B558, B563, B568, B573, B576, B578, B580, B585;
  var v1, v2: LongInt;
  begin
    case PC of
      558: goto B558;
      563: goto B563;
      568: goto B568;
      573: goto B573;
      576: goto B576;
      578: goto B578;
      580: goto B580;
      585: goto B585;
    else D.Trap('invalid continuation') end;
  B558:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(8)<32) and Odd(Cardinal(v1) shr (8 and 31)));
    if v2=0 then begin D.Step(573); goto B573 end else begin D.Step(563); goto B563 end;
  B563:
    D.ResultWord(47);
    PC := 568;
    D.Invoke(D.Target(1),9);
    Exit;
  B568:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(573); goto B573 end;
  B573:
    PC := 576;
    D.Invoke(D.Target(1),1);
    Exit;
  B576:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 578;
    D.Enter(13,D.Frame^);
    Exit;
  B578:
    v1 := D.Argument();
    if v1=0 then begin D.Step(585); goto B585 end else begin D.Step(580); goto B580 end;
  B580:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(585); goto B585 end;
  B585:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B586, B592, B597, B602, B610, B614, B619, B625, B631, B638, B643;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      586: goto B586;
      592: goto B592;
      597: goto B597;
      602: goto B602;
      610: goto B610;
      614: goto B614;
      619: goto B619;
      625: goto B625;
      631: goto B631;
      638: goto B638;
      643: goto B643;
    else D.Trap('invalid continuation') end;
  B586:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2=0 then begin D.Step(602); goto B602 end else begin D.Step(592); goto B592 end;
  B592:
    D.ResultWord(47);
    PC := 597;
    D.Invoke(D.Target(1),9);
    Exit;
  B597:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(602); goto B602 end;
  B602:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 17);
    PC := 610;
    D.Invoke(D.Target(1),1);
    Exit;
  B610:
    v1 := D.Words[D.Global(5)];
    D.ResultWord(v1);
    PC := 614;
    D.Invoke(D.Target(4),8);
    Exit;
  B614:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(625); goto B625 end else begin D.Step(619); goto B619 end;
  B619:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    D.ReturnFrame();
    Exit;
  B625:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 2);
    if v3=0 then begin D.Step(643); goto B643 end else begin D.Step(631); goto B631 end;
  B631:
    v1 := D.Words[D.Global(5)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 638;
    D.Invoke(D.Target(8),2);
    Exit;
  B638:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 643;
    D.Invoke(D.Target(5),32);
    Exit;
  B643:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B644, B649, B654, B659, B666, B670, B676, B682, B687, B693, B697, B704, B709;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      644: goto B644;
      649: goto B649;
      654: goto B654;
      659: goto B659;
      666: goto B666;
      670: goto B670;
      676: goto B676;
      682: goto B682;
      687: goto B687;
      693: goto B693;
      697: goto B697;
      704: goto B704;
      709: goto B709;
    else D.Trap('invalid continuation') end;
  B644:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    if v2=0 then begin D.Step(659); goto B659 end else begin D.Step(649); goto B649 end;
  B649:
    D.ResultWord(47);
    PC := 654;
    D.Invoke(D.Target(1),9);
    Exit;
  B654:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(659); goto B659 end;
  B659:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 10);
    PC := 666;
    D.Invoke(D.Target(1),1);
    Exit;
  B666:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 670;
    D.Invoke(D.Target(4),8);
    Exit;
  B670:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(693); goto B693 end else begin D.Step(676); goto B676 end;
  B676:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(693); goto B693 end else begin D.Step(682); goto B682 end;
  B682:
    D.ResultWord(53);
    PC := 687;
    D.Invoke(D.Target(1),9);
    Exit;
  B687:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    D.ReturnFrame();
    Exit;
  B693:
    v1 := D.Words[D.Global(6)];
    D.ResultWord(v1);
    PC := 697;
    D.Invoke(D.Target(6),3);
    Exit;
  B697:
    v1 := D.Words[D.Global(6)];
    v2 := LongInt(Int64(v1) + (3));
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 704;
    D.Invoke(D.Target(8),2);
    Exit;
  B704:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 709;
    D.Invoke(D.Target(5),32);
    Exit;
  B709:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B710, B715, B720, B725, B730, B732, B738, B743, B746;
  var v1, v2: LongInt;
  begin
    case PC of
      710: goto B710;
      715: goto B715;
      720: goto B720;
      725: goto B725;
      730: goto B730;
      732: goto B732;
      738: goto B738;
      743: goto B743;
      746: goto B746;
    else D.Trap('invalid continuation') end;
  B710:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    if v2=0 then begin D.Step(725); goto B725 end else begin D.Step(715); goto B715 end;
  B715:
    D.ResultWord(47);
    PC := 720;
    D.Invoke(D.Target(1),9);
    Exit;
  B720:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(725); goto B725 end;
  B725:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 3);
    PC := 730;
    D.Enter(11,D.Frame^);
    Exit;
  B730:
    v1 := D.Argument();
    if v1=0 then begin D.Step(738); goto B738 end else begin D.Step(732); goto B732 end;
  B732:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(8)] := v1;
    begin D.Step(743); goto B743 end;
  B738:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(743); goto B743 end;
  B743:
    PC := 746;
    D.Invoke(D.Target(1),1);
    Exit;
  B746:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B747, B752, B757, B762, B767, B769, B775, B780, B783;
  var v1, v2: LongInt;
  begin
    case PC of
      747: goto B747;
      752: goto B752;
      757: goto B757;
      762: goto B762;
      767: goto B767;
      769: goto B769;
      775: goto B775;
      780: goto B780;
      783: goto B783;
    else D.Trap('invalid continuation') end;
  B747:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    if v2=0 then begin D.Step(762); goto B762 end else begin D.Step(752); goto B752 end;
  B752:
    D.ResultWord(47);
    PC := 757;
    D.Invoke(D.Target(1),9);
    Exit;
  B757:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(762); goto B762 end;
  B762:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 4);
    PC := 767;
    D.Enter(11,D.Frame^);
    Exit;
  B767:
    v1 := D.Argument();
    if v1=0 then begin D.Step(775); goto B775 end else begin D.Step(769); goto B769 end;
  B769:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Global(9)] := v1;
    begin D.Step(780); goto B780 end;
  B775:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(780); goto B780 end;
  B780:
    PC := 783;
    D.Invoke(D.Target(1),1);
    Exit;
  B783:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B784, B796, B801, B810, B813, B817, B822, B824, B826, B830, B835, B838, B841, B843, B845, B849, B854, B856, B857, B859, B860, B862, B864, B866, B868, B870, B872, B874, B876, B878, B879, B884, B887, B892, B903, B910, B915, B920;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      784: goto B784;
      796: goto B796;
      801: goto B801;
      810: goto B810;
      813: goto B813;
      817: goto B817;
      822: goto B822;
      824: goto B824;
      826: goto B826;
      830: goto B830;
      835: goto B835;
      838: goto B838;
      841: goto B841;
      843: goto B843;
      845: goto B845;
      849: goto B849;
      854: goto B854;
      856: goto B856;
      857: goto B857;
      859: goto B859;
      860: goto B860;
      862: goto B862;
      864: goto B864;
      866: goto B866;
      868: goto B868;
      870: goto B870;
      872: goto B872;
      874: goto B874;
      876: goto B876;
      878: goto B878;
      879: goto B879;
      884: goto B884;
      887: goto B887;
      892: goto B892;
      903: goto B903;
      910: goto B910;
      915: goto B915;
      920: goto B920;
    else D.Trap('invalid continuation') end;
  B784:
    D.Reserve(5);
    v1 := D.Pool()+2;
    D.Words[D.Check(D.Frame^+8)] := v1;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 0;
    begin D.Step(796); goto B796 end;
  B796:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 801;
    D.Invoke(D.Target(1),15);
    Exit;
  B801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := Ord((v2>=0) and (v2<=20));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(878); goto B878 end else begin D.Step(810); goto B810 end;
  B810:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(830); goto B830 end else begin D.Step(817); goto B817 end;
  B817:
    D.Words[D.Check(D.Frame^+6)] := 1;
    PC := 822;
    D.Invoke(D.Target(1),1);
    Exit;
  B822:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 824;
    D.Enter(12,D.Frame^);
    Exit;
  B824:
    v1 := D.Argument();
    if v1=0 then begin D.Step(892); goto B892 end else begin D.Step(826); goto B826 end;
  B826:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(892); goto B892 end;
  B830:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(849); goto B849 end else begin D.Step(835); goto B835 end;
  B835:
    v1 := D.Words[D.Check(D.Frame^+6)];
    if v1=0 then begin D.Step(849); goto B849 end else begin D.Step(838); goto B838 end;
  B838:
    PC := 841;
    D.Invoke(D.Target(1),1);
    Exit;
  B841:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 843;
    D.Enter(13,D.Frame^);
    Exit;
  B843:
    v1 := D.Argument();
    if v1=0 then begin D.Step(892); goto B892 end else begin D.Step(845); goto B845 end;
  B845:
    D.Words[D.Check(D.Frame^+7)] := 1;
    begin D.Step(892); goto B892 end;
  B849:
    D.ResultWord(41);
    PC := 854;
    D.Invoke(D.Target(1),9);
    Exit;
  B854:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B856:
    PC := 857;
    D.Enter(14,D.Frame^);
    Exit;
  B857:
    begin D.Step(892); goto B892 end;
  B859:
    PC := 860;
    D.Enter(15,D.Frame^);
    Exit;
  B860:
    begin D.Step(892); goto B892 end;
  B862:
    PC := 864;
    D.Enter(16,D.Frame^);
    Exit;
  B864:
    begin D.Step(892); goto B892 end;
  B866:
    PC := 868;
    D.Enter(17,D.Frame^);
    Exit;
  B868:
    begin D.Step(892); goto B892 end;
  B870:
    PC := 872;
    D.Enter(18,D.Frame^);
    Exit;
  B872:
    begin D.Step(892); goto B892 end;
  B874:
    PC := 876;
    D.Enter(19,D.Frame^);
    Exit;
  B876:
    begin D.Step(892); goto B892 end;
  B878:
    v1 := D.Argument();
    begin D.Step(879); goto B879 end;
  B879:
    D.ResultWord(46);
    PC := 884;
    D.Invoke(D.Target(1),9);
    Exit;
  B884:
    PC := 887;
    D.Invoke(D.Target(1),1);
    Exit;
  B887:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(892); goto B892 end;
  B892:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(1),8);
    v3 := Ord(v2 <> 46);
    if v3=0 then begin D.Step(796); goto B796 end else begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(920); goto B920 end else begin D.Step(910); goto B910 end;
  B910:
    D.ResultWord(40);
    PC := 915;
    D.Invoke(D.Target(1),9);
    Exit;
  B915:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 23);
    begin D.Step(920); goto B920 end;
  B920:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(23)<32) and Odd(Cardinal(v1) shr (23 and 31)));
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B925, B935, B940, B941, B947, B951, B958, B961, B966, B967, B973, B974, B980, B981, B987, B991, B997, B1001, B1007, B1012, B1013, B1019, B1020, B1026, B1036, B1037;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      925: goto B925;
      935: goto B935;
      940: goto B940;
      941: goto B941;
      947: goto B947;
      951: goto B951;
      958: goto B958;
      961: goto B961;
      966: goto B966;
      967: goto B967;
      973: goto B973;
      974: goto B974;
      980: goto B980;
      981: goto B981;
      987: goto B987;
      991: goto B991;
      997: goto B997;
      1001: goto B1001;
      1007: goto B1007;
      1012: goto B1012;
      1013: goto B1013;
      1019: goto B1019;
      1020: goto B1020;
      1026: goto B1026;
      1036: goto B1036;
      1037: goto B1037;
    else D.Trap('invalid continuation') end;
  B925:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+23;
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Global(12)];
    if v3=0 then begin D.Step(941); goto B941 end else begin D.Step(935); goto B935 end;
  B935:
    D.ResultWord(53);
    PC := 940;
    D.Invoke(D.Target(1),9);
    Exit;
  B940:
    D.ReturnFrame();
    Exit;
  B941:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(951); goto B951 end else begin D.Step(947); goto B947 end;
  B947:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 951;
    D.Invoke(D.Target(6),14);
    Exit;
  B951:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1037); goto B1037 end else begin D.Step(958); goto B958 end;
  B958:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B961:
    D.ResultWord(1);
    D.ResultWord(14);
    PC := 966;
    D.Invoke(D.Target(5),41);
    Exit;
  B966:
    D.ReturnFrame();
    Exit;
  B967:
    D.ResultWord(1);
    D.ResultWord(17);
    PC := 973;
    D.Invoke(D.Target(5),41);
    Exit;
  B973:
    D.ReturnFrame();
    Exit;
  B974:
    D.ResultWord(1);
    D.ResultWord(17);
    PC := 980;
    D.Invoke(D.Target(5),41);
    Exit;
  B980:
    D.ReturnFrame();
    Exit;
  B981:
    v1 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 987;
    D.Invoke(D.Target(8),2);
    Exit;
  B987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 991;
    D.Invoke(D.Target(5),32);
    Exit;
  B991:
    D.ResultWord(1);
    D.ResultWord(17);
    PC := 997;
    D.Invoke(D.Target(5),41);
    Exit;
  B997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 1001;
    D.Invoke(D.Target(5),33);
    Exit;
  B1001:
    D.ResultWord(1);
    D.ResultWord(17);
    PC := 1007;
    D.Invoke(D.Target(5),41);
    Exit;
  B1007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1012;
    D.Invoke(D.Target(8),3);
    Exit;
  B1012:
    D.ReturnFrame();
    Exit;
  B1013:
    D.ResultWord(1);
    D.ResultWord(19);
    PC := 1019;
    D.Invoke(D.Target(5),41);
    Exit;
  B1019:
    D.ReturnFrame();
    Exit;
  B1020:
    D.ResultWord(1);
    D.ResultWord(20);
    PC := 1026;
    D.Invoke(D.Target(5),41);
    Exit;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 1036;
    D.Invoke(D.Target(8),5);
    Exit;
  B1036:
    D.ReturnFrame();
    Exit;
  B1037:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B1039, B1056, B1062, B1066, B1073, B1076, B1081, B1082, B1087, B1088, B1093, B1094, B1098, B1103, B1104, B1109, B1110, B1115, B1120, B1121, B1123, B1130, B1133, B1138, B1139, B1145, B1146, B1152, B1153, B1157, B1161, B1167, B1168, B1174, B1175, B1181, B1186, B1187;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      1039: goto B1039;
      1056: goto B1056;
      1062: goto B1062;
      1066: goto B1066;
      1073: goto B1073;
      1076: goto B1076;
      1081: goto B1081;
      1082: goto B1082;
      1087: goto B1087;
      1088: goto B1088;
      1093: goto B1093;
      1094: goto B1094;
      1098: goto B1098;
      1103: goto B1103;
      1104: goto B1104;
      1109: goto B1109;
      1110: goto B1110;
      1115: goto B1115;
      1120: goto B1120;
      1121: goto B1121;
      1123: goto B1123;
      1130: goto B1130;
      1133: goto B1133;
      1138: goto B1138;
      1139: goto B1139;
      1145: goto B1145;
      1146: goto B1146;
      1152: goto B1152;
      1153: goto B1153;
      1157: goto B1157;
      1161: goto B1161;
      1167: goto B1167;
      1168: goto B1168;
      1174: goto B1174;
      1175: goto B1175;
      1181: goto B1181;
      1186: goto B1186;
      1187: goto B1187;
    else D.Trap('invalid continuation') end;
  B1039:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+29;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Pool()+35;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Global(12)];
    if v5=0 then begin D.Step(1123); goto B1123 end else begin D.Step(1056); goto B1056 end;
  B1056:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 <> 5);
    if v3=0 then begin D.Step(1066); goto B1066 end else begin D.Step(1062); goto B1062 end;
  B1062:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1066;
    D.Invoke(D.Target(6),3);
    Exit;
  B1066:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1073); goto B1073 end;
  B1073:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1076:
    D.ResultWord(1);
    D.ResultWord(6);
    PC := 1081;
    D.Invoke(D.Target(5),41);
    Exit;
  B1081:
    D.ReturnFrame();
    Exit;
  B1082:
    D.ResultWord(1);
    D.ResultWord(9);
    PC := 1087;
    D.Invoke(D.Target(5),41);
    Exit;
  B1087:
    D.ReturnFrame();
    Exit;
  B1088:
    D.ResultWord(1);
    D.ResultWord(9);
    PC := 1093;
    D.Invoke(D.Target(5),41);
    Exit;
  B1093:
    D.ReturnFrame();
    Exit;
  B1094:
    D.ResultWord(2);
    PC := 1098;
    D.Invoke(D.Target(5),40);
    Exit;
  B1098:
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 1103;
    D.Invoke(D.Target(5),41);
    Exit;
  B1103:
    D.ReturnFrame();
    Exit;
  B1104:
    D.ResultWord(1);
    D.ResultWord(10);
    PC := 1109;
    D.Invoke(D.Target(5),41);
    Exit;
  B1109:
    D.ReturnFrame();
    Exit;
  B1110:
    D.ResultWord(1);
    D.ResultWord(12);
    PC := 1115;
    D.Invoke(D.Target(5),41);
    Exit;
  B1115:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1120;
    D.Invoke(D.Target(8),5);
    Exit;
  B1120:
    D.ReturnFrame();
    Exit;
  B1121:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B1123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1187); goto B1187 end else begin D.Step(1130); goto B1130 end;
  B1130:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1133:
    D.ResultWord(1);
    D.ResultWord(14);
    PC := 1138;
    D.Invoke(D.Target(5),41);
    Exit;
  B1138:
    D.ReturnFrame();
    Exit;
  B1139:
    D.ResultWord(1);
    D.ResultWord(17);
    PC := 1145;
    D.Invoke(D.Target(5),41);
    Exit;
  B1145:
    D.ReturnFrame();
    Exit;
  B1146:
    D.ResultWord(1);
    D.ResultWord(17);
    PC := 1152;
    D.Invoke(D.Target(5),41);
    Exit;
  B1152:
    D.ReturnFrame();
    Exit;
  B1153:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1157;
    D.Invoke(D.Target(6),3);
    Exit;
  B1157:
    D.ResultWord(2);
    PC := 1161;
    D.Invoke(D.Target(5),40);
    Exit;
  B1161:
    D.ResultWord(1);
    D.ResultWord(16);
    PC := 1167;
    D.Invoke(D.Target(5),41);
    Exit;
  B1167:
    D.ReturnFrame();
    Exit;
  B1168:
    D.ResultWord(1);
    D.ResultWord(19);
    PC := 1174;
    D.Invoke(D.Target(5),41);
    Exit;
  B1174:
    D.ReturnFrame();
    Exit;
  B1175:
    D.ResultWord(1);
    D.ResultWord(20);
    PC := 1181;
    D.Invoke(D.Target(5),41);
    Exit;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1186;
    D.Invoke(D.Target(8),5);
    Exit;
  B1186:
    D.ReturnFrame();
    Exit;
  B1187:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B1189, B1211, B1215, B1230, B1236, B1240, B1242, B1246, B1251, B1254, B1256, B1271, B1274, B1281, B1284, B1289, B1290, B1295, B1296, B1301, B1302, B1307, B1312, B1317, B1318, B1323, B1324, B1329, B1334, B1335, B1337, B1344, B1347, B1352, B1353, B1359, B1360, B1366, B1367, B1372, B1377, B1383, B1384, B1390, B1391, B1397, B1402, B1403;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1189: goto B1189;
      1211: goto B1211;
      1215: goto B1215;
      1230: goto B1230;
      1236: goto B1236;
      1240: goto B1240;
      1242: goto B1242;
      1246: goto B1246;
      1251: goto B1251;
      1254: goto B1254;
      1256: goto B1256;
      1271: goto B1271;
      1274: goto B1274;
      1281: goto B1281;
      1284: goto B1284;
      1289: goto B1289;
      1290: goto B1290;
      1295: goto B1295;
      1296: goto B1296;
      1301: goto B1301;
      1302: goto B1302;
      1307: goto B1307;
      1312: goto B1312;
      1317: goto B1317;
      1318: goto B1318;
      1323: goto B1323;
      1324: goto B1324;
      1329: goto B1329;
      1334: goto B1334;
      1335: goto B1335;
      1337: goto B1337;
      1344: goto B1344;
      1347: goto B1347;
      1352: goto B1352;
      1353: goto B1353;
      1359: goto B1359;
      1360: goto B1360;
      1366: goto B1366;
      1367: goto B1367;
      1372: goto B1372;
      1377: goto B1377;
      1383: goto B1383;
      1384: goto B1384;
      1390: goto B1390;
      1391: goto B1391;
      1397: goto B1397;
      1402: goto B1402;
      1403: goto B1403;
    else D.Trap('invalid continuation') end;
  B1189:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Pool()+41;
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Pool()+47;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+3)];
    D.Words[D.Check(Int64(v4)+0)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v7);
    PC := 1211;
    D.Invoke(D.Target(2),5);
    Exit;
  B1211:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+10)];
    if v2=0 then begin D.Step(1256); goto B1256 end else begin D.Step(1215); goto B1215 end;
  B1215:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+8)];
    v6 := LongInt(Int64(v5) * (3));
    v7 := LongInt(Int64(v3) + (v6));
    D.Words[D.Check(D.Frame^+6)] := v7;
    v8 := D.ExternalWord(D.Target(9),12);
    D.ResultWord(v8);
    PC := 1230;
    D.Invoke(D.Target(5),33);
    Exit;
  B1230:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 <= 255);
    if v2=0 then begin D.Step(1242); goto B1242 end else begin D.Step(1236); goto B1236 end;
  B1236:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1240;
    D.Invoke(D.Target(5),36);
    Exit;
  B1240:
    begin D.Step(1271); goto B1271 end;
  B1242:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 1246;
    D.Invoke(D.Target(5),40);
    Exit;
  B1246:
    D.ResultWord(65);
    PC := 1251;
    D.Invoke(D.Target(5),9);
    Exit;
  B1251:
    PC := 1254;
    D.Invoke(D.Target(5),6);
    Exit;
  B1254:
    begin D.Step(1271); goto B1271 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+9)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+8)];
    v5 := LongInt(Int64(v4) * (3));
    v6 := LongInt(Int64(v2) + (v5));
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(Int64(v6)+0)];
    D.Words[D.Check(D.Frame^+6)] := v7;
    D.ResultWord(v7);
    PC := 1271;
    D.Invoke(D.Target(5),40);
    Exit;
  B1271:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(1337); goto B1337 end else begin D.Step(1274); goto B1274 end;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1335); goto B1335 end else begin D.Step(1281); goto B1281 end;
  B1281:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1284:
    D.ResultWord(1);
    D.ResultWord(7);
    PC := 1289;
    D.Invoke(D.Target(5),41);
    Exit;
  B1289:
    D.ReturnFrame();
    Exit;
  B1290:
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 1295;
    D.Invoke(D.Target(5),41);
    Exit;
  B1295:
    D.ReturnFrame();
    Exit;
  B1296:
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 1301;
    D.Invoke(D.Target(5),41);
    Exit;
  B1301:
    D.ReturnFrame();
    Exit;
  B1302:
    D.ResultWord(181);
    PC := 1307;
    D.Invoke(D.Target(5),9);
    Exit;
  B1307:
    D.ResultWord(136);
    PC := 1312;
    D.Invoke(D.Target(5),9);
    Exit;
  B1312:
    D.ResultWord(1);
    D.ResultWord(8);
    PC := 1317;
    D.Invoke(D.Target(5),41);
    Exit;
  B1317:
    D.ReturnFrame();
    Exit;
  B1318:
    D.ResultWord(1);
    D.ResultWord(11);
    PC := 1323;
    D.Invoke(D.Target(5),41);
    Exit;
  B1323:
    D.ReturnFrame();
    Exit;
  B1324:
    D.ResultWord(1);
    D.ResultWord(13);
    PC := 1329;
    D.Invoke(D.Target(5),41);
    Exit;
  B1329:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1334;
    D.Invoke(D.Target(8),5);
    Exit;
  B1334:
    D.ReturnFrame();
    Exit;
  B1335:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  B1337:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((v2>=0) and (v2<=5));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(1403); goto B1403 end else begin D.Step(1344); goto B1344 end;
  B1344:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1347:
    D.ResultWord(1);
    D.ResultWord(15);
    PC := 1352;
    D.Invoke(D.Target(5),41);
    Exit;
  B1352:
    D.ReturnFrame();
    Exit;
  B1353:
    D.ResultWord(1);
    D.ResultWord(16);
    PC := 1359;
    D.Invoke(D.Target(5),41);
    Exit;
  B1359:
    D.ReturnFrame();
    Exit;
  B1360:
    D.ResultWord(1);
    D.ResultWord(16);
    PC := 1366;
    D.Invoke(D.Target(5),41);
    Exit;
  B1366:
    D.ReturnFrame();
    Exit;
  B1367:
    D.ResultWord(181);
    PC := 1372;
    D.Invoke(D.Target(5),9);
    Exit;
  B1372:
    D.ResultWord(136);
    PC := 1377;
    D.Invoke(D.Target(5),9);
    Exit;
  B1377:
    D.ResultWord(1);
    D.ResultWord(16);
    PC := 1383;
    D.Invoke(D.Target(5),41);
    Exit;
  B1383:
    D.ReturnFrame();
    Exit;
  B1384:
    D.ResultWord(1);
    D.ResultWord(18);
    PC := 1390;
    D.Invoke(D.Target(5),41);
    Exit;
  B1390:
    D.ReturnFrame();
    Exit;
  B1391:
    D.ResultWord(1);
    D.ResultWord(21);
    PC := 1397;
    D.Invoke(D.Target(5),41);
    Exit;
  B1397:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 1402;
    D.Invoke(D.Target(8),5);
    Exit;
  B1402:
    D.ReturnFrame();
    Exit;
  B1403:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B1405, B1416, B1422, B1426, B1428, B1431, B1433, B1439, B1445, B1449, B1451, B1454, B1456, B1462, B1465, B1467, B1471, B1475;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1405: goto B1405;
      1416: goto B1416;
      1422: goto B1422;
      1426: goto B1426;
      1428: goto B1428;
      1431: goto B1431;
      1433: goto B1433;
      1439: goto B1439;
      1445: goto B1445;
      1449: goto B1449;
      1451: goto B1451;
      1454: goto B1454;
      1456: goto B1456;
      1462: goto B1462;
      1465: goto B1465;
      1467: goto B1467;
      1471: goto B1471;
      1475: goto B1475;
    else D.Trap('invalid continuation') end;
  B1405:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 3);
    if v4<>0 then begin D.ResultWord(1); begin D.Step(1426); goto B1426 end end else begin D.Step(1416); goto B1416 end;
  B1416:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 4);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1426); goto B1426 end end else begin D.Step(1422); goto B1422 end;
  B1422:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 5);
    D.ResultWord(v3);
    begin D.Step(1426); goto B1426 end;
  B1426:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1433); goto B1433 end else begin D.Step(1428); goto B1428 end;
  B1428:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1431;
    D.Enter(22,D.Frame^);
    Exit;
  B1431:
    begin D.Step(1471); goto B1471 end;
  B1433:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 1);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1449); goto B1449 end end else begin D.Step(1439); goto B1439 end;
  B1439:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(1449); goto B1449 end end else begin D.Step(1445); goto B1445 end;
  B1445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 6);
    D.ResultWord(v3);
    begin D.Step(1449); goto B1449 end;
  B1449:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1456); goto B1456 end else begin D.Step(1451); goto B1451 end;
  B1451:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1454;
    D.Enter(21,D.Frame^);
    Exit;
  B1454:
    begin D.Step(1471); goto B1471 end;
  B1456:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 7);
    if v3=0 then begin D.Step(1467); goto B1467 end else begin D.Step(1462); goto B1462 end;
  B1462:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1465;
    D.Enter(23,D.Frame^);
    Exit;
  B1465:
    begin D.Step(1471); goto B1471 end;
  B1467:
    D.ResultWord(15);
    PC := 1471;
    D.Invoke(D.Target(1),9);
    Exit;
  B1471:
    D.ResultWord(0);
    PC := 1475;
    D.Invoke(D.Target(5),14);
    Exit;
  B1475:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B1476, B1477, B1485, B1490, B1492, B1494, B1496, B1500, B1503, B1505, B1514, B1519, B1527, B1533, B1536, B1544, B1545, B1548;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      1476: goto B1476;
      1477: goto B1477;
      1485: goto B1485;
      1490: goto B1490;
      1492: goto B1492;
      1494: goto B1494;
      1496: goto B1496;
      1500: goto B1500;
      1503: goto B1503;
      1505: goto B1505;
      1514: goto B1514;
      1519: goto B1519;
      1527: goto B1527;
      1533: goto B1533;
      1536: goto B1536;
      1544: goto B1544;
      1545: goto B1545;
      1548: goto B1548;
    else D.Trap('invalid continuation') end;
  B1476:
    v1 := D.Argument();
    D.Store(v1);
    begin D.Step(1477); goto B1477 end;
  B1477:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(1505); goto B1505 end else begin D.Step(1485); goto B1485 end;
  B1485:
    D.ResultWord(61);
    PC := 1490;
    D.Invoke(D.Target(1),16);
    Exit;
  B1490:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1496); goto B1496 end else begin D.Step(1492); goto B1492 end;
  B1492:
    PC := 1494;
    D.Enter(25,D.Frame^);
    Exit;
  B1494:
    begin D.Step(1536); goto B1536 end;
  B1496:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1500;
    D.Invoke(D.Target(4),2);
    Exit;
  B1500:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1503;
    D.Enter(24,D.Frame^);
    Exit;
  B1503:
    begin D.Step(1536); goto B1536 end;
  B1505:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(Int64(v1)+2)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    PC := 1514;
    D.Invoke(D.Target(4),1);
    Exit;
  B1514:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1519); goto B1519 end;
  B1519:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 48);
    if v2=0 then begin D.Step(1533); goto B1533 end else begin D.Step(1527); goto B1527 end;
  B1527:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    D.Words[D.ExternalAddress(D.Target(5),2)] := v2;
    D.ReturnFrame();
    Exit;
  B1533:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1536;
    D.Enter(24,D.Frame^);
    Exit;
  B1536:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(1545); goto B1545 end else begin D.Step(1544); goto B1544 end;
  B1544:
    D.ReturnFrame();
    Exit;
  B1545:
    PC := 1548;
    D.Invoke(D.Target(1),1);
    Exit;
  B1548:
    begin D.Step(1477); goto B1477 end;
  end;
  procedure Routine25;
  label B1550, B1574, B1578, B1585, B1589, B1604, B1608, B1613, B1618, B1623, B1625, B1630, B1634, B1639, B1644, B1646, B1651, B1655, B1660, B1662, B1666, B1671, B1689, B1694, B1695, B1703, B1708, B1709, B1713, B1718, B1721, B1726, B1739, B1741, B1742, B1748, B1754, B1762, B1766, B1769, B1774, B1779, B1781, B1786, B1794, B1799, B1800, B1803, B1808, B1821, B1823, B1824, B1827, B1835, B1838, B1844, B1848, B1853, B1858, B1861, B1863, B1868, B1871, B1877, B1881, B1886, B1891, B1894, B1896, B1901, B1905, B1907, B1912, B1916, B1921, B1923, B1928, B1931, B1939, B1942, B1947, B1960, B1962, B1963, B1966, B1972, B1978, B1981, B1986, B1991, B1993, B2002, B2008, B2011, B2015, B2019;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1550: goto B1550;
      1574: goto B1574;
      1578: goto B1578;
      1585: goto B1585;
      1589: goto B1589;
      1604: goto B1604;
      1608: goto B1608;
      1613: goto B1613;
      1618: goto B1618;
      1623: goto B1623;
      1625: goto B1625;
      1630: goto B1630;
      1634: goto B1634;
      1639: goto B1639;
      1644: goto B1644;
      1646: goto B1646;
      1651: goto B1651;
      1655: goto B1655;
      1660: goto B1660;
      1662: goto B1662;
      1666: goto B1666;
      1671: goto B1671;
      1689: goto B1689;
      1694: goto B1694;
      1695: goto B1695;
      1703: goto B1703;
      1708: goto B1708;
      1709: goto B1709;
      1713: goto B1713;
      1718: goto B1718;
      1721: goto B1721;
      1726: goto B1726;
      1739: goto B1739;
      1741: goto B1741;
      1742: goto B1742;
      1748: goto B1748;
      1754: goto B1754;
      1762: goto B1762;
      1766: goto B1766;
      1769: goto B1769;
      1774: goto B1774;
      1779: goto B1779;
      1781: goto B1781;
      1786: goto B1786;
      1794: goto B1794;
      1799: goto B1799;
      1800: goto B1800;
      1803: goto B1803;
      1808: goto B1808;
      1821: goto B1821;
      1823: goto B1823;
      1824: goto B1824;
      1827: goto B1827;
      1835: goto B1835;
      1838: goto B1838;
      1844: goto B1844;
      1848: goto B1848;
      1853: goto B1853;
      1858: goto B1858;
      1861: goto B1861;
      1863: goto B1863;
      1868: goto B1868;
      1871: goto B1871;
      1877: goto B1877;
      1881: goto B1881;
      1886: goto B1886;
      1891: goto B1891;
      1894: goto B1894;
      1896: goto B1896;
      1901: goto B1901;
      1905: goto B1905;
      1907: goto B1907;
      1912: goto B1912;
      1916: goto B1916;
      1921: goto B1921;
      1923: goto B1923;
      1928: goto B1928;
      1931: goto B1931;
      1939: goto B1939;
      1942: goto B1942;
      1947: goto B1947;
      1960: goto B1960;
      1962: goto B1962;
      1963: goto B1963;
      1966: goto B1966;
      1972: goto B1972;
      1978: goto B1978;
      1981: goto B1981;
      1986: goto B1986;
      1991: goto B1991;
      1993: goto B1993;
      2002: goto B2002;
      2008: goto B2008;
      2011: goto B2011;
      2015: goto B2015;
      2019: goto B2019;
    else D.Trap('invalid continuation') end;
  B1550:
    D.Reserve(19);
    v1 := D.Reserve(11);
    D.Words[D.Check(D.Frame^+19)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+20)] := v2;
    v3 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+21)] := v3;
    v4 := D.Global(10);
    Inc(D.Words[D.Check(v4)],1);
    v5 := D.ExternalWord(D.Target(5),2);
    D.Words[D.Check(D.Frame^+4)] := v5;
    PC := 1574;
    D.Invoke(D.Target(1),1);
    Exit;
  B1574:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 1578;
    D.Enter(26,D.Frame^);
    Exit;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(1589); goto B1589 end else begin D.Step(1585); goto B1585 end;
  B1585:
    D.ResultWord(14);
    PC := 1589;
    D.Invoke(D.Target(1),9);
    Exit;
  B1589:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(D.Frame^+16)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v5);
    PC := 1604;
    D.Invoke(D.Target(2),3);
    Exit;
  B1604:
    v1 := D.Argument();
    v2 := Ord(v1 = 5);
    if v2=0 then begin D.Step(1625); goto B1625 end else begin D.Step(1608); goto B1608 end;
  B1608:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1613;
    D.Invoke(D.Target(2),7);
    Exit;
  B1613:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1618;
    D.Invoke(D.Target(2),4);
    Exit;
  B1618:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1623;
    D.Invoke(D.Target(9),2);
    Exit;
  B1623:
    begin D.Step(1666); goto B1666 end;
  B1625:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 1630;
    D.Invoke(D.Target(2),3);
    Exit;
  B1630:
    v1 := D.Argument();
    v2 := Ord(v1 = 2);
    if v2=0 then begin D.Step(1646); goto B1646 end else begin D.Step(1634); goto B1634 end;
  B1634:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1639;
    D.Invoke(D.Target(2),5);
    Exit;
  B1639:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1644;
    D.Invoke(D.Target(9),2);
    Exit;
  B1644:
    begin D.Step(1666); goto B1666 end;
  B1646:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 1651;
    D.Invoke(D.Target(2),3);
    Exit;
  B1651:
    v1 := D.Argument();
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1662); goto B1662 end else begin D.Step(1655); goto B1655 end;
  B1655:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1660;
    D.Invoke(D.Target(2),5);
    Exit;
  B1660:
    begin D.Step(1666); goto B1666 end;
  B1662:
    D.ResultWord(14);
    PC := 1666;
    D.Invoke(D.Target(1),9);
    Exit;
  B1666:
    v1 := D.Words[D.Check(D.Frame^+16)];
    D.ResultWord(v1);
    PC := 1671;
    D.Invoke(D.Target(2),10);
    Exit;
  B1671:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Words[D.Check(D.Frame^+21)];
    D.Words[D.Check(Int64(v2)+1)] := 3;
    v3 := D.Words[D.Check(D.Frame^+21)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    if (v4<0) or (v4>7) then D.Trap('range');
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := Ord(v5 >= 2);
    if v6=0 then begin D.Step(1695); goto B1695 end else begin D.Step(1689); goto B1689 end;
  B1689:
    D.ResultWord(49);
    PC := 1694;
    D.Invoke(D.Target(1),9);
    Exit;
  B1694:
    D.ReturnFrame();
    Exit;
  B1695:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 48);
    if v2=0 then begin D.Step(1709); goto B1709 end else begin D.Step(1703); goto B1703 end;
  B1703:
    D.ResultWord(48);
    PC := 1708;
    D.Invoke(D.Target(1),10);
    Exit;
  B1708:
    D.ReturnFrame();
    Exit;
  B1709:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 1713;
    D.Invoke(D.Target(5),45);
    Exit;
  B1713:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1718;
    D.Invoke(D.Target(6),10);
    Exit;
  B1718:
    PC := 1721;
    D.Invoke(D.Target(1),1);
    Exit;
  B1721:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 1726;
    D.Invoke(D.Target(4),5);
    Exit;
  B1726:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    D.Words[D.Check(D.Frame^+13)] := v3;
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1739;
    D.Invoke(D.Target(7),2);
    Exit;
  B1739:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1742); goto B1742 end else begin D.Step(1741); goto B1741 end;
  B1741:
    D.ReturnFrame();
    Exit;
  B1742:
    v1 := D.Check(D.Frame^+17);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1748;
    D.Invoke(D.Target(8),2);
    Exit;
  B1748:
    D.Words[D.Check(D.Frame^+18)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(1766); goto B1766 end else begin D.Step(1754); goto B1754 end;
  B1754:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.ResultWord(v2);
    PC := 1762;
    D.Invoke(D.Target(5),40);
    Exit;
  B1762:
    D.Words[D.Check(D.Frame^+12)] := 1;
    begin D.Step(1781); goto B1781 end;
  B1766:
    PC := 1769;
    D.Invoke(D.Target(5),5);
    Exit;
  B1769:
    D.ResultWord(181);
    PC := 1774;
    D.Invoke(D.Target(5),9);
    Exit;
  B1774:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 1779;
    D.Invoke(D.Target(5),32);
    Exit;
  B1779:
    D.Words[D.Check(D.Frame^+12)] := 0;
    begin D.Step(1781); goto B1781 end;
  B1781:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 1786;
    D.Invoke(D.Target(6),9);
    Exit;
  B1786:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(1800); goto B1800 end else begin D.Step(1794); goto B1794 end;
  B1794:
    D.ResultWord(46);
    PC := 1799;
    D.Invoke(D.Target(1),10);
    Exit;
  B1799:
    D.ReturnFrame();
    Exit;
  B1800:
    PC := 1803;
    D.Invoke(D.Target(1),1);
    Exit;
  B1803:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 1808;
    D.Invoke(D.Target(4),5);
    Exit;
  B1808:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1821;
    D.Invoke(D.Target(7),2);
    Exit;
  B1821:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1824); goto B1824 end else begin D.Step(1823); goto B1823 end;
  B1823:
    D.ReturnFrame();
    Exit;
  B1824:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(1896); goto B1896 end else begin D.Step(1827); goto B1827 end;
  B1827:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1863); goto B1863 end else begin D.Step(1835); goto B1835 end;
  B1835:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1844); goto B1844 end else begin D.Step(1838); goto B1838 end;
  B1838:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(1931); goto B1931 end;
  B1844:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1848;
    D.Invoke(D.Target(5),40);
    Exit;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 1853;
    D.Invoke(D.Target(5),33);
    Exit;
  B1853:
    D.ResultWord(137);
    PC := 1858;
    D.Invoke(D.Target(5),9);
    Exit;
  B1858:
    PC := 1861;
    D.Invoke(D.Target(5),6);
    Exit;
  B1861:
    begin D.Step(1931); goto B1931 end;
  B1863:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(1931); goto B1931 end else begin D.Step(1868); goto B1868 end;
  B1868:
    v1 := D.Words[D.Check(D.Frame^+12)];
    if v1=0 then begin D.Step(1877); goto B1877 end else begin D.Step(1871); goto B1871 end;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    D.Words[D.Check(D.Frame^+8)] := v3;
    begin D.Step(1931); goto B1931 end;
  B1877:
    v1 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    PC := 1881;
    D.Invoke(D.Target(5),40);
    Exit;
  B1881:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 1886;
    D.Invoke(D.Target(5),33);
    Exit;
  B1886:
    D.ResultWord(153);
    PC := 1891;
    D.Invoke(D.Target(5),9);
    Exit;
  B1891:
    PC := 1894;
    D.Invoke(D.Target(5),6);
    Exit;
  B1894:
    begin D.Step(1931); goto B1931 end;
  B1896:
    D.Words[D.Check(D.Frame^+12)] := 0;
    v1 := D.Words[D.Check(D.Frame^+13)];
    if v1=0 then begin D.Step(1907); goto B1907 end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 1905;
    D.Invoke(D.Target(5),40);
    Exit;
  B1905:
    begin D.Step(1912); goto B1912 end;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 1912;
    D.Invoke(D.Target(5),33);
    Exit;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(1923); goto B1923 end else begin D.Step(1916); goto B1916 end;
  B1916:
    D.ResultWord(137);
    PC := 1921;
    D.Invoke(D.Target(5),9);
    Exit;
  B1921:
    begin D.Step(1928); goto B1928 end;
  B1923:
    D.ResultWord(153);
    PC := 1928;
    D.Invoke(D.Target(5),9);
    Exit;
  B1928:
    PC := 1931;
    D.Invoke(D.Target(5),6);
    Exit;
  B1931:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 46);
    if v2=0 then begin D.Step(1993); goto B1993 end else begin D.Step(1939); goto B1939 end;
  B1939:
    PC := 1942;
    D.Invoke(D.Target(1),1);
    Exit;
  B1942:
    v1 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v1);
    PC := 1947;
    D.Invoke(D.Target(4),5);
    Exit;
  B1947:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    D.Words[D.Check(D.Frame^+15)] := v3;
    v4 := D.Words[D.Check(D.Frame^+21)];
    v5 := D.Words[D.Check(D.Frame^+20)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1960;
    D.Invoke(D.Target(7),2);
    Exit;
  B1960:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1963); goto B1963 end else begin D.Step(1962); goto B1962 end;
  B1962:
    D.ReturnFrame();
    Exit;
  B1963:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(1972); goto B1972 end else begin D.Step(1966); goto B1966 end;
  B1966:
    v1 := D.Words[D.Check(D.Frame^+20)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    begin D.Step(2008); goto B2008 end;
  B1972:
    v1 := D.Check(D.Frame^+18);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 1978;
    D.Invoke(D.Target(8),2);
    Exit;
  B1978:
    PC := 1981;
    D.Invoke(D.Target(5),5);
    Exit;
  B1981:
    D.ResultWord(181);
    PC := 1986;
    D.Invoke(D.Target(5),9);
    Exit;
  B1986:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 1991;
    D.Invoke(D.Target(5),32);
    Exit;
  B1991:
    begin D.Step(2008); goto B2008 end;
  B1993:
    D.Words[D.Check(D.Frame^+11)] := 1;
    D.Words[D.Check(D.Frame^+15)] := 1;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2008); goto B2008 end else begin D.Step(2002); goto B2002 end;
  B2002:
    D.Words[D.Check(D.Frame^+11)] := 1065353216;
    begin D.Step(2008); goto B2008 end;
  B2008:
    PC := 2011;
    D.Invoke(D.Target(7),4);
    Exit;
  B2011:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 2015;
    D.Invoke(D.Target(7),4);
    Exit;
  B2015:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+12)];
    if v2=0 then begin PC := 2168; Exit end else begin D.Step(2019); goto B2019 end;
  B2019:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin PC := 2074; Exit end else begin PC := 2022; Exit end;
  end;
  procedure Routine25_1;
  label B2022, B2026, B2039, B2043, B2060, B2062, B2066, B2071, B2074, B2078, B2082, B2087, B2090, B2095, B2100, B2103, B2105, B2110, B2113, B2118, B2123, B2129, B2132, B2135, B2140, B2145, B2149, B2154, B2157, B2160, B2166, B2168, B2171, B2175, B2180, B2186, B2188, B2192, B2197, B2200, B2204, B2209, B2212, B2214, B2218, B2223, B2226, B2230, B2235, B2238, B2244, B2246, B2250, B2255, B2258, B2263, B2268, B2271, B2273, B2278, B2281, B2286, B2291, B2294, B2300, B2303, B2308, B2313, B2317, B2322, B2325, B2328, B2334, B2338, B2343, B2349, B2352, B2355, B2360, B2364, B2367, B2372, B2377, B2379, B2385, B2390, B2392, B2396, B2401, B2404, B2407, B2409, B2414, B2419, B2422, B2425;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      2022: goto B2022;
      2026: goto B2026;
      2039: goto B2039;
      2043: goto B2043;
      2060: goto B2060;
      2062: goto B2062;
      2066: goto B2066;
      2071: goto B2071;
      2074: goto B2074;
      2078: goto B2078;
      2082: goto B2082;
      2087: goto B2087;
      2090: goto B2090;
      2095: goto B2095;
      2100: goto B2100;
      2103: goto B2103;
      2105: goto B2105;
      2110: goto B2110;
      2113: goto B2113;
      2118: goto B2118;
      2123: goto B2123;
      2129: goto B2129;
      2132: goto B2132;
      2135: goto B2135;
      2140: goto B2140;
      2145: goto B2145;
      2149: goto B2149;
      2154: goto B2154;
      2157: goto B2157;
      2160: goto B2160;
      2166: goto B2166;
      2168: goto B2168;
      2171: goto B2171;
      2175: goto B2175;
      2180: goto B2180;
      2186: goto B2186;
      2188: goto B2188;
      2192: goto B2192;
      2197: goto B2197;
      2200: goto B2200;
      2204: goto B2204;
      2209: goto B2209;
      2212: goto B2212;
      2214: goto B2214;
      2218: goto B2218;
      2223: goto B2223;
      2226: goto B2226;
      2230: goto B2230;
      2235: goto B2235;
      2238: goto B2238;
      2244: goto B2244;
      2246: goto B2246;
      2250: goto B2250;
      2255: goto B2255;
      2258: goto B2258;
      2263: goto B2263;
      2268: goto B2268;
      2271: goto B2271;
      2273: goto B2273;
      2278: goto B2278;
      2281: goto B2281;
      2286: goto B2286;
      2291: goto B2291;
      2294: goto B2294;
      2300: goto B2300;
      2303: goto B2303;
      2308: goto B2308;
      2313: goto B2313;
      2317: goto B2317;
      2322: goto B2322;
      2325: goto B2325;
      2328: goto B2328;
      2334: goto B2334;
      2338: goto B2338;
      2343: goto B2343;
      2349: goto B2349;
      2352: goto B2352;
      2355: goto B2355;
      2360: goto B2360;
      2364: goto B2364;
      2367: goto B2367;
      2372: goto B2372;
      2377: goto B2377;
      2379: goto B2379;
      2385: goto B2385;
      2390: goto B2390;
      2392: goto B2392;
      2396: goto B2396;
      2401: goto B2401;
      2404: goto B2404;
      2407: goto B2407;
      2409: goto B2409;
      2414: goto B2414;
      2419: goto B2419;
      2422: goto B2422;
      2425: goto B2425;
    else D.Trap('invalid continuation') end;
  B2022:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2043); goto B2043 end else begin D.Step(2026); goto B2026 end;
  B2026:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := LongInt(Int64(v1) - (v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := LongInt(Int64(v3) + (v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    if v6=0 then D.Trap('division by zero');
    v7 := KronosDivide(v5,v6,kdDiv);
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Ord(v7 < 0);
    if v8=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2039); goto B2039 end;
  B2039:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2062); goto B2062 end;
  B2043:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := RealBits(RealValue(v1) - RealValue(v2));
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := RealBits(RealValue(v3) + RealValue(v4));
    v6 := D.Words[D.Check(D.Frame^+11)];
    if RealValue(v6)=0 then D.Trap('real division by zero');
    v7 := RealBits(RealValue(v5) / RealValue(v6));
    D.Words[D.Check(D.Frame^+8)] := v7;
    v8 := Trunc(RealValue(v7));
    D.Words[D.Check(D.Frame^+8)] := v8;
    v9 := Ord(v8 < 0);
    if v9=0 then begin D.Step(2062); goto B2062 end else begin D.Step(2060); goto B2060 end;
  B2060:
    D.Words[D.Check(D.Frame^+8)] := 0;
    begin D.Step(2062); goto B2062 end;
  B2062:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2066;
    D.Invoke(D.Target(5),40);
    Exit;
  B2066:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 2071;
    D.Invoke(D.Target(5),32);
    Exit;
  B2071:
    begin D.Step(2334); goto B2334 end;
  B2074:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 2078;
    D.Invoke(D.Target(5),40);
    Exit;
  B2078:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2105); goto B2105 end else begin D.Step(2082); goto B2082 end;
  B2082:
    D.ResultWord(136);
    PC := 2087;
    D.Invoke(D.Target(5),9);
    Exit;
  B2087:
    PC := 2090;
    D.Invoke(D.Target(5),6);
    Exit;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2095;
    D.Invoke(D.Target(5),33);
    Exit;
  B2095:
    D.ResultWord(139);
    PC := 2100;
    D.Invoke(D.Target(5),9);
    Exit;
  B2100:
    PC := 2103;
    D.Invoke(D.Target(5),6);
    Exit;
  B2103:
    begin D.Step(2132); goto B2132 end;
  B2105:
    D.ResultWord(152);
    PC := 2110;
    D.Invoke(D.Target(5),9);
    Exit;
  B2110:
    PC := 2113;
    D.Invoke(D.Target(5),6);
    Exit;
  B2113:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2118;
    D.Invoke(D.Target(5),33);
    Exit;
  B2118:
    D.ResultWord(155);
    PC := 2123;
    D.Invoke(D.Target(5),9);
    Exit;
  B2123:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 2129;
    D.Invoke(D.Target(5),10);
    Exit;
  B2129:
    PC := 2132;
    D.Invoke(D.Target(5),6);
    Exit;
  B2132:
    PC := 2135;
    D.Invoke(D.Target(5),5);
    Exit;
  B2135:
    D.ResultWord(181);
    PC := 2140;
    D.Invoke(D.Target(5),9);
    Exit;
  B2140:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 2145;
    D.Invoke(D.Target(5),32);
    Exit;
  B2145:
    D.ResultWord(0);
    PC := 2149;
    D.Invoke(D.Target(5),40);
    Exit;
  B2149:
    D.ResultWord(162);
    PC := 2154;
    D.Invoke(D.Target(5),9);
    Exit;
  B2154:
    PC := 2157;
    D.Invoke(D.Target(5),6);
    Exit;
  B2157:
    PC := 2160;
    D.Invoke(D.Target(5),6);
    Exit;
  B2160:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 2166;
    D.Invoke(D.Target(5),12);
    Exit;
  B2166:
    begin D.Step(2334); goto B2334 end;
  B2168:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(2246); goto B2246 end else begin D.Step(2171); goto B2171 end;
  B2171:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2214); goto B2214 end else begin D.Step(2175); goto B2175 end;
  B2175:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2188); goto B2188 end else begin D.Step(2180); goto B2180 end;
  B2180:
    D.ResultWord(22);
    D.ResultWord(1);
    PC := 2186;
    D.Invoke(D.Target(5),10);
    Exit;
  B2186:
    begin D.Step(2300); goto B2300 end;
  B2188:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2192;
    D.Invoke(D.Target(5),40);
    Exit;
  B2192:
    D.ResultWord(136);
    PC := 2197;
    D.Invoke(D.Target(5),9);
    Exit;
  B2197:
    PC := 2200;
    D.Invoke(D.Target(5),6);
    Exit;
  B2200:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2204;
    D.Invoke(D.Target(5),40);
    Exit;
  B2204:
    D.ResultWord(139);
    PC := 2209;
    D.Invoke(D.Target(5),9);
    Exit;
  B2209:
    PC := 2212;
    D.Invoke(D.Target(5),6);
    Exit;
  B2212:
    begin D.Step(2300); goto B2300 end;
  B2214:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2218;
    D.Invoke(D.Target(5),40);
    Exit;
  B2218:
    D.ResultWord(152);
    PC := 2223;
    D.Invoke(D.Target(5),9);
    Exit;
  B2223:
    PC := 2226;
    D.Invoke(D.Target(5),6);
    Exit;
  B2226:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2230;
    D.Invoke(D.Target(5),40);
    Exit;
  B2230:
    D.ResultWord(155);
    PC := 2235;
    D.Invoke(D.Target(5),9);
    Exit;
  B2235:
    PC := 2238;
    D.Invoke(D.Target(5),6);
    Exit;
  B2238:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 2244;
    D.Invoke(D.Target(5),10);
    Exit;
  B2244:
    begin D.Step(2300); goto B2300 end;
  B2246:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2273); goto B2273 end else begin D.Step(2250); goto B2250 end;
  B2250:
    D.ResultWord(136);
    PC := 2255;
    D.Invoke(D.Target(5),9);
    Exit;
  B2255:
    PC := 2258;
    D.Invoke(D.Target(5),6);
    Exit;
  B2258:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2263;
    D.Invoke(D.Target(5),33);
    Exit;
  B2263:
    D.ResultWord(139);
    PC := 2268;
    D.Invoke(D.Target(5),9);
    Exit;
  B2268:
    PC := 2271;
    D.Invoke(D.Target(5),6);
    Exit;
  B2271:
    begin D.Step(2300); goto B2300 end;
  B2273:
    D.ResultWord(152);
    PC := 2278;
    D.Invoke(D.Target(5),9);
    Exit;
  B2278:
    PC := 2281;
    D.Invoke(D.Target(5),6);
    Exit;
  B2281:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2286;
    D.Invoke(D.Target(5),33);
    Exit;
  B2286:
    D.ResultWord(155);
    PC := 2291;
    D.Invoke(D.Target(5),9);
    Exit;
  B2291:
    PC := 2294;
    D.Invoke(D.Target(5),6);
    Exit;
  B2294:
    D.ResultWord(159);
    D.ResultWord(1);
    PC := 2300;
    D.Invoke(D.Target(5),10);
    Exit;
  B2300:
    PC := 2303;
    D.Invoke(D.Target(5),5);
    Exit;
  B2303:
    D.ResultWord(181);
    PC := 2308;
    D.Invoke(D.Target(5),9);
    Exit;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 2313;
    D.Invoke(D.Target(5),32);
    Exit;
  B2313:
    D.ResultWord(0);
    PC := 2317;
    D.Invoke(D.Target(5),40);
    Exit;
  B2317:
    D.ResultWord(162);
    PC := 2322;
    D.Invoke(D.Target(5),9);
    Exit;
  B2322:
    PC := 2325;
    D.Invoke(D.Target(5),6);
    Exit;
  B2325:
    PC := 2328;
    D.Invoke(D.Target(5),6);
    Exit;
  B2328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 2334;
    D.Invoke(D.Target(5),12);
    Exit;
  B2334:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2338;
    D.Invoke(D.Target(5),50);
    Exit;
  B2338:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 2343;
    D.Invoke(D.Target(5),33);
    Exit;
  B2343:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 2349;
    D.Invoke(D.Target(5),12);
    Exit;
  B2349:
    PC := 2352;
    D.Invoke(D.Target(5),6);
    Exit;
  B2352:
    PC := 2355;
    D.Invoke(D.Target(5),46);
    Exit;
  B2355:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 2360;
    D.Invoke(D.Target(6),10);
    Exit;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin PC := 2427; Exit end else begin D.Step(2364); goto B2364 end;
  B2364:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(2409); goto B2409 end else begin D.Step(2367); goto B2367 end;
  B2367:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(2379); goto B2379 end else begin D.Step(2372); goto B2372 end;
  B2372:
    D.ResultWord(228);
    PC := 2377;
    D.Invoke(D.Target(5),9);
    Exit;
  B2377:
    begin D.Step(2404); goto B2404 end;
  B2379:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := -(1);
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(2392); goto B2392 end else begin D.Step(2385); goto B2385 end;
  B2385:
    D.ResultWord(229);
    PC := 2390;
    D.Invoke(D.Target(5),9);
    Exit;
  B2390:
    begin D.Step(2404); goto B2404 end;
  B2392:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2396;
    D.Invoke(D.Target(5),40);
    Exit;
  B2396:
    D.ResultWord(230);
    PC := 2401;
    D.Invoke(D.Target(5),9);
    Exit;
  B2401:
    PC := 2404;
    D.Invoke(D.Target(5),6);
    Exit;
  B2404:
    PC := 2407;
    D.Invoke(D.Target(5),6);
    Exit;
  B2407:
    begin PC := 2459; Exit end;
  B2409:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2414;
    D.Invoke(D.Target(5),33);
    Exit;
  B2414:
    D.ResultWord(230);
    PC := 2419;
    D.Invoke(D.Target(5),9);
    Exit;
  B2419:
    PC := 2422;
    D.Invoke(D.Target(5),6);
    Exit;
  B2422:
    PC := 2425;
    D.Invoke(D.Target(5),6);
    Exit;
  B2425:
    begin PC := 2459; Exit end;
  end;
  procedure Routine25_2;
  label B2427, B2432, B2435, B2439, B2441, B2446, B2451, B2454, B2459, B2464, B2469, B2472, B2478, B2482, B2497, B2507, B2524, B2535, B2539, B2546, B2557, B2568, B2576, B2588, B2596, B2601, B2604;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2427: goto B2427;
      2432: goto B2432;
      2435: goto B2435;
      2439: goto B2439;
      2441: goto B2441;
      2446: goto B2446;
      2451: goto B2451;
      2454: goto B2454;
      2459: goto B2459;
      2464: goto B2464;
      2469: goto B2469;
      2472: goto B2472;
      2478: goto B2478;
      2482: goto B2482;
      2497: goto B2497;
      2507: goto B2507;
      2524: goto B2524;
      2535: goto B2535;
      2539: goto B2539;
      2546: goto B2546;
      2557: goto B2557;
      2568: goto B2568;
      2576: goto B2576;
      2588: goto B2588;
      2596: goto B2596;
      2601: goto B2601;
      2604: goto B2604;
    else D.Trap('invalid continuation') end;
  B2427:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 2432;
    D.Invoke(D.Target(6),11);
    Exit;
  B2432:
    v1 := D.Words[D.Check(D.Frame^+15)];
    if v1=0 then begin D.Step(2441); goto B2441 end else begin D.Step(2435); goto B2435 end;
  B2435:
    v1 := D.Words[D.Check(D.Frame^+11)];
    D.ResultWord(v1);
    PC := 2439;
    D.Invoke(D.Target(5),40);
    Exit;
  B2439:
    begin D.Step(2446); goto B2446 end;
  B2441:
    v1 := D.Words[D.Check(D.Frame^+18)];
    D.ResultWord(v1);
    PC := 2446;
    D.Invoke(D.Target(5),33);
    Exit;
  B2446:
    D.ResultWord(152);
    PC := 2451;
    D.Invoke(D.Target(5),9);
    Exit;
  B2451:
    PC := 2454;
    D.Invoke(D.Target(5),6);
    Exit;
  B2454:
    v1 := D.Words[D.Check(D.Frame^+19)];
    D.ResultWord(v1);
    PC := 2459;
    D.Invoke(D.Target(6),9);
    Exit;
  B2459:
    v1 := D.Words[D.Check(D.Frame^+17)];
    D.ResultWord(v1);
    PC := 2464;
    D.Invoke(D.Target(5),34);
    Exit;
  B2464:
    D.ResultWord(229);
    PC := 2469;
    D.Invoke(D.Target(5),9);
    Exit;
  B2469:
    PC := 2472;
    D.Invoke(D.Target(5),6);
    Exit;
  B2472:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(0);
    D.ResultWord(0);
    PC := 2478;
    D.Invoke(D.Target(5),12);
    Exit;
  B2478:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2482;
    D.Invoke(D.Target(5),50);
    Exit;
  B2482:
    v1 := D.Global(10);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Global(10)];
    v3 := LongInt(Int64(v2) * (3));
    D.Words[D.Check(D.Frame^+16)] := v3;
    v4 := D.Words[D.Check(D.Frame^+19)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 = 3);
    if v6=0 then begin D.Step(2507); goto B2507 end else begin D.Step(2497); goto B2497 end;
  B2497:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>20) then D.Trap('range');
    v3 := D.Words[D.Check(D.Frame^+19)];
    v4 := D.Words[D.Check(Int64(v3)+5)];
    D.Words[D.Check(Int64(v1)+(v2))] := v4;
    begin D.Step(2507); goto B2507 end;
  B2507:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) + (1));
    if (v3<0) or (v3>20) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+17)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    v5 := D.Words[D.Check(D.Frame^+18)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(2535); goto B2535 end else begin D.Step(2524); goto B2524 end;
  B2524:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    v3 := LongInt(Int64(v2) + (2));
    if (v3<0) or (v3>20) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+18)];
    D.Words[D.Check(Int64(v1)+(v3))] := v4;
    begin D.Step(2535); goto B2535 end;
  B2535:
    v1 := D.Words[D.Global(10)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(2588); goto B2588 end else begin D.Step(2539); goto B2539 end;
  B2539:
    D.Words[D.Check(D.Frame^+16)] := 0;
    D.Words[D.Check(D.Frame^+22)] := 20;
    begin D.Step(2546); goto B2546 end;
  B2546:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>20) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    v4 := Ord(v3 > 0);
    if v4=0 then begin D.Step(2576); goto B2576 end else begin D.Step(2557); goto B2557 end;
  B2557:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>20) then D.Trap('range');
    v3 := D.Words[D.Check(Int64(v1)+(v2))];
    D.ResultWord(v3);
    D.ResultWord(1);
    PC := 2568;
    D.Invoke(D.Target(8),3);
    Exit;
  B2568:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+16)];
    if (v2<0) or (v2>20) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    begin D.Step(2576); goto B2576 end;
  B2576:
    v1 := D.Words[D.Check(D.Frame^+16)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+16)] := v2;
    v3 := D.Words[D.Check(D.Frame^+22)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(2546); goto B2546 end else begin D.Step(2588); goto B2588 end;
  B2588:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(2601); goto B2601 end else begin D.Step(2596); goto B2596 end;
  B2596:
    D.ResultWord(51);
    PC := 2601;
    D.Invoke(D.Target(1),10);
    Exit;
  B2601:
    PC := 2604;
    D.Invoke(D.Target(1),1);
    Exit;
  B2604:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B2605, B2618, B2619, B2626, B2642, B2645;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2605: goto B2605;
      2618: goto B2618;
      2619: goto B2619;
      2626: goto B2626;
      2642: goto B2642;
      2645: goto B2645;
    else D.Trap('invalid continuation') end;
  B2605:
    D.Reserve(3);
    v1 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.ExternalWord(D.Target(1),8);
    v3 := Ord(v2 = 52);
    if v3=0 then begin D.Step(2619); goto B2619 end else begin D.Step(2618); goto B2618 end;
  B2618:
    D.ReturnFrame();
    Exit;
  B2619:
    D.Words[D.Global(10)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    D.Words[D.Check(D.Frame^+6)] := 20;
    begin D.Step(2626); goto B2626 end;
  B2626:
    v1 := D.Words[D.Global(11)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    if (v2<0) or (v2>20) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v2))] := 0;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(D.Frame^+5)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := Ord(v4 > v5);
    if v6=0 then begin D.Step(2626); goto B2626 end else begin D.Step(2642); goto B2642 end;
  B2642:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2645;
    D.Enter(26,D.Frame^);
    Exit;
  B2645:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B2646, B2656, B2658, B2663, B2669, B2674, B2676, B2681, B2683, B2688;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      2646: goto B2646;
      2656: goto B2656;
      2658: goto B2658;
      2663: goto B2663;
      2669: goto B2669;
      2674: goto B2674;
      2676: goto B2676;
      2681: goto B2681;
      2683: goto B2683;
      2688: goto B2688;
    else D.Trap('invalid continuation') end;
  B2646:
    D.Reserve(1);
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 9);
    if v3=0 then begin D.Step(2658); goto B2658 end else begin D.Step(2656); goto B2656 end;
  B2656:
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B2658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2683); goto B2683 end else begin D.Step(2663); goto B2663 end;
  B2663:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2676); goto B2676 end else begin D.Step(2669); goto B2669 end;
  B2669:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2674;
    D.Invoke(D.Target(7),7);
    Exit;
  B2674:
    D.ResultWord(2);
    D.ReturnFrame();
    Exit;
  B2676:
    D.ResultWord(64);
    PC := 2681;
    D.Invoke(D.Target(1),9);
    Exit;
  B2681:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B2683:
    D.ResultWord(64);
    PC := 2688;
    D.Invoke(D.Target(1),9);
    Exit;
  B2688:
    D.ResultWord(3);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B2690, B2710, B2716, B2721, B2722, B2728, B2733, B2734, B2736, B2743, B2746, B2748, B2751, B2756, B2761, B2764, B2769, B2774, B2777, B2782, B2788, B2793, B2795, B2802, B2807, B2809, B2814, B2820, B2826, B2829, B2831, B2834, B2839, B2844, B2847, B2852, B2857, B2860, B2866, B2871, B2873, B2878, B2884, B2887, B2892, B2897, B2902, B2904, B2909, B2912, B2914, B2917, B2922, B2927, B2930, B2935, B2940, B2943, B2946, B2951, B2956, B2958, B2962, B2967, B2970, B2975, B2978;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2690: goto B2690;
      2710: goto B2710;
      2716: goto B2716;
      2721: goto B2721;
      2722: goto B2722;
      2728: goto B2728;
      2733: goto B2733;
      2734: goto B2734;
      2736: goto B2736;
      2743: goto B2743;
      2746: goto B2746;
      2748: goto B2748;
      2751: goto B2751;
      2756: goto B2756;
      2761: goto B2761;
      2764: goto B2764;
      2769: goto B2769;
      2774: goto B2774;
      2777: goto B2777;
      2782: goto B2782;
      2788: goto B2788;
      2793: goto B2793;
      2795: goto B2795;
      2802: goto B2802;
      2807: goto B2807;
      2809: goto B2809;
      2814: goto B2814;
      2820: goto B2820;
      2826: goto B2826;
      2829: goto B2829;
      2831: goto B2831;
      2834: goto B2834;
      2839: goto B2839;
      2844: goto B2844;
      2847: goto B2847;
      2852: goto B2852;
      2857: goto B2857;
      2860: goto B2860;
      2866: goto B2866;
      2871: goto B2871;
      2873: goto B2873;
      2878: goto B2878;
      2884: goto B2884;
      2887: goto B2887;
      2892: goto B2892;
      2897: goto B2897;
      2902: goto B2902;
      2904: goto B2904;
      2909: goto B2909;
      2912: goto B2912;
      2914: goto B2914;
      2917: goto B2917;
      2922: goto B2922;
      2927: goto B2927;
      2930: goto B2930;
      2935: goto B2935;
      2940: goto B2940;
      2943: goto B2943;
      2946: goto B2946;
      2951: goto B2951;
      2956: goto B2956;
      2958: goto B2958;
      2962: goto B2962;
      2967: goto B2967;
      2970: goto B2970;
      2975: goto B2975;
      2978: goto B2978;
    else D.Trap('invalid continuation') end;
  B2690:
    D.Reserve(5);
    v1 := D.Pool()+53;
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Pool()+57;
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Pool()+61;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Global(3)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5 = 9);
    if v6=0 then begin D.Step(2777); goto B2777 end else begin D.Step(2710); goto B2710 end;
  B2710:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2=0 then begin D.Step(2722); goto B2722 end else begin D.Step(2716); goto B2716 end;
  B2716:
    D.ResultWord(41);
    PC := 2721;
    D.Invoke(D.Target(1),9);
    Exit;
  B2721:
    D.ReturnFrame();
    Exit;
  B2722:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(8)<32) and Odd(Cardinal(v1) shr (8 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2734); goto B2734 end else begin D.Step(2728); goto B2728 end;
  B2728:
    D.ResultWord(41);
    PC := 2733;
    D.Invoke(D.Target(1),9);
    Exit;
  B2733:
    D.ReturnFrame();
    Exit;
  B2734:
    PC := 2736;
    D.Enter(28,D.Frame^);
    Exit;
  B2736:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2774); goto B2774 end else begin D.Step(2743); goto B2743 end;
  B2743:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2746:
    begin D.Step(2970); goto B2970 end;
  B2748:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2756); goto B2756 end else begin D.Step(2751); goto B2751 end;
  B2751:
    D.Words[D.Check(D.Frame^+5)] := 25;
    begin D.Step(2970); goto B2970 end;
  B2756:
    D.Words[D.Check(D.Frame^+5)] := 34;
    begin D.Step(2970); goto B2970 end;
  B2761:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2769); goto B2769 end else begin D.Step(2764); goto B2764 end;
  B2764:
    D.Words[D.Check(D.Frame^+5)] := 22;
    begin D.Step(2970); goto B2970 end;
  B2769:
    D.Words[D.Check(D.Frame^+5)] := 32;
    begin D.Step(2970); goto B2970 end;
  B2774:
    v1 := D.Argument();
    begin D.Step(2970); goto B2970 end;
  B2777:
    v1 := D.Words[D.Global(3)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2956); goto B2956 end else begin D.Step(2782); goto B2782 end;
  B2782:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(17)<32) and Odd(Cardinal(v1) shr (17 and 31)));
    if v2=0 then begin D.Step(2897); goto B2897 end else begin D.Step(2788); goto B2788 end;
  B2788:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(8)<32) and Odd(Cardinal(v1) shr (8 and 31)));
    if v2=0 then begin D.Step(2860); goto B2860 end else begin D.Step(2793); goto B2793 end;
  B2793:
    PC := 2795;
    D.Enter(28,D.Frame^);
    Exit;
  B2795:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(5)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := Ord(v3 = 2);
    if v4=0 then begin D.Step(2809); goto B2809 end else begin D.Step(2802); goto B2802 end;
  B2802:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2807;
    D.Invoke(D.Target(5),40);
    Exit;
  B2807:
    begin D.Step(2820); goto B2820 end;
  B2809:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2814;
    D.Invoke(D.Target(5),33);
    Exit;
  B2814:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2820;
    D.Invoke(D.Target(8),3);
    Exit;
  B2820:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2857); goto B2857 end else begin D.Step(2826); goto B2826 end;
  B2826:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2829:
    begin D.Step(2970); goto B2970 end;
  B2831:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2839); goto B2839 end else begin D.Step(2834); goto B2834 end;
  B2834:
    D.Words[D.Check(D.Frame^+5)] := 29;
    begin D.Step(2970); goto B2970 end;
  B2839:
    D.Words[D.Check(D.Frame^+5)] := 37;
    begin D.Step(2970); goto B2970 end;
  B2844:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2852); goto B2852 end else begin D.Step(2847); goto B2847 end;
  B2847:
    D.Words[D.Check(D.Frame^+5)] := 26;
    begin D.Step(2970); goto B2970 end;
  B2852:
    D.Words[D.Check(D.Frame^+5)] := 41;
    begin D.Step(2970); goto B2970 end;
  B2857:
    v1 := D.Argument();
    begin D.Step(2970); goto B2970 end;
  B2860:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2873); goto B2873 end else begin D.Step(2866); goto B2866 end;
  B2866:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2871;
    D.Invoke(D.Target(5),40);
    Exit;
  B2871:
    begin D.Step(2884); goto B2884 end;
  B2873:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2878;
    D.Invoke(D.Target(5),33);
    Exit;
  B2878:
    v1 := D.Words[D.Global(5)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2884;
    D.Invoke(D.Target(8),3);
    Exit;
  B2884:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2892); goto B2892 end else begin D.Step(2887); goto B2887 end;
  B2887:
    D.Words[D.Check(D.Frame^+5)] := 28;
    begin D.Step(2970); goto B2970 end;
  B2892:
    D.Words[D.Check(D.Frame^+5)] := 36;
    begin D.Step(2970); goto B2970 end;
  B2897:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(8)<32) and Odd(Cardinal(v1) shr (8 and 31)));
    if v2=0 then begin D.Step(2943); goto B2943 end else begin D.Step(2902); goto B2902 end;
  B2902:
    PC := 2904;
    D.Enter(28,D.Frame^);
    Exit;
  B2904:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=3));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2940); goto B2940 end else begin D.Step(2909); goto B2909 end;
  B2909:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2912:
    begin D.Step(2970); goto B2970 end;
  B2914:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2922); goto B2922 end else begin D.Step(2917); goto B2917 end;
  B2917:
    D.Words[D.Check(D.Frame^+5)] := 25;
    begin D.Step(2970); goto B2970 end;
  B2922:
    D.Words[D.Check(D.Frame^+5)] := 34;
    begin D.Step(2970); goto B2970 end;
  B2927:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2935); goto B2935 end else begin D.Step(2930); goto B2930 end;
  B2930:
    D.Words[D.Check(D.Frame^+5)] := 22;
    begin D.Step(2970); goto B2970 end;
  B2935:
    D.Words[D.Check(D.Frame^+5)] := 32;
    begin D.Step(2970); goto B2970 end;
  B2940:
    v1 := D.Argument();
    begin D.Step(2970); goto B2970 end;
  B2943:
    v1 := D.Words[D.Global(12)];
    if v1=0 then begin D.Step(2951); goto B2951 end else begin D.Step(2946); goto B2946 end;
  B2946:
    D.Words[D.Check(D.Frame^+5)] := 24;
    begin D.Step(2970); goto B2970 end;
  B2951:
    D.Words[D.Check(D.Frame^+5)] := 31;
    begin D.Step(2970); goto B2970 end;
  B2956:
    PC := 2958;
    D.Enter(28,D.Frame^);
    Exit;
  B2958:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(12)];
    if v2=0 then begin D.Step(2967); goto B2967 end else begin D.Step(2962); goto B2962 end;
  B2962:
    D.Words[D.Check(D.Frame^+5)] := 30;
    begin D.Step(2970); goto B2970 end;
  B2967:
    D.Words[D.Check(D.Frame^+5)] := 38;
    begin D.Step(2970); goto B2970 end;
  B2970:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2975;
    D.Invoke(D.Target(5),41);
    Exit;
  B2975:
    PC := 2978;
    D.Invoke(D.Target(5),43);
    Exit;
  B2978:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B2979, B2986, B2991, B2997, B2999, B3003, B3009, B3014, B3019, B3025, B3028, B3034, B3038, B3044, B3048, B3053, B3059, B3065, B3068, B3072, B3077, B3078, B3083, B3089, B3092, B3098, B3102, B3108, B3112, B3117, B3123, B3127, B3133, B3136, B3140, B3145, B3146, B3151, B3157, B3160, B3166, B3170, B3176, B3180, B3185, B3191, B3195, B3201, B3204, B3208, B3213, B3214, B3220, B3223;
  var v1, v2: LongInt;
  begin
    case PC of
      2979: goto B2979;
      2986: goto B2986;
      2991: goto B2991;
      2997: goto B2997;
      2999: goto B2999;
      3003: goto B3003;
      3009: goto B3009;
      3014: goto B3014;
      3019: goto B3019;
      3025: goto B3025;
      3028: goto B3028;
      3034: goto B3034;
      3038: goto B3038;
      3044: goto B3044;
      3048: goto B3048;
      3053: goto B3053;
      3059: goto B3059;
      3065: goto B3065;
      3068: goto B3068;
      3072: goto B3072;
      3077: goto B3077;
      3078: goto B3078;
      3083: goto B3083;
      3089: goto B3089;
      3092: goto B3092;
      3098: goto B3098;
      3102: goto B3102;
      3108: goto B3108;
      3112: goto B3112;
      3117: goto B3117;
      3123: goto B3123;
      3127: goto B3127;
      3133: goto B3133;
      3136: goto B3136;
      3140: goto B3140;
      3145: goto B3145;
      3146: goto B3146;
      3151: goto B3151;
      3157: goto B3157;
      3160: goto B3160;
      3166: goto B3166;
      3170: goto B3170;
      3176: goto B3176;
      3180: goto B3180;
      3185: goto B3185;
      3191: goto B3191;
      3195: goto B3195;
      3201: goto B3201;
      3204: goto B3204;
      3208: goto B3208;
      3213: goto B3213;
      3214: goto B3214;
      3220: goto B3220;
      3223: goto B3223;
    else D.Trap('invalid continuation') end;
  B2979:
    D.Reserve(2);
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    if v2=0 then begin D.Step(2999); goto B2999 end else begin D.Step(2986); goto B2986 end;
  B2986:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 2991;
    D.Invoke(D.Target(5),33);
    Exit;
  B2991:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2997;
    D.Invoke(D.Target(8),3);
    Exit;
  B2997:
    begin D.Step(3003); goto B3003 end;
  B2999:
    D.ResultWord(2147483520);
    PC := 3003;
    D.Invoke(D.Target(5),40);
    Exit;
  B3003:
    D.ResultWord(1);
    D.ResultWord(39);
    PC := 3009;
    D.Invoke(D.Target(5),41);
    Exit;
  B3009:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    if v2=0 then begin D.Step(3078); goto B3078 end else begin D.Step(3014); goto B3014 end;
  B3014:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    if v2=0 then begin D.Step(3078); goto B3078 end else begin D.Step(3019); goto B3019 end;
  B3019:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3025;
    D.Invoke(D.Target(8),2);
    Exit;
  B3025:
    PC := 3028;
    D.Invoke(D.Target(7),4);
    Exit;
  B3028:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(181);
    PC := 3034;
    D.Invoke(D.Target(5),9);
    Exit;
  B3034:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3038;
    D.Invoke(D.Target(5),32);
    Exit;
  B3038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3044;
    D.Invoke(D.Target(5),12);
    Exit;
  B3044:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3048;
    D.Invoke(D.Target(5),33);
    Exit;
  B3048:
    D.ResultWord(162);
    PC := 3053;
    D.Invoke(D.Target(5),9);
    Exit;
  B3053:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 3059;
    D.Invoke(D.Target(7),10);
    Exit;
  B3059:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 3065;
    D.Invoke(D.Target(7),10);
    Exit;
  B3065:
    PC := 3068;
    D.Invoke(D.Target(5),43);
    Exit;
  B3068:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3072;
    D.Invoke(D.Target(10),34);
    Exit;
  B3072:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3077;
    D.Invoke(D.Target(8),3);
    Exit;
  B3077:
    D.ReturnFrame();
    Exit;
  B3078:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    if v2=0 then begin D.Step(3146); goto B3146 end else begin D.Step(3083); goto B3083 end;
  B3083:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3089;
    D.Invoke(D.Target(8),2);
    Exit;
  B3089:
    PC := 3092;
    D.Invoke(D.Target(7),4);
    Exit;
  B3092:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(181);
    PC := 3098;
    D.Invoke(D.Target(5),9);
    Exit;
  B3098:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3102;
    D.Invoke(D.Target(5),32);
    Exit;
  B3102:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3108;
    D.Invoke(D.Target(5),12);
    Exit;
  B3108:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3112;
    D.Invoke(D.Target(5),33);
    Exit;
  B3112:
    D.ResultWord(160);
    PC := 3117;
    D.Invoke(D.Target(5),9);
    Exit;
  B3117:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 3123;
    D.Invoke(D.Target(7),10);
    Exit;
  B3123:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3127;
    D.Invoke(D.Target(5),33);
    Exit;
  B3127:
    D.ResultWord(1);
    D.ResultWord(40);
    PC := 3133;
    D.Invoke(D.Target(5),41);
    Exit;
  B3133:
    PC := 3136;
    D.Invoke(D.Target(5),43);
    Exit;
  B3136:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3140;
    D.Invoke(D.Target(10),34);
    Exit;
  B3140:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3145;
    D.Invoke(D.Target(8),3);
    Exit;
  B3145:
    D.ReturnFrame();
    Exit;
  B3146:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    if v2=0 then begin D.Step(3214); goto B3214 end else begin D.Step(3151); goto B3151 end;
  B3151:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3157;
    D.Invoke(D.Target(8),2);
    Exit;
  B3157:
    PC := 3160;
    D.Invoke(D.Target(7),4);
    Exit;
  B3160:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(181);
    PC := 3166;
    D.Invoke(D.Target(5),9);
    Exit;
  B3166:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3170;
    D.Invoke(D.Target(5),32);
    Exit;
  B3170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3176;
    D.Invoke(D.Target(5),12);
    Exit;
  B3176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3180;
    D.Invoke(D.Target(5),33);
    Exit;
  B3180:
    D.ResultWord(162);
    PC := 3185;
    D.Invoke(D.Target(5),9);
    Exit;
  B3185:
    v1 := D.Words[D.Global(9)];
    D.ResultWord(1);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 3191;
    D.Invoke(D.Target(7),10);
    Exit;
  B3191:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 3195;
    D.Invoke(D.Target(5),33);
    Exit;
  B3195:
    D.ResultWord(1);
    D.ResultWord(40);
    PC := 3201;
    D.Invoke(D.Target(5),41);
    Exit;
  B3201:
    PC := 3204;
    D.Invoke(D.Target(5),43);
    Exit;
  B3204:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3208;
    D.Invoke(D.Target(10),34);
    Exit;
  B3208:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 3213;
    D.Invoke(D.Target(8),3);
    Exit;
  B3213:
    D.ReturnFrame();
    Exit;
  B3214:
    D.ResultWord(1);
    D.ResultWord(40);
    PC := 3220;
    D.Invoke(D.Target(5),41);
    Exit;
  B3220:
    PC := 3223;
    D.Invoke(D.Target(5),43);
    Exit;
  B3223:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B3224, B3229, B3237, B3242, B3244, B3246, B3247, B3255, B3260, B3265, B3270, B3273, B3277, B3279, B3281;
  var v1, v2: LongInt;
  begin
    case PC of
      3224: goto B3224;
      3229: goto B3229;
      3237: goto B3237;
      3242: goto B3242;
      3244: goto B3244;
      3246: goto B3246;
      3247: goto B3247;
      3255: goto B3255;
      3260: goto B3260;
      3265: goto B3265;
      3270: goto B3270;
      3273: goto B3273;
      3277: goto B3277;
      3279: goto B3279;
      3281: goto B3281;
    else D.Trap('invalid continuation') end;
  B3224:
    D.Words[D.Global(2)] := 0;
    PC := 3229;
    D.Invoke(D.Target(1),1);
    Exit;
  B3229:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(3242); goto B3242 end else begin D.Step(3237); goto B3237 end;
  B3237:
    D.ResultWord(50);
    PC := 3242;
    D.Invoke(D.Target(1),10);
    Exit;
  B3242:
    PC := 3244;
    D.Enter(20,D.Frame^);
    Exit;
  B3244:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3247); goto B3247 end else begin D.Step(3246); goto B3246 end;
  B3246:
    D.ReturnFrame();
    Exit;
  B3247:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(3260); goto B3260 end else begin D.Step(3255); goto B3255 end;
  B3255:
    D.ResultWord(51);
    PC := 3260;
    D.Invoke(D.Target(1),10);
    Exit;
  B3260:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(4)<32) and Odd(Cardinal(v1) shr (4 and 31)));
    if v2=0 then begin D.Step(3270); goto B3270 end else begin D.Step(3265); goto B3265 end;
  B3265:
    D.ResultWord(46);
    PC := 3270;
    D.Invoke(D.Target(1),9);
    Exit;
  B3270:
    PC := 3273;
    D.Invoke(D.Target(1),1);
    Exit;
  B3273:
    D.Words[D.Global(12)] := 0;
    PC := 3277;
    D.Enter(29,D.Frame^);
    Exit;
  B3277:
    PC := 3279;
    D.Enter(27,D.Frame^);
    Exit;
  B3279:
    PC := 3281;
    D.Enter(30,D.Frame^);
    Exit;
  B3281:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B3282, B3287, B3295, B3297, B3299, B3300, B3308, B3313, B3316, B3318, B3331, B3333, B3335, B3336, B3345, B3353, B3358, B3360, B3363, B3367, B3369, B3371;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3282: goto B3282;
      3287: goto B3287;
      3295: goto B3295;
      3297: goto B3297;
      3299: goto B3299;
      3300: goto B3300;
      3308: goto B3308;
      3313: goto B3313;
      3316: goto B3316;
      3318: goto B3318;
      3331: goto B3331;
      3333: goto B3333;
      3335: goto B3335;
      3336: goto B3336;
      3345: goto B3345;
      3353: goto B3353;
      3358: goto B3358;
      3360: goto B3360;
      3363: goto B3363;
      3367: goto B3367;
      3369: goto B3369;
      3371: goto B3371;
    else D.Trap('invalid continuation') end;
  B3282:
    D.Words[D.Global(2)] := 0;
    PC := 3287;
    D.Invoke(D.Target(1),1);
    Exit;
  B3287:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(3318); goto B3318 end else begin D.Step(3295); goto B3295 end;
  B3295:
    PC := 3297;
    D.Enter(20,D.Frame^);
    Exit;
  B3297:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3300); goto B3300 end else begin D.Step(3299); goto B3299 end;
  B3299:
    D.ReturnFrame();
    Exit;
  B3300:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(3313); goto B3313 end else begin D.Step(3308); goto B3308 end;
  B3308:
    D.ResultWord(51);
    PC := 3313;
    D.Invoke(D.Target(1),10);
    Exit;
  B3313:
    PC := 3316;
    D.Invoke(D.Target(1),1);
    Exit;
  B3316:
    begin D.Step(3363); goto B3363 end;
  B3318:
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 9;
    v2 := D.Global(2);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 21);
    v4 := -(1);
    D.ResultWord(v4);
    PC := 3331;
    D.Invoke(D.Target(5),40);
    Exit;
  B3331:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 3333;
    D.Enter(13,D.Frame^);
    Exit;
  B3333:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3336); goto B3336 end else begin D.Step(3335); goto B3335 end;
  B3335:
    D.ReturnFrame();
    Exit;
  B3336:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 52);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3363); goto B3363 end else begin D.Step(3345); goto B3345 end;
  B3345:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(3360); goto B3360 end else begin D.Step(3353); goto B3353 end;
  B3353:
    D.ResultWord(46);
    PC := 3358;
    D.Invoke(D.Target(1),10);
    Exit;
  B3358:
    begin D.Step(3363); goto B3363 end;
  B3360:
    PC := 3363;
    D.Invoke(D.Target(1),1);
    Exit;
  B3363:
    D.Words[D.Global(12)] := 1;
    PC := 3367;
    D.Enter(29,D.Frame^);
    Exit;
  B3367:
    PC := 3369;
    D.Enter(27,D.Frame^);
    Exit;
  B3369:
    PC := 3371;
    D.Enter(30,D.Frame^);
    Exit;
  B3371:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B3372, B3387, B3390, B3392, B3394, B3395, B3404, B3412, B3417, B3419, B3422, B3426, B3428, B3430;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3372: goto B3372;
      3387: goto B3387;
      3390: goto B3390;
      3392: goto B3392;
      3394: goto B3394;
      3395: goto B3395;
      3404: goto B3404;
      3412: goto B3412;
      3417: goto B3417;
      3419: goto B3419;
      3422: goto B3422;
      3426: goto B3426;
      3428: goto B3428;
      3430: goto B3430;
    else D.Trap('invalid continuation') end;
  B3372:
    D.Words[D.Global(2)] := 0;
    v1 := D.Words[D.Global(3)];
    D.Words[D.Check(Int64(v1)+1)] := 9;
    v2 := D.Global(2);
    v3 := D.Check(v2);
    D.Words[v3] := D.Words[v3] or (1 shl 21);
    v4 := -(1);
    D.ResultWord(v4);
    PC := 3387;
    D.Invoke(D.Target(5),40);
    Exit;
  B3387:
    PC := 3390;
    D.Invoke(D.Target(1),1);
    Exit;
  B3390:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(v1);
    PC := 3392;
    D.Enter(13,D.Frame^);
    Exit;
  B3392:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3395); goto B3395 end else begin D.Step(3394); goto B3394 end;
  B3394:
    D.ReturnFrame();
    Exit;
  B3395:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 52);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3422); goto B3422 end else begin D.Step(3404); goto B3404 end;
  B3404:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    if v2=0 then begin D.Step(3419); goto B3419 end else begin D.Step(3412); goto B3412 end;
  B3412:
    D.ResultWord(46);
    PC := 3417;
    D.Invoke(D.Target(1),10);
    Exit;
  B3417:
    begin D.Step(3422); goto B3422 end;
  B3419:
    PC := 3422;
    D.Invoke(D.Target(1),1);
    Exit;
  B3422:
    D.Words[D.Global(12)] := 0;
    PC := 3426;
    D.Enter(29,D.Frame^);
    Exit;
  B3426:
    PC := 3428;
    D.Enter(27,D.Frame^);
    Exit;
  B3428:
    PC := 3430;
    D.Enter(30,D.Frame^);
    Exit;
  B3430:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3431, B3444, B3445, B3451, B3455, B3462, B3465, B3469, B3470, B3474, B3475, B3479, B3480, B3484, B3485, B3489, B3490, B3494, B3495, B3499, B3500, B3501;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3431: goto B3431;
      3444: goto B3444;
      3445: goto B3445;
      3451: goto B3451;
      3455: goto B3455;
      3462: goto B3462;
      3465: goto B3465;
      3469: goto B3469;
      3470: goto B3470;
      3474: goto B3474;
      3475: goto B3475;
      3479: goto B3479;
      3480: goto B3480;
      3484: goto B3484;
      3485: goto B3485;
      3489: goto B3489;
      3490: goto B3490;
      3494: goto B3494;
      3495: goto B3495;
      3499: goto B3499;
      3500: goto B3500;
      3501: goto B3501;
    else D.Trap('invalid continuation') end;
  B3431:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+65;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    v6 := Ord(v5=0);
    if v6=0 then begin D.Step(3445); goto B3445 end else begin D.Step(3444); goto B3444 end;
  B3444:
    D.ReturnFrame();
    Exit;
  B3445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(3455); goto B3455 end else begin D.Step(3451); goto B3451 end;
  B3451:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3455;
    D.Invoke(D.Target(6),14);
    Exit;
  B3455:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=19));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3500); goto B3500 end else begin D.Step(3462); goto B3462 end;
  B3462:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3465:
    D.ResultWord(3);
    PC := 3469;
    D.Invoke(D.Target(5),35);
    Exit;
  B3469:
    D.ReturnFrame();
    Exit;
  B3470:
    D.ResultWord(5);
    PC := 3474;
    D.Invoke(D.Target(5),35);
    Exit;
  B3474:
    D.ReturnFrame();
    Exit;
  B3475:
    D.ResultWord(4);
    PC := 3479;
    D.Invoke(D.Target(5),35);
    Exit;
  B3479:
    D.ReturnFrame();
    Exit;
  B3480:
    D.ResultWord(1);
    PC := 3484;
    D.Invoke(D.Target(5),35);
    Exit;
  B3484:
    D.ReturnFrame();
    Exit;
  B3485:
    D.ResultWord(0);
    PC := 3489;
    D.Invoke(D.Target(5),35);
    Exit;
  B3489:
    D.ReturnFrame();
    Exit;
  B3490:
    D.ResultWord(6);
    PC := 3494;
    D.Invoke(D.Target(5),35);
    Exit;
  B3494:
    D.ReturnFrame();
    Exit;
  B3495:
    D.ResultWord(2);
    PC := 3499;
    D.Invoke(D.Target(5),35);
    Exit;
  B3499:
    D.ReturnFrame();
    Exit;
  B3500:
    v1 := D.Argument();
    begin D.Step(3501); goto B3501 end;
  B3501:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3502, B3512, B3517, B3518, B3523, B3528, B3531, B3538, B3544, B3547, B3551, B3552, B3558, B3561;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3502: goto B3502;
      3512: goto B3512;
      3517: goto B3517;
      3518: goto B3518;
      3523: goto B3523;
      3528: goto B3528;
      3531: goto B3531;
      3538: goto B3538;
      3544: goto B3544;
      3547: goto B3547;
      3551: goto B3551;
      3552: goto B3552;
      3558: goto B3558;
      3561: goto B3561;
    else D.Trap('invalid continuation') end;
  B3502:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Words[D.Global(2)];
    v3 := Ord((Cardinal(21)<32) and Odd(Cardinal(v2) shr (21 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(3518); goto B3518 end else begin D.Step(3512); goto B3512 end;
  B3512:
    D.ResultWord(40);
    PC := 3517;
    D.Invoke(D.Target(1),9);
    Exit;
  B3517:
    D.ReturnFrame();
    Exit;
  B3518:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 3523;
    D.Invoke(D.Target(5),41);
    Exit;
  B3523:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(3)<32) and Odd(Cardinal(v1) shr (3 and 31)));
    if v2=0 then begin D.Step(3552); goto B3552 end else begin D.Step(3528); goto B3528 end;
  B3528:
    PC := 3531;
    D.Invoke(D.Target(7),4);
    Exit;
  B3531:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v1;
    D.ResultWord(v1);
    D.ResultWord(1);
    D.ResultWord(0);
    PC := 3538;
    D.Invoke(D.Target(5),12);
    Exit;
  B3538:
    v1 := D.Words[D.Global(8)];
    D.ResultWord(0);
    D.ResultWord(0);
    D.ResultWord(v1);
    PC := 3544;
    D.Invoke(D.Target(7),10);
    Exit;
  B3544:
    PC := 3547;
    D.Invoke(D.Target(5),43);
    Exit;
  B3547:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3551;
    D.Invoke(D.Target(10),34);
    Exit;
  B3551:
    D.ReturnFrame();
    Exit;
  B3552:
    D.ResultWord(1);
    D.ResultWord(40);
    PC := 3558;
    D.Invoke(D.Target(5),41);
    Exit;
  B3558:
    PC := 3561;
    D.Invoke(D.Target(5),43);
    Exit;
  B3561:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B3562, B3573, B3578, B3588, B3593, B3597, B3601;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3562: goto B3562;
      3573: goto B3573;
      3578: goto B3578;
      3588: goto B3588;
      3593: goto B3593;
      3597: goto B3597;
      3601: goto B3601;
    else D.Trap('invalid continuation') end;
  B3562:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(5);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Global(2)];
    v5 := Ord((Cardinal(v3)<32) and Odd(Cardinal(v4) shr (v3 and 31)));
    if v5=0 then begin D.Step(3578); goto B3578 end else begin D.Step(3573); goto B3573 end;
  B3573:
    D.ResultWord(47);
    PC := 3578;
    D.Invoke(D.Target(1),9);
    Exit;
  B3578:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    PC := 3588;
    D.Invoke(D.Target(1),1);
    Exit;
  B3588:
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 3593;
    D.Invoke(D.Target(5),38);
    Exit;
  B3593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 3597;
    D.Invoke(D.Target(4),4);
    Exit;
  B3597:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3601;
    D.Enter(31,D.Frame^);
    Exit;
  B3601:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine4;
  label B3602, B3615, B3623, B3628, B3633, B3640, B3643, B3647, B3650, B3652, B3654, B3656, B3661, B3664, B3666, B3667, B3669, B3672, B3674, B3677, B3679, B3683, B3685, B3688, B3690, B3693, B3695, B3701, B3706, B3714, B3719, B3723, B3728, B3730, B3735, B3740, B3747, B3752, B3756, B3762, B3768, B3773, B3775, B3779, B3783, B3785, B3787, B3789, B3790, B3795, B3798, B3807, B3812, B3820, B3825, B3828;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3602: goto B3602;
      3615: goto B3615;
      3623: goto B3623;
      3628: goto B3628;
      3633: goto B3633;
      3640: goto B3640;
      3643: goto B3643;
      3647: goto B3647;
      3650: goto B3650;
      3652: goto B3652;
      3654: goto B3654;
      3656: goto B3656;
      3661: goto B3661;
      3664: goto B3664;
      3666: goto B3666;
      3667: goto B3667;
      3669: goto B3669;
      3672: goto B3672;
      3674: goto B3674;
      3677: goto B3677;
      3679: goto B3679;
      3683: goto B3683;
      3685: goto B3685;
      3688: goto B3688;
      3690: goto B3690;
      3693: goto B3693;
      3695: goto B3695;
      3701: goto B3701;
      3706: goto B3706;
      3714: goto B3714;
      3719: goto B3719;
      3723: goto B3723;
      3728: goto B3728;
      3730: goto B3730;
      3735: goto B3735;
      3740: goto B3740;
      3747: goto B3747;
      3752: goto B3752;
      3756: goto B3756;
      3762: goto B3762;
      3768: goto B3768;
      3773: goto B3773;
      3775: goto B3775;
      3779: goto B3779;
      3783: goto B3783;
      3785: goto B3785;
      3787: goto B3787;
      3789: goto B3789;
      3790: goto B3790;
      3795: goto B3795;
      3798: goto B3798;
      3807: goto B3807;
      3812: goto B3812;
      3820: goto B3820;
      3825: goto B3825;
      3828: goto B3828;
    else D.Trap('invalid continuation') end;
  B3602:
    D.Reserve(4);
    v1 := D.Pool()+85;
    D.Words[D.Check(D.Frame^+7)] := v1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 3615;
    D.Invoke(D.Target(1),1);
    Exit;
  B3615:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(3628); goto B3628 end else begin D.Step(3623); goto B3623 end;
  B3623:
    D.ResultWord(50);
    PC := 3628;
    D.Invoke(D.Target(1),10);
    Exit;
  B3628:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 3633;
    D.Invoke(D.Target(1),15);
    Exit;
  B3633:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=23));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3789); goto B3789 end else begin D.Step(3640); goto B3640 end;
  B3640:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3643:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3656); goto B3656 end else begin D.Step(3647); goto B3647 end;
  B3647:
    PC := 3650;
    D.Invoke(D.Target(1),1);
    Exit;
  B3650:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 3652;
    D.Enter(12,D.Frame^);
    Exit;
  B3652:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3798); goto B3798 end else begin D.Step(3654); goto B3654 end;
  B3654:
    begin D.Step(3798); goto B3798 end;
  B3656:
    D.ResultWord(41);
    PC := 3661;
    D.Invoke(D.Target(1),9);
    Exit;
  B3661:
    PC := 3664;
    D.Invoke(D.Target(1),1);
    Exit;
  B3664:
    begin D.Step(3798); goto B3798 end;
  B3666:
    PC := 3667;
    D.Enter(14,D.Frame^);
    Exit;
  B3667:
    begin D.Step(3798); goto B3798 end;
  B3669:
    D.ResultWord(7);
    PC := 3672;
    D.Enter(33,D.Frame^);
    Exit;
  B3672:
    begin D.Step(3798); goto B3798 end;
  B3674:
    D.ResultWord(9);
    PC := 3677;
    D.Enter(33,D.Frame^);
    Exit;
  B3677:
    begin D.Step(3798); goto B3798 end;
  B3679:
    D.ResultWord(19);
    PC := 3683;
    D.Enter(33,D.Frame^);
    Exit;
  B3683:
    begin D.Step(3798); goto B3798 end;
  B3685:
    D.ResultWord(0);
    PC := 3688;
    D.Enter(33,D.Frame^);
    Exit;
  B3688:
    begin D.Step(3798); goto B3798 end;
  B3690:
    D.ResultWord(1);
    PC := 3693;
    D.Enter(33,D.Frame^);
    Exit;
  B3693:
    begin D.Step(3798); goto B3798 end;
  B3695:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(16)<32) and Odd(Cardinal(v1) shr (16 and 31)));
    if v2=0 then begin D.Step(3706); goto B3706 end else begin D.Step(3701); goto B3701 end;
  B3701:
    D.ResultWord(47);
    PC := 3706;
    D.Invoke(D.Target(1),9);
    Exit;
  B3706:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 16);
    PC := 3714;
    D.Invoke(D.Target(1),1);
    Exit;
  B3714:
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 3719;
    D.Invoke(D.Target(5),38);
    Exit;
  B3719:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 3723;
    D.Invoke(D.Target(4),8);
    Exit;
  B3723:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(16);
    PC := 3728;
    D.Enter(31,D.Frame^);
    Exit;
  B3728:
    begin D.Step(3798); goto B3798 end;
  B3730:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    if v2=0 then begin D.Step(3740); goto B3740 end else begin D.Step(3735); goto B3735 end;
  B3735:
    D.ResultWord(47);
    PC := 3740;
    D.Invoke(D.Target(1),9);
    Exit;
  B3740:
    v1 := D.Global(2);
    v2 := D.Check(v1);
    D.Words[v2] := D.Words[v2] or (1 shl 10);
    PC := 3747;
    D.Invoke(D.Target(1),1);
    Exit;
  B3747:
    D.ResultWord(1);
    D.ResultWord(2);
    PC := 3752;
    D.Invoke(D.Target(5),38);
    Exit;
  B3752:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 3756;
    D.Invoke(D.Target(4),8);
    Exit;
  B3756:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(3775); goto B3775 end else begin D.Step(3762); goto B3762 end;
  B3762:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(3775); goto B3775 end else begin D.Step(3768); goto B3768 end;
  B3768:
    D.ResultWord(53);
    PC := 3773;
    D.Invoke(D.Target(1),9);
    Exit;
  B3773:
    begin D.Step(3779); goto B3779 end;
  B3775:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 3779;
    D.Invoke(D.Target(6),3);
    Exit;
  B3779:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    D.ResultWord(10);
    PC := 3783;
    D.Enter(31,D.Frame^);
    Exit;
  B3783:
    begin D.Step(3798); goto B3798 end;
  B3785:
    PC := 3787;
    D.Enter(18,D.Frame^);
    Exit;
  B3787:
    begin D.Step(3798); goto B3798 end;
  B3789:
    v1 := D.Argument();
    begin D.Step(3790); goto B3790 end;
  B3790:
    D.ResultWord(46);
    PC := 3795;
    D.Invoke(D.Target(1),9);
    Exit;
  B3795:
    PC := 3798;
    D.Invoke(D.Target(1),1);
    Exit;
  B3798:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3812); goto B3812 end else begin D.Step(3807); goto B3807 end;
  B3807:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3628); goto B3628 end;
  B3812:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(3825); goto B3825 end else begin D.Step(3820); goto B3820 end;
  B3820:
    D.ResultWord(51);
    PC := 3825;
    D.Invoke(D.Target(1),10);
    Exit;
  B3825:
    D.ResultWord(1);
    PC := 3828;
    D.Enter(32,D.Frame^);
    Exit;
  B3828:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B3829, B3842, B3850, B3855, B3860, B3869, B3872, B3876, B3879, B3881, B3883, B3885, B3890, B3893, B3895, B3896, B3898, B3902, B3904, B3906, B3908, B3910, B3912, B3913, B3918, B3921, B3930, B3935, B3943, B3948, B3953, B3958, B3964, B3966, B3970, B3973;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      3829: goto B3829;
      3842: goto B3842;
      3850: goto B3850;
      3855: goto B3855;
      3860: goto B3860;
      3869: goto B3869;
      3872: goto B3872;
      3876: goto B3876;
      3879: goto B3879;
      3881: goto B3881;
      3883: goto B3883;
      3885: goto B3885;
      3890: goto B3890;
      3893: goto B3893;
      3895: goto B3895;
      3896: goto B3896;
      3898: goto B3898;
      3902: goto B3902;
      3904: goto B3904;
      3906: goto B3906;
      3908: goto B3908;
      3910: goto B3910;
      3912: goto B3912;
      3913: goto B3913;
      3918: goto B3918;
      3921: goto B3921;
      3930: goto B3930;
      3935: goto B3935;
      3943: goto B3943;
      3948: goto B3948;
      3953: goto B3953;
      3958: goto B3958;
      3964: goto B3964;
      3966: goto B3966;
      3970: goto B3970;
      3973: goto B3973;
    else D.Trap('invalid continuation') end;
  B3829:
    D.Reserve(3);
    v1 := D.Pool()+109;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 3842;
    D.Invoke(D.Target(1),1);
    Exit;
  B3842:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(3855); goto B3855 end else begin D.Step(3850); goto B3850 end;
  B3850:
    D.ResultWord(50);
    PC := 3855;
    D.Invoke(D.Target(1),10);
    Exit;
  B3855:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 3860;
    D.Invoke(D.Target(1),15);
    Exit;
  B3860:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := Ord((v2>=0) and (v2<=20));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(3912); goto B3912 end else begin D.Step(3869); goto B3869 end;
  B3869:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3872:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3885); goto B3885 end else begin D.Step(3876); goto B3876 end;
  B3876:
    PC := 3879;
    D.Invoke(D.Target(1),1);
    Exit;
  B3879:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 3881;
    D.Enter(12,D.Frame^);
    Exit;
  B3881:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3921); goto B3921 end else begin D.Step(3883); goto B3883 end;
  B3883:
    begin D.Step(3921); goto B3921 end;
  B3885:
    D.ResultWord(41);
    PC := 3890;
    D.Invoke(D.Target(1),9);
    Exit;
  B3890:
    PC := 3893;
    D.Invoke(D.Target(1),1);
    Exit;
  B3893:
    begin D.Step(3921); goto B3921 end;
  B3895:
    PC := 3896;
    D.Enter(14,D.Frame^);
    Exit;
  B3896:
    begin D.Step(3921); goto B3921 end;
  B3898:
    D.ResultWord(19);
    PC := 3902;
    D.Enter(33,D.Frame^);
    Exit;
  B3902:
    begin D.Step(3921); goto B3921 end;
  B3904:
    PC := 3906;
    D.Enter(17,D.Frame^);
    Exit;
  B3906:
    begin D.Step(3921); goto B3921 end;
  B3908:
    PC := 3910;
    D.Enter(18,D.Frame^);
    Exit;
  B3910:
    begin D.Step(3921); goto B3921 end;
  B3912:
    v1 := D.Argument();
    begin D.Step(3913); goto B3913 end;
  B3913:
    D.ResultWord(46);
    PC := 3918;
    D.Invoke(D.Target(1),9);
    Exit;
  B3918:
    PC := 3921;
    D.Invoke(D.Target(1),1);
    Exit;
  B3921:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(3935); goto B3935 end else begin D.Step(3930); goto B3930 end;
  B3930:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(3855); goto B3855 end;
  B3935:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(3948); goto B3948 end else begin D.Step(3943); goto B3943 end;
  B3943:
    D.ResultWord(51);
    PC := 3948;
    D.Invoke(D.Target(1),10);
    Exit;
  B3948:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    if v2=0 then begin D.Step(3966); goto B3966 end else begin D.Step(3953); goto B3953 end;
  B3953:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 3958;
    D.Invoke(D.Target(5),33);
    Exit;
  B3958:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3964;
    D.Invoke(D.Target(8),3);
    Exit;
  B3964:
    begin D.Step(3970); goto B3970 end;
  B3966:
    D.ResultWord(2147483520);
    PC := 3970;
    D.Invoke(D.Target(5),40);
    Exit;
  B3970:
    D.ResultWord(2);
    PC := 3973;
    D.Enter(32,D.Frame^);
    Exit;
  B3973:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B3974, B3980, B3985, B3995, B3999;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      3974: goto B3974;
      3980: goto B3980;
      3985: goto B3985;
      3995: goto B3995;
      3999: goto B3999;
    else D.Trap('invalid continuation') end;
  B3974:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v3) shr (v2 and 31)));
    if v4=0 then begin D.Step(3985); goto B3985 end else begin D.Step(3980); goto B3980 end;
  B3980:
    D.ResultWord(47);
    PC := 3985;
    D.Invoke(D.Target(1),9);
    Exit;
  B3985:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    PC := 3995;
    D.Invoke(D.Target(1),1);
    Exit;
  B3995:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 3999;
    D.Invoke(D.Target(4),4);
    Exit;
  B3999:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4000, B4006, B4011, B4021, B4025, B4031, B4037, B4042;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4000: goto B4000;
      4006: goto B4006;
      4011: goto B4011;
      4021: goto B4021;
      4025: goto B4025;
      4031: goto B4031;
      4037: goto B4037;
      4042: goto B4042;
    else D.Trap('invalid continuation') end;
  B4000:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v3) shr (v2 and 31)));
    if v4=0 then begin D.Step(4011); goto B4011 end else begin D.Step(4006); goto B4006 end;
  B4006:
    D.ResultWord(47);
    PC := 4011;
    D.Invoke(D.Target(1),9);
    Exit;
  B4011:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    PC := 4021;
    D.Invoke(D.Target(1),1);
    Exit;
  B4021:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4025;
    D.Invoke(D.Target(4),4);
    Exit;
  B4025:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(4042); goto B4042 end else begin D.Step(4031); goto B4031 end;
  B4031:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(4042); goto B4042 end else begin D.Step(4037); goto B4037 end;
  B4037:
    D.ResultWord(53);
    PC := 4042;
    D.Invoke(D.Target(1),9);
    Exit;
  B4042:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4043, B4049, B4054, B4064, B4068, B4074, B4080, B4085;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4043: goto B4043;
      4049: goto B4049;
      4054: goto B4054;
      4064: goto B4064;
      4068: goto B4068;
      4074: goto B4074;
      4080: goto B4080;
      4085: goto B4085;
    else D.Trap('invalid continuation') end;
  B4043:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v3) shr (v2 and 31)));
    if v4=0 then begin D.Step(4054); goto B4054 end else begin D.Step(4049); goto B4049 end;
  B4049:
    D.ResultWord(47);
    PC := 4054;
    D.Invoke(D.Target(1),9);
    Exit;
  B4054:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    PC := 4064;
    D.Invoke(D.Target(1),1);
    Exit;
  B4064:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4068;
    D.Invoke(D.Target(4),8);
    Exit;
  B4068:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(4085); goto B4085 end else begin D.Step(4074); goto B4074 end;
  B4074:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(4085); goto B4085 end else begin D.Step(4080); goto B4080 end;
  B4080:
    D.ResultWord(53);
    PC := 4085;
    D.Invoke(D.Target(1),9);
    Exit;
  B4085:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4086, B4092, B4097, B4107, B4111, B4117, B4123, B4128;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4086: goto B4086;
      4092: goto B4092;
      4097: goto B4097;
      4107: goto B4107;
      4111: goto B4111;
      4117: goto B4117;
      4123: goto B4123;
      4128: goto B4128;
    else D.Trap('invalid continuation') end;
  B4086:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Global(2)];
    v4 := Ord((Cardinal(v2)<32) and Odd(Cardinal(v3) shr (v2 and 31)));
    if v4=0 then begin D.Step(4097); goto B4097 end else begin D.Step(4092); goto B4092 end;
  B4092:
    D.ResultWord(47);
    PC := 4097;
    D.Invoke(D.Target(1),9);
    Exit;
  B4097:
    v1 := D.Global(2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>23) then D.Trap('range');
    v3 := D.Check(v1);
    if Cardinal(v2)>31 then D.Trap('set element');
    D.Words[v3] := D.Words[v3] or (1 shl v2);
    PC := 4107;
    D.Invoke(D.Target(1),1);
    Exit;
  B4107:
    v1 := D.Words[D.Global(7)];
    D.ResultWord(v1);
    PC := 4111;
    D.Invoke(D.Target(4),3);
    Exit;
  B4111:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 3);
    if v3=0 then begin D.Step(4128); goto B4128 end else begin D.Step(4117); goto B4117 end;
  B4117:
    v1 := D.Words[D.Global(7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(4128); goto B4128 end else begin D.Step(4123); goto B4123 end;
  B4123:
    D.ResultWord(53);
    PC := 4128;
    D.Invoke(D.Target(1),9);
    Exit;
  B4128:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B4129, B4142, B4150, B4155, B4160, B4167, B4170, B4174, B4177, B4179, B4181, B4183, B4188, B4191, B4193, B4198, B4203, B4204, B4206, B4212, B4217, B4220, B4222, B4225, B4227, B4230, B4232, B4235, B4237, B4240, B4242, B4245, B4247, B4250, B4252, B4255, B4257, B4260, B4262, B4265, B4267, B4270, B4272, B4275, B4277, B4280, B4282, B4285, B4287, B4290, B4292, B4294, B4296, B4297, B4302, B4305, B4314, B4319, B4327, B4332, B4338, B4341, B4344, B4349, B4354;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4129: goto B4129;
      4142: goto B4142;
      4150: goto B4150;
      4155: goto B4155;
      4160: goto B4160;
      4167: goto B4167;
      4170: goto B4170;
      4174: goto B4174;
      4177: goto B4177;
      4179: goto B4179;
      4181: goto B4181;
      4183: goto B4183;
      4188: goto B4188;
      4191: goto B4191;
      4193: goto B4193;
      4198: goto B4198;
      4203: goto B4203;
      4204: goto B4204;
      4206: goto B4206;
      4212: goto B4212;
      4217: goto B4217;
      4220: goto B4220;
      4222: goto B4222;
      4225: goto B4225;
      4227: goto B4227;
      4230: goto B4230;
      4232: goto B4232;
      4235: goto B4235;
      4237: goto B4237;
      4240: goto B4240;
      4242: goto B4242;
      4245: goto B4245;
      4247: goto B4247;
      4250: goto B4250;
      4252: goto B4252;
      4255: goto B4255;
      4257: goto B4257;
      4260: goto B4260;
      4262: goto B4262;
      4265: goto B4265;
      4267: goto B4267;
      4270: goto B4270;
      4272: goto B4272;
      4275: goto B4275;
      4277: goto B4277;
      4280: goto B4280;
      4282: goto B4282;
      4285: goto B4285;
      4287: goto B4287;
      4290: goto B4290;
      4292: goto B4292;
      4294: goto B4294;
      4296: goto B4296;
      4297: goto B4297;
      4302: goto B4302;
      4305: goto B4305;
      4314: goto B4314;
      4319: goto B4319;
      4327: goto B4327;
      4332: goto B4332;
      4338: goto B4338;
      4341: goto B4341;
      4344: goto B4344;
      4349: goto B4349;
      4354: goto B4354;
    else D.Trap('invalid continuation') end;
  B4129:
    D.Reserve(3);
    v1 := D.Pool()+130;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 4142;
    D.Invoke(D.Target(1),1);
    Exit;
  B4142:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(4155); goto B4155 end else begin D.Step(4150); goto B4150 end;
  B4150:
    D.ResultWord(50);
    PC := 4155;
    D.Invoke(D.Target(1),10);
    Exit;
  B4155:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4160;
    D.Invoke(D.Target(1),15);
    Exit;
  B4160:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord((v1>=0) and (v1<=23));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4296); goto B4296 end else begin D.Step(4167); goto B4167 end;
  B4167:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4170:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4183); goto B4183 end else begin D.Step(4174); goto B4174 end;
  B4174:
    PC := 4177;
    D.Invoke(D.Target(1),1);
    Exit;
  B4177:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4179;
    D.Enter(12,D.Frame^);
    Exit;
  B4179:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4305); goto B4305 end else begin D.Step(4181); goto B4181 end;
  B4181:
    begin D.Step(4305); goto B4305 end;
  B4183:
    D.ResultWord(41);
    PC := 4188;
    D.Invoke(D.Target(1),9);
    Exit;
  B4188:
    PC := 4191;
    D.Invoke(D.Target(1),1);
    Exit;
  B4191:
    begin D.Step(4305); goto B4305 end;
  B4193:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(9)<32) and Odd(Cardinal(v1) shr (9 and 31)));
    if v2=0 then begin D.Step(4203); goto B4203 end else begin D.Step(4198); goto B4198 end;
  B4198:
    D.ResultWord(47);
    PC := 4203;
    D.Invoke(D.Target(1),9);
    Exit;
  B4203:
    PC := 4204;
    D.Enter(14,D.Frame^);
    Exit;
  B4204:
    begin D.Step(4305); goto B4305 end;
  B4206:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    if v2=0 then begin D.Step(4217); goto B4217 end else begin D.Step(4212); goto B4212 end;
  B4212:
    D.ResultWord(47);
    PC := 4217;
    D.Invoke(D.Target(1),9);
    Exit;
  B4217:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4220;
    D.Enter(34,D.Frame^);
    Exit;
  B4220:
    begin D.Step(4305); goto B4305 end;
  B4222:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4225;
    D.Enter(35,D.Frame^);
    Exit;
  B4225:
    begin D.Step(4305); goto B4305 end;
  B4227:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4230;
    D.Enter(35,D.Frame^);
    Exit;
  B4230:
    begin D.Step(4305); goto B4305 end;
  B4232:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4235;
    D.Enter(35,D.Frame^);
    Exit;
  B4235:
    begin D.Step(4305); goto B4305 end;
  B4237:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4240;
    D.Enter(35,D.Frame^);
    Exit;
  B4240:
    begin D.Step(4305); goto B4305 end;
  B4242:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4245;
    D.Enter(36,D.Frame^);
    Exit;
  B4245:
    begin D.Step(4305); goto B4305 end;
  B4247:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4250;
    D.Enter(36,D.Frame^);
    Exit;
  B4250:
    begin D.Step(4305); goto B4305 end;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4255;
    D.Enter(37,D.Frame^);
    Exit;
  B4255:
    begin D.Step(4305); goto B4305 end;
  B4257:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4260;
    D.Enter(37,D.Frame^);
    Exit;
  B4260:
    begin D.Step(4305); goto B4305 end;
  B4262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4265;
    D.Enter(36,D.Frame^);
    Exit;
  B4265:
    begin D.Step(4305); goto B4305 end;
  B4267:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4270;
    D.Enter(35,D.Frame^);
    Exit;
  B4270:
    begin D.Step(4305); goto B4305 end;
  B4272:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4275;
    D.Enter(35,D.Frame^);
    Exit;
  B4275:
    begin D.Step(4305); goto B4305 end;
  B4277:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4280;
    D.Enter(36,D.Frame^);
    Exit;
  B4280:
    begin D.Step(4305); goto B4305 end;
  B4282:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4285;
    D.Enter(35,D.Frame^);
    Exit;
  B4285:
    begin D.Step(4305); goto B4305 end;
  B4287:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4290;
    D.Enter(35,D.Frame^);
    Exit;
  B4290:
    begin D.Step(4305); goto B4305 end;
  B4292:
    PC := 4294;
    D.Enter(18,D.Frame^);
    Exit;
  B4294:
    begin D.Step(4305); goto B4305 end;
  B4296:
    v1 := D.Argument();
    begin D.Step(4297); goto B4297 end;
  B4297:
    D.ResultWord(46);
    PC := 4302;
    D.Invoke(D.Target(1),9);
    Exit;
  B4302:
    PC := 4305;
    D.Invoke(D.Target(1),1);
    Exit;
  B4305:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4319); goto B4319 end else begin D.Step(4314); goto B4314 end;
  B4314:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4155); goto B4155 end;
  B4319:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(4332); goto B4332 end else begin D.Step(4327); goto B4327 end;
  B4327:
    D.ResultWord(51);
    PC := 4332;
    D.Invoke(D.Target(1),10);
    Exit;
  B4332:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    if v2<>0 then begin D.ResultWord(1); begin D.Step(4341); goto B4341 end end else begin D.Step(4338); goto B4338 end;
  B4338:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(9)<32) and Odd(Cardinal(v1) shr (9 and 31)));
    D.ResultWord(v2);
    begin D.Step(4341); goto B4341 end;
  B4341:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4349); goto B4349 end else begin D.Step(4344); goto B4344 end;
  B4344:
    D.ResultWord(40);
    PC := 4349;
    D.Invoke(D.Target(1),9);
    Exit;
  B4349:
    D.ResultWord(64);
    PC := 4354;
    D.Invoke(D.Target(1),9);
    Exit;
  B4354:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B4355, B4368, B4376, B4381, B4390, B4393, B4397, B4400, B4402, B4404, B4406, B4411, B4414, B4416, B4417, B4419, B4421, B4423, B4425, B4427, B4428, B4433, B4436, B4445, B4450, B4458, B4463, B4470, B4475, B4477, B4479, B4480, B4485, B4490, B4496, B4498, B4502, B4505;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4355: goto B4355;
      4368: goto B4368;
      4376: goto B4376;
      4381: goto B4381;
      4390: goto B4390;
      4393: goto B4393;
      4397: goto B4397;
      4400: goto B4400;
      4402: goto B4402;
      4404: goto B4404;
      4406: goto B4406;
      4411: goto B4411;
      4414: goto B4414;
      4416: goto B4416;
      4417: goto B4417;
      4419: goto B4419;
      4421: goto B4421;
      4423: goto B4423;
      4425: goto B4425;
      4427: goto B4427;
      4428: goto B4428;
      4433: goto B4433;
      4436: goto B4436;
      4445: goto B4445;
      4450: goto B4450;
      4458: goto B4458;
      4463: goto B4463;
      4470: goto B4470;
      4475: goto B4475;
      4477: goto B4477;
      4479: goto B4479;
      4480: goto B4480;
      4485: goto B4485;
      4490: goto B4490;
      4496: goto B4496;
      4498: goto B4498;
      4502: goto B4502;
      4505: goto B4505;
    else D.Trap('invalid continuation') end;
  B4355:
    D.Reserve(3);
    v1 := D.Pool()+154;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 4368;
    D.Invoke(D.Target(1),1);
    Exit;
  B4368:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(4477); goto B4477 end else begin D.Step(4376); goto B4376 end;
  B4376:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4381;
    D.Invoke(D.Target(1),15);
    Exit;
  B4381:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := Ord((v2>=0) and (v2<=20));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4427); goto B4427 end else begin D.Step(4390); goto B4390 end;
  B4390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4393:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4406); goto B4406 end else begin D.Step(4397); goto B4397 end;
  B4397:
    PC := 4400;
    D.Invoke(D.Target(1),1);
    Exit;
  B4400:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4402;
    D.Enter(12,D.Frame^);
    Exit;
  B4402:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4436); goto B4436 end else begin D.Step(4404); goto B4404 end;
  B4404:
    begin D.Step(4436); goto B4436 end;
  B4406:
    D.ResultWord(41);
    PC := 4411;
    D.Invoke(D.Target(1),9);
    Exit;
  B4411:
    PC := 4414;
    D.Invoke(D.Target(1),1);
    Exit;
  B4414:
    begin D.Step(4436); goto B4436 end;
  B4416:
    PC := 4417;
    D.Enter(14,D.Frame^);
    Exit;
  B4417:
    begin D.Step(4436); goto B4436 end;
  B4419:
    PC := 4421;
    D.Enter(17,D.Frame^);
    Exit;
  B4421:
    begin D.Step(4436); goto B4436 end;
  B4423:
    PC := 4425;
    D.Enter(18,D.Frame^);
    Exit;
  B4425:
    begin D.Step(4436); goto B4436 end;
  B4427:
    v1 := D.Argument();
    begin D.Step(4428); goto B4428 end;
  B4428:
    D.ResultWord(46);
    PC := 4433;
    D.Invoke(D.Target(1),9);
    Exit;
  B4433:
    PC := 4436;
    D.Invoke(D.Target(1),1);
    Exit;
  B4436:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4450); goto B4450 end else begin D.Step(4445); goto B4445 end;
  B4445:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4376); goto B4376 end;
  B4450:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(4463); goto B4463 end else begin D.Step(4458); goto B4458 end;
  B4458:
    D.ResultWord(51);
    PC := 4463;
    D.Invoke(D.Target(1),10);
    Exit;
  B4463:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4480); goto B4480 end else begin D.Step(4470); goto B4470 end;
  B4470:
    D.ResultWord(40);
    PC := 4475;
    D.Invoke(D.Target(1),9);
    Exit;
  B4475:
    begin D.Step(4480); goto B4480 end;
  B4477:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4479;
    D.Enter(12,D.Frame^);
    Exit;
  B4479:
    v1 := D.Argument();
    begin D.Step(4480); goto B4480 end;
  B4480:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    if v2=0 then begin D.Step(4498); goto B4498 end else begin D.Step(4485); goto B4485 end;
  B4485:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 4490;
    D.Invoke(D.Target(5),33);
    Exit;
  B4490:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4496;
    D.Invoke(D.Target(8),3);
    Exit;
  B4496:
    begin D.Step(4502); goto B4502 end;
  B4498:
    D.ResultWord(2147483520);
    PC := 4502;
    D.Invoke(D.Target(5),40);
    Exit;
  B4502:
    D.ResultWord(4);
    PC := 4505;
    D.Enter(32,D.Frame^);
    Exit;
  B4505:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B4506, B4519, B4527, B4532, B4541, B4544, B4548, B4551, B4553, B4555, B4557, B4562, B4565, B4567, B4568, B4570, B4572, B4574, B4576, B4578, B4579, B4584, B4587, B4596, B4601, B4609, B4614, B4621, B4626, B4628, B4630, B4631, B4636, B4641, B4647, B4649, B4653, B4656;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4506: goto B4506;
      4519: goto B4519;
      4527: goto B4527;
      4532: goto B4532;
      4541: goto B4541;
      4544: goto B4544;
      4548: goto B4548;
      4551: goto B4551;
      4553: goto B4553;
      4555: goto B4555;
      4557: goto B4557;
      4562: goto B4562;
      4565: goto B4565;
      4567: goto B4567;
      4568: goto B4568;
      4570: goto B4570;
      4572: goto B4572;
      4574: goto B4574;
      4576: goto B4576;
      4578: goto B4578;
      4579: goto B4579;
      4584: goto B4584;
      4587: goto B4587;
      4596: goto B4596;
      4601: goto B4601;
      4609: goto B4609;
      4614: goto B4614;
      4621: goto B4621;
      4626: goto B4626;
      4628: goto B4628;
      4630: goto B4630;
      4631: goto B4631;
      4636: goto B4636;
      4641: goto B4641;
      4647: goto B4647;
      4649: goto B4649;
      4653: goto B4653;
      4656: goto B4656;
    else D.Trap('invalid continuation') end;
  B4506:
    D.Reserve(3);
    v1 := D.Pool()+175;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 4519;
    D.Invoke(D.Target(1),1);
    Exit;
  B4519:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(4628); goto B4628 end else begin D.Step(4527); goto B4527 end;
  B4527:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4532;
    D.Invoke(D.Target(1),15);
    Exit;
  B4532:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := Ord((v2>=0) and (v2<=20));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4578); goto B4578 end else begin D.Step(4541); goto B4541 end;
  B4541:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4557); goto B4557 end else begin D.Step(4548); goto B4548 end;
  B4548:
    PC := 4551;
    D.Invoke(D.Target(1),1);
    Exit;
  B4551:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4553;
    D.Enter(12,D.Frame^);
    Exit;
  B4553:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4587); goto B4587 end else begin D.Step(4555); goto B4555 end;
  B4555:
    begin D.Step(4587); goto B4587 end;
  B4557:
    D.ResultWord(41);
    PC := 4562;
    D.Invoke(D.Target(1),9);
    Exit;
  B4562:
    PC := 4565;
    D.Invoke(D.Target(1),1);
    Exit;
  B4565:
    begin D.Step(4587); goto B4587 end;
  B4567:
    PC := 4568;
    D.Enter(14,D.Frame^);
    Exit;
  B4568:
    begin D.Step(4587); goto B4587 end;
  B4570:
    PC := 4572;
    D.Enter(17,D.Frame^);
    Exit;
  B4572:
    begin D.Step(4587); goto B4587 end;
  B4574:
    PC := 4576;
    D.Enter(18,D.Frame^);
    Exit;
  B4576:
    begin D.Step(4587); goto B4587 end;
  B4578:
    v1 := D.Argument();
    begin D.Step(4579); goto B4579 end;
  B4579:
    D.ResultWord(46);
    PC := 4584;
    D.Invoke(D.Target(1),9);
    Exit;
  B4584:
    PC := 4587;
    D.Invoke(D.Target(1),1);
    Exit;
  B4587:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4601); goto B4601 end else begin D.Step(4596); goto B4596 end;
  B4596:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4527); goto B4527 end;
  B4601:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(4614); goto B4614 end else begin D.Step(4609); goto B4609 end;
  B4609:
    D.ResultWord(51);
    PC := 4614;
    D.Invoke(D.Target(1),10);
    Exit;
  B4614:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4631); goto B4631 end else begin D.Step(4621); goto B4621 end;
  B4621:
    D.ResultWord(40);
    PC := 4626;
    D.Invoke(D.Target(1),9);
    Exit;
  B4626:
    begin D.Step(4631); goto B4631 end;
  B4628:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4630;
    D.Enter(12,D.Frame^);
    Exit;
  B4630:
    v1 := D.Argument();
    begin D.Step(4631); goto B4631 end;
  B4631:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    if v2=0 then begin D.Step(4649); goto B4649 end else begin D.Step(4636); goto B4636 end;
  B4636:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 4641;
    D.Invoke(D.Target(5),33);
    Exit;
  B4641:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4647;
    D.Invoke(D.Target(8),3);
    Exit;
  B4647:
    begin D.Step(4653); goto B4653 end;
  B4649:
    D.ResultWord(2147483520);
    PC := 4653;
    D.Invoke(D.Target(5),40);
    Exit;
  B4653:
    D.ResultWord(5);
    PC := 4656;
    D.Enter(32,D.Frame^);
    Exit;
  B4656:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B4657, B4670, B4678, B4683, B4692, B4695, B4699, B4702, B4704, B4706, B4708, B4713, B4716, B4718, B4719, B4721, B4723, B4725, B4727, B4729, B4730, B4735, B4738, B4747, B4752, B4760, B4765, B4772, B4777, B4779, B4781, B4782, B4787, B4792, B4798, B4800, B4804, B4807;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4657: goto B4657;
      4670: goto B4670;
      4678: goto B4678;
      4683: goto B4683;
      4692: goto B4692;
      4695: goto B4695;
      4699: goto B4699;
      4702: goto B4702;
      4704: goto B4704;
      4706: goto B4706;
      4708: goto B4708;
      4713: goto B4713;
      4716: goto B4716;
      4718: goto B4718;
      4719: goto B4719;
      4721: goto B4721;
      4723: goto B4723;
      4725: goto B4725;
      4727: goto B4727;
      4729: goto B4729;
      4730: goto B4730;
      4735: goto B4735;
      4738: goto B4738;
      4747: goto B4747;
      4752: goto B4752;
      4760: goto B4760;
      4765: goto B4765;
      4772: goto B4772;
      4777: goto B4777;
      4779: goto B4779;
      4781: goto B4781;
      4782: goto B4782;
      4787: goto B4787;
      4792: goto B4792;
      4798: goto B4798;
      4800: goto B4800;
      4804: goto B4804;
      4807: goto B4807;
    else D.Trap('invalid continuation') end;
  B4657:
    D.Reserve(3);
    v1 := D.Pool()+196;
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.Words[D.Global(2)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 0;
    PC := 4670;
    D.Invoke(D.Target(1),1);
    Exit;
  B4670:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 50);
    if v2=0 then begin D.Step(4779); goto B4779 end else begin D.Step(4678); goto B4678 end;
  B4678:
    v1 := D.Check(D.Frame^+4);
    D.ResultWord(v1);
    PC := 4683;
    D.Invoke(D.Target(1),15);
    Exit;
  B4683:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) - (3));
    v3 := Ord((v2>=0) and (v2<=20));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(4729); goto B4729 end else begin D.Step(4692); goto B4692 end;
  B4692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4708); goto B4708 end else begin D.Step(4699); goto B4699 end;
  B4699:
    PC := 4702;
    D.Invoke(D.Target(1),1);
    Exit;
  B4702:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4704;
    D.Enter(12,D.Frame^);
    Exit;
  B4704:
    v1 := D.Argument();
    if v1=0 then begin D.Step(4738); goto B4738 end else begin D.Step(4706); goto B4706 end;
  B4706:
    begin D.Step(4738); goto B4738 end;
  B4708:
    D.ResultWord(41);
    PC := 4713;
    D.Invoke(D.Target(1),9);
    Exit;
  B4713:
    PC := 4716;
    D.Invoke(D.Target(1),1);
    Exit;
  B4716:
    begin D.Step(4738); goto B4738 end;
  B4718:
    PC := 4719;
    D.Enter(14,D.Frame^);
    Exit;
  B4719:
    begin D.Step(4738); goto B4738 end;
  B4721:
    PC := 4723;
    D.Enter(17,D.Frame^);
    Exit;
  B4723:
    begin D.Step(4738); goto B4738 end;
  B4725:
    PC := 4727;
    D.Enter(18,D.Frame^);
    Exit;
  B4727:
    begin D.Step(4738); goto B4738 end;
  B4729:
    v1 := D.Argument();
    begin D.Step(4730); goto B4730 end;
  B4730:
    D.ResultWord(46);
    PC := 4735;
    D.Invoke(D.Target(1),9);
    Exit;
  B4735:
    PC := 4738;
    D.Invoke(D.Target(1),1);
    Exit;
  B4738:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 46);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4752); goto B4752 end else begin D.Step(4747); goto B4747 end;
  B4747:
    v1 := D.Check(D.Frame^+5);
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(4678); goto B4678 end;
  B4752:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(4765); goto B4765 end else begin D.Step(4760); goto B4760 end;
  B4760:
    D.ResultWord(51);
    PC := 4765;
    D.Invoke(D.Target(1),10);
    Exit;
  B4765:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(21)<32) and Odd(Cardinal(v1) shr (21 and 31)));
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4782); goto B4782 end else begin D.Step(4772); goto B4772 end;
  B4772:
    D.ResultWord(40);
    PC := 4777;
    D.Invoke(D.Target(1),9);
    Exit;
  B4777:
    begin D.Step(4782); goto B4782 end;
  B4779:
    v1 := D.Words[D.Global(3)];
    D.ResultWord(v1);
    PC := 4781;
    D.Enter(12,D.Frame^);
    Exit;
  B4781:
    v1 := D.Argument();
    begin D.Step(4782); goto B4782 end;
  B4782:
    v1 := D.Words[D.Global(2)];
    v2 := Ord((Cardinal(10)<32) and Odd(Cardinal(v1) shr (10 and 31)));
    if v2=0 then begin D.Step(4800); goto B4800 end else begin D.Step(4787); goto B4787 end;
  B4787:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    PC := 4792;
    D.Invoke(D.Target(5),33);
    Exit;
  B4792:
    v1 := D.Words[D.Global(6)];
    v2 := D.Words[D.Check(Int64(v1)+3)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4798;
    D.Invoke(D.Target(8),3);
    Exit;
  B4798:
    begin D.Step(4804); goto B4804 end;
  B4800:
    D.ResultWord(2147483520);
    PC := 4804;
    D.Invoke(D.Target(5),40);
    Exit;
  B4804:
    D.ResultWord(3);
    PC := 4807;
    D.Enter(32,D.Frame^);
    Exit;
  B4807:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4808, B4829, B4833;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4808: goto B4808;
      4829: goto B4829;
      4833: goto B4833;
    else D.Trap('invalid continuation') end;
  B4808:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(5),5);
    v3 := D.Words[D.Global(14)];
    if (v3<0) or (v3>2047) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Bytes[D.ByteIndex(v2,v3)] := Byte(v4);
    v5 := D.Global(14);
    Inc(D.Words[D.Check(v5)],1);
    v6 := D.Words[D.Global(14)];
    v7 := Ord(v6 >= 2047);
    if v7=0 then begin D.Step(4833); goto B4833 end else begin D.Step(4829); goto B4829 end;
  B4829:
    D.ResultWord(13);
    PC := 4833;
    D.Invoke(D.Target(1),8);
    Exit;
  B4833:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4834, B4841, B4844;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4834: goto B4834;
      4841: goto B4841;
      4844: goto B4844;
    else D.Trap('invalid continuation') end;
  B4834:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    PC := 4841;
    D.Enter(38,D.Frame^);
    Exit;
  B4841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4844;
    D.Enter(38,D.Frame^);
    Exit;
  B4844:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4845, B4857, B4863, B4867, B4872, B4880, B4883, B4885, B4888, B4893, B4896;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4845: goto B4845;
      4857: goto B4857;
      4863: goto B4863;
      4867: goto B4867;
      4872: goto B4872;
      4880: goto B4880;
      4883: goto B4883;
      4885: goto B4885;
      4888: goto B4888;
      4893: goto B4893;
      4896: goto B4896;
    else D.Trap('invalid continuation') end;
  B4845:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := Ord(v5 > 0);
    if v6=0 then begin D.Step(4867); goto B4867 end else begin D.Step(4857); goto B4857 end;
  B4857:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(4867); goto B4867 end else begin D.Step(4863); goto B4863 end;
  B4863:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    begin D.Step(4867); goto B4867 end;
  B4867:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(4885); goto B4885 end else begin D.Step(4872); goto B4872 end;
  B4872:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := v1 or (128);
    D.Words[D.Check(D.Frame^+7)] := v2;
    D.ResultWord(v2);
    PC := 4880;
    D.Enter(38,D.Frame^);
    Exit;
  B4880:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4883;
    D.Enter(38,D.Frame^);
    Exit;
  B4883:
    begin D.Step(4888); goto B4888 end;
  B4885:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4888;
    D.Enter(38,D.Frame^);
    Exit;
  B4888:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4896); goto B4896 end else begin D.Step(4893); goto B4893 end;
  B4893:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4896;
    D.Enter(38,D.Frame^);
    Exit;
  B4896:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4897, B4905, B4913, B4916, B4918, B4921, B4924, B4929, B4932;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4897: goto B4897;
      4905: goto B4905;
      4913: goto B4913;
      4916: goto B4916;
      4918: goto B4918;
      4921: goto B4921;
      4924: goto B4924;
      4929: goto B4929;
      4932: goto B4932;
    else D.Trap('invalid continuation') end;
  B4897:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 > 1);
    if v3=0 then begin D.Step(4918); goto B4918 end else begin D.Step(4905); goto B4905 end;
  B4905:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := v1 or (128);
    D.Words[D.Check(D.Frame^+8)] := v2;
    D.ResultWord(v2);
    PC := 4913;
    D.Enter(38,D.Frame^);
    Exit;
  B4913:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 4916;
    D.Enter(38,D.Frame^);
    Exit;
  B4916:
    begin D.Step(4921); goto B4921 end;
  B4918:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4921;
    D.Enter(38,D.Frame^);
    Exit;
  B4921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4924;
    D.Enter(38,D.Frame^);
    Exit;
  B4924:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4932); goto B4932 end else begin D.Step(4929); goto B4929 end;
  B4929:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4932;
    D.Enter(38,D.Frame^);
    Exit;
  B4932:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4933, B4941, B4945, B4950, B4958, B4961, B4963, B4966, B4969, B4972, B4977, B4980;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      4933: goto B4933;
      4941: goto B4941;
      4945: goto B4945;
      4950: goto B4950;
      4958: goto B4958;
      4961: goto B4961;
      4963: goto B4963;
      4966: goto B4966;
      4969: goto B4969;
      4972: goto B4972;
      4977: goto B4977;
      4980: goto B4980;
    else D.Trap('invalid continuation') end;
  B4933:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(4945); goto B4945 end else begin D.Step(4941); goto B4941 end;
  B4941:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+9)] := v2;
    begin D.Step(4945); goto B4945 end;
  B4945:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord(v1 > 1);
    if v2=0 then begin D.Step(4963); goto B4963 end else begin D.Step(4950); goto B4950 end;
  B4950:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := v1 or (128);
    D.Words[D.Check(D.Frame^+9)] := v2;
    D.ResultWord(v2);
    PC := 4958;
    D.Enter(38,D.Frame^);
    Exit;
  B4958:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    PC := 4961;
    D.Enter(38,D.Frame^);
    Exit;
  B4961:
    begin D.Step(4966); goto B4966 end;
  B4963:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    PC := 4966;
    D.Enter(38,D.Frame^);
    Exit;
  B4966:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4969;
    D.Enter(38,D.Frame^);
    Exit;
  B4969:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    PC := 4972;
    D.Enter(38,D.Frame^);
    Exit;
  B4972:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := Ord(v1 > 0);
    if v2=0 then begin D.Step(4980); goto B4980 end else begin D.Step(4977); goto B4977 end;
  B4977:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 4980;
    D.Enter(38,D.Frame^);
    Exit;
  B4980:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B4981, B4987, B4992, B5005, B5015, B5024;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4981: goto B4981;
      4987: goto B4987;
      4992: goto B4992;
      5005: goto B5005;
      5015: goto B5015;
      5024: goto B5024;
    else D.Trap('invalid continuation') end;
  B4981:
    D.Reserve(2);
    D.ResultWord(19);
    PC := 4987;
    D.Enter(38,D.Frame^);
    Exit;
  B4987:
    v1 := D.ExternalWord(D.Target(1),5);
    D.ResultWord(v1);
    PC := 4992;
    D.Enter(38,D.Frame^);
    Exit;
  B4992:
    D.Words[D.Check(D.Frame^+4)] := 0;
    v1 := D.ExternalWord(D.Target(1),5);
    v2 := LongInt(Int64(v1) - (1));
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := Ord(v2 >= 0);
    if v3=0 then begin D.Step(5024); goto B5024 end else begin D.Step(5005); goto B5005 end;
  B5005:
    v1 := D.ExternalWord(D.Target(1),6);
    v2 := D.Words[D.Check(D.Frame^+4)];
    if (v2<0) or (v2>255) then D.Trap('range');
    v3 := D.Bytes[D.ByteIndex(v1,v2)];
    D.ResultWord(v3);
    PC := 5015;
    D.Enter(38,D.Frame^);
    Exit;
  B5015:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+4)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5005); goto B5005 end else begin D.Step(5024); goto B5024 end;
  B5024:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5025, B5027;
  begin
    case PC of
      5025: goto B5025;
      5027: goto B5027;
    else D.Trap('invalid continuation') end;
  B5025:
    PC := 5027;
    D.Enter(43,D.Frame^);
    Exit;
  B5027:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5028, B5032, B5040, B5048, B5054, B5057, B5059, B5060, B5066, B5070, B5074, B5078, B5086, B5089, B5097, B5101, B5105, B5113, B5118, B5119, B5124, B5128, B5132, B5136, B5144, B5147, B5149, B5157, B5160, B5168, B5172, B5176, B5184;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5028: goto B5028;
      5032: goto B5032;
      5040: goto B5040;
      5048: goto B5048;
      5054: goto B5054;
      5057: goto B5057;
      5059: goto B5059;
      5060: goto B5060;
      5066: goto B5066;
      5070: goto B5070;
      5074: goto B5074;
      5078: goto B5078;
      5086: goto B5086;
      5089: goto B5089;
      5097: goto B5097;
      5101: goto B5101;
      5105: goto B5105;
      5113: goto B5113;
      5118: goto B5118;
      5119: goto B5119;
      5124: goto B5124;
      5128: goto B5128;
      5132: goto B5132;
      5136: goto B5136;
      5144: goto B5144;
      5147: goto B5147;
      5149: goto B5149;
      5157: goto B5157;
      5160: goto B5160;
      5168: goto B5168;
      5172: goto B5172;
      5176: goto B5176;
      5184: goto B5184;
    else D.Trap('invalid continuation') end;
  B5028:
    D.SaveValues();
    PC := 5032;
    D.Invoke(D.Target(1),20);
    Exit;
  B5032:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(5060); goto B5060 end else begin D.Step(5040); goto B5040 end;
  B5040:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 5048;
    D.Invoke(D.Target(1),20);
    Exit;
  B5048:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 16);
    if v2<>0 then begin D.ResultWord(1); begin D.Step(5057); goto B5057 end end else begin D.Step(5054); goto B5054 end;
  B5054:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 15);
    D.ResultWord(v2);
    begin D.Step(5057); goto B5057 end;
  B5057:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5078); goto B5078 end else begin D.Step(5059); goto B5059 end;
  B5059:
    D.ReturnFrame();
    Exit;
  B5060:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 16);
    if v2=0 then begin D.Step(5070); goto B5070 end else begin D.Step(5066); goto B5066 end;
  B5066:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5070:
    D.ResultWord(11);
    PC := 5074;
    D.Invoke(D.Target(1),9);
    Exit;
  B5074:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B5078:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(5119); goto B5119 end else begin D.Step(5086); goto B5086 end;
  B5086:
    PC := 5089;
    D.Invoke(D.Target(1),20);
    Exit;
  B5089:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 <> 33);
    if v2=0 then begin D.Step(5105); goto B5105 end else begin D.Step(5097); goto B5097 end;
  B5097:
    D.ResultWord(11);
    PC := 5101;
    D.Invoke(D.Target(1),9);
    Exit;
  B5101:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B5105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 5113;
    D.Invoke(D.Target(1),20);
    Exit;
  B5113:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(5136); goto B5136 end else begin D.Step(5118); goto B5118 end;
  B5118:
    D.ReturnFrame();
    Exit;
  B5119:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 7);
    if v2=0 then begin D.Step(5128); goto B5128 end else begin D.Step(5124); goto B5124 end;
  B5124:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5128:
    D.ResultWord(11);
    PC := 5132;
    D.Invoke(D.Target(1),9);
    Exit;
  B5132:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B5136:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := Ord(v2 = 10);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(5147); goto B5147 end end else begin D.Step(5144); goto B5144 end;
  B5144:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 13);
    D.ResultWord(v2);
    begin D.Step(5147); goto B5147 end;
  B5147:
    v1 := D.Argument();
    if v1=0 then begin D.Step(5184); goto B5184 end else begin D.Step(5149); goto B5149 end;
  B5149:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 = 32);
    if v2=0 then begin D.Step(5184); goto B5184 end else begin D.Step(5157); goto B5157 end;
  B5157:
    PC := 5160;
    D.Invoke(D.Target(1),20);
    Exit;
  B5160:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 <> 33);
    if v2=0 then begin D.Step(5176); goto B5176 end else begin D.Step(5168); goto B5168 end;
  B5168:
    D.ResultWord(11);
    PC := 5172;
    D.Invoke(D.Target(1),9);
    Exit;
  B5172:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5176:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(Int64(v1)+0)] := v2;
    PC := 5184;
    D.Invoke(D.Target(1),20);
    Exit;
  B5184:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5185, B5207, B5210, B5216, B5222, B5224, B5227, B5235, B5238, B5240, B5249, B5256, B5268, B5271, B5276, B5279, B5282, B5291, B5297, B5300, B5309, B5316, B5319, B5328, B5335, B5338, B5347, B5354, B5357, B5366, B5373, B5376, B5385, B5390, B5393, B5403, B5409, B5412, B5417, B5420, B5423, B5427, B5429, B5432, B5435, B5439, B5442, B5450, B5457, B5459, B5461, B5471, B5474, B5483, B5490, B5493, B5502, B5509, B5512, B5521, B5528, B5531, B5540, B5547, B5550, B5551, B5555, B5562, B5565, B5566, B5570, B5577, B5590, B5593, B5598, B5601, B5603, B5612, B5618, B5620, B5629, B5636, B5638, B5647, B5654, B5656, B5665, B5672, B5674, B5683, B5690, B5692, B5701, B5706, B5708, B5718;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      5185: goto B5185;
      5207: goto B5207;
      5210: goto B5210;
      5216: goto B5216;
      5222: goto B5222;
      5224: goto B5224;
      5227: goto B5227;
      5235: goto B5235;
      5238: goto B5238;
      5240: goto B5240;
      5249: goto B5249;
      5256: goto B5256;
      5268: goto B5268;
      5271: goto B5271;
      5276: goto B5276;
      5279: goto B5279;
      5282: goto B5282;
      5291: goto B5291;
      5297: goto B5297;
      5300: goto B5300;
      5309: goto B5309;
      5316: goto B5316;
      5319: goto B5319;
      5328: goto B5328;
      5335: goto B5335;
      5338: goto B5338;
      5347: goto B5347;
      5354: goto B5354;
      5357: goto B5357;
      5366: goto B5366;
      5373: goto B5373;
      5376: goto B5376;
      5385: goto B5385;
      5390: goto B5390;
      5393: goto B5393;
      5403: goto B5403;
      5409: goto B5409;
      5412: goto B5412;
      5417: goto B5417;
      5420: goto B5420;
      5423: goto B5423;
      5427: goto B5427;
      5429: goto B5429;
      5432: goto B5432;
      5435: goto B5435;
      5439: goto B5439;
      5442: goto B5442;
      5450: goto B5450;
      5457: goto B5457;
      5459: goto B5459;
      5461: goto B5461;
      5471: goto B5471;
      5474: goto B5474;
      5483: goto B5483;
      5490: goto B5490;
      5493: goto B5493;
      5502: goto B5502;
      5509: goto B5509;
      5512: goto B5512;
      5521: goto B5521;
      5528: goto B5528;
      5531: goto B5531;
      5540: goto B5540;
      5547: goto B5547;
      5550: goto B5550;
      5551: goto B5551;
      5555: goto B5555;
      5562: goto B5562;
      5565: goto B5565;
      5566: goto B5566;
      5570: goto B5570;
      5577: goto B5577;
      5590: goto B5590;
      5593: goto B5593;
      5598: goto B5598;
      5601: goto B5601;
      5603: goto B5603;
      5612: goto B5612;
      5618: goto B5618;
      5620: goto B5620;
      5629: goto B5629;
      5636: goto B5636;
      5638: goto B5638;
      5647: goto B5647;
      5654: goto B5654;
      5656: goto B5656;
      5665: goto B5665;
      5672: goto B5672;
      5674: goto B5674;
      5683: goto B5683;
      5690: goto B5690;
      5692: goto B5692;
      5701: goto B5701;
      5706: goto B5706;
      5708: goto B5708;
      5718: goto B5718;
    else D.Trap('invalid continuation') end;
  B5185:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+217;
    D.Words[D.Check(D.Frame^+14)] := v3;
    v4 := D.Pool()+250;
    D.Words[D.Check(D.Frame^+12)] := v4;
    v5 := D.Pool()+272;
    D.Words[D.Check(D.Frame^+13)] := v5;
    v6 := D.Words[D.Check(D.Frame^+5)];
    v7 := D.Words[D.Check(Int64(v6)+0)];
    v8 := Ord(v7 = 1);
    if v8=0 then begin D.Step(5210); goto B5210 end else begin D.Step(5207); goto B5207 end;
  B5207:
    D.ResultWord(1);
    PC := 5210;
    D.Enter(38,D.Frame^);
    Exit;
  B5210:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 > 0);
    if v3=0 then begin D.Step(5222); goto B5222 end else begin D.Step(5216); goto B5216 end;
  B5216:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    D.ResultWord(v2);
    D.ResultWord(2);
    D.ResultWord(0);
    PC := 5222;
    D.Enter(40,D.Frame^);
    Exit;
  B5222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Inc(D.Words[D.Check(v1)],1);
    begin D.Step(5224); goto B5224 end;
  B5224:
    PC := 5227;
    D.Invoke(D.Target(1),20);
    Exit;
  B5227:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 <> 4);
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(5240); goto B5240 end else begin D.Step(5235); goto B5235 end;
  B5235:
    D.ResultWord(4);
    PC := 5238;
    D.Enter(38,D.Frame^);
    Exit;
  B5238:
    begin D.Step(5224); goto B5224 end;
  B5240:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(5577); goto B5577 end else begin D.Step(5249); goto B5249 end;
  B5249:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 5256;
    D.Invoke(D.Target(1),20);
    Exit;
  B5256:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := LongInt(Int64(v1) - (2));
    v3 := Ord((v2>=0) and (v2<=21));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5565); goto B5565 end else begin D.Step(5268); goto B5268 end;
  B5268:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5271:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5276;
    D.Enter(46,D.Frame^);
    Exit;
  B5276:
    PC := 5279;
    D.Invoke(D.Target(1),20);
    Exit;
  B5279:
    begin PC := 5852; Exit end;
  B5282:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5291;
    D.Enter(45,D.Frame^);
    Exit;
  B5291:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5297;
    D.Enter(41,D.Frame^);
    Exit;
  B5297:
    begin PC := 5852; Exit end;
  B5300:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5309;
    D.Enter(45,D.Frame^);
    Exit;
  B5309:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5316;
    D.Enter(42,D.Frame^);
    Exit;
  B5316:
    begin PC := 5852; Exit end;
  B5319:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5328;
    D.Enter(45,D.Frame^);
    Exit;
  B5328:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5335;
    D.Enter(42,D.Frame^);
    Exit;
  B5335:
    begin PC := 5852; Exit end;
  B5338:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5347;
    D.Enter(45,D.Frame^);
    Exit;
  B5347:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5354;
    D.Enter(42,D.Frame^);
    Exit;
  B5354:
    begin PC := 5852; Exit end;
  B5357:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5366;
    D.Enter(45,D.Frame^);
    Exit;
  B5366:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5373;
    D.Enter(42,D.Frame^);
    Exit;
  B5373:
    begin PC := 5852; Exit end;
  B5376:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5385;
    D.Enter(45,D.Frame^);
    Exit;
  B5385:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 5390;
    D.Enter(40,D.Frame^);
    Exit;
  B5390:
    begin PC := 5852; Exit end;
  B5393:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5403;
    D.Enter(45,D.Frame^);
    Exit;
  B5403:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    PC := 5409;
    D.Enter(40,D.Frame^);
    Exit;
  B5409:
    begin PC := 5852; Exit end;
  B5412:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(23);
    D.ResultWord(v1);
    PC := 5417;
    D.Enter(39,D.Frame^);
    Exit;
  B5417:
    PC := 5420;
    D.Invoke(D.Target(1),20);
    Exit;
  B5420:
    begin PC := 5852; Exit end;
  B5423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 5427;
    D.Invoke(D.Target(1),18);
    Exit;
  B5427:
    PC := 5429;
    D.Enter(43,D.Frame^);
    Exit;
  B5429:
    PC := 5432;
    D.Invoke(D.Target(1),20);
    Exit;
  B5432:
    begin PC := 5852; Exit end;
  B5435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 5439;
    D.Enter(39,D.Frame^);
    Exit;
  B5439:
    PC := 5442;
    D.Invoke(D.Target(1),20);
    Exit;
  B5442:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(5459); goto B5459 end else begin D.Step(5450); goto B5450 end;
  B5450:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 5457;
    D.Invoke(D.Target(1),20);
    Exit;
  B5457:
    begin D.Step(5461); goto B5461 end;
  B5459:
    D.Words[D.Check(D.Frame^+6)] := 1;
    begin D.Step(5461); goto B5461 end;
  B5461:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := LongInt(Int64(v1) - (9));
    v3 := Ord((v2>=0) and (v2<=4));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5550); goto B5550 end else begin D.Step(5471); goto B5471 end;
  B5471:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5474:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5483;
    D.Enter(45,D.Frame^);
    Exit;
  B5483:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5490;
    D.Enter(42,D.Frame^);
    Exit;
  B5490:
    begin PC := 5852; Exit end;
  B5493:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5502;
    D.Enter(45,D.Frame^);
    Exit;
  B5502:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5509;
    D.Enter(42,D.Frame^);
    Exit;
  B5509:
    begin PC := 5852; Exit end;
  B5512:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5521;
    D.Enter(45,D.Frame^);
    Exit;
  B5521:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5528;
    D.Enter(42,D.Frame^);
    Exit;
  B5528:
    begin PC := 5852; Exit end;
  B5531:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5540;
    D.Enter(45,D.Frame^);
    Exit;
  B5540:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5547;
    D.Enter(42,D.Frame^);
    Exit;
  B5547:
    begin PC := 5852; Exit end;
  B5550:
    v1 := D.Argument();
    begin D.Step(5551); goto B5551 end;
  B5551:
    D.ResultWord(11);
    PC := 5555;
    D.Invoke(D.Target(1),9);
    Exit;
  B5555:
    D.Words[D.ExternalAddress(D.Target(1),12)] := 3;
    begin PC := 5852; Exit end;
  B5562:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B5565:
    v1 := D.Argument();
    begin D.Step(5566); goto B5566 end;
  B5566:
    D.ResultWord(11);
    PC := 5570;
    D.Invoke(D.Target(1),9);
    Exit;
  B5570:
    D.Words[D.ExternalAddress(D.Target(1),12)] := 3;
    begin PC := 5852; Exit end;
  B5577:
    D.Words[D.Check(D.Frame^+6)] := 1;
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := LongInt(Int64(v1) - (2));
    v3 := Ord((v2>=0) and (v2<=32));
    D.ResultWord(v2);
    if v3=0 then begin PC := 5843; Exit end else begin D.Step(5590); goto B5590 end;
  B5590:
    v1 := D.Words[D.Check(D.Frame^+14)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5593:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5598;
    D.Enter(46,D.Frame^);
    Exit;
  B5598:
    PC := 5601;
    D.Invoke(D.Target(1),20);
    Exit;
  B5601:
    begin PC := 5852; Exit end;
  B5603:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(7);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5612;
    D.Enter(45,D.Frame^);
    Exit;
  B5612:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v1);
    D.ResultWord(7);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5618;
    D.Enter(41,D.Frame^);
    Exit;
  B5618:
    begin PC := 5852; Exit end;
  B5620:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(9);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5629;
    D.Enter(45,D.Frame^);
    Exit;
  B5629:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(9);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5636;
    D.Enter(42,D.Frame^);
    Exit;
  B5636:
    begin PC := 5852; Exit end;
  B5638:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(10);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5647;
    D.Enter(45,D.Frame^);
    Exit;
  B5647:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(10);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5654;
    D.Enter(42,D.Frame^);
    Exit;
  B5654:
    begin PC := 5852; Exit end;
  B5656:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(12);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5665;
    D.Enter(45,D.Frame^);
    Exit;
  B5665:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5672;
    D.Enter(42,D.Frame^);
    Exit;
  B5672:
    begin PC := 5852; Exit end;
  B5674:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(13);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5683;
    D.Enter(45,D.Frame^);
    Exit;
  B5683:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    v4 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5690;
    D.Enter(42,D.Frame^);
    Exit;
  B5690:
    begin PC := 5852; Exit end;
  B5692:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(15);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5701;
    D.Enter(45,D.Frame^);
    Exit;
  B5701:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    PC := 5706;
    D.Enter(40,D.Frame^);
    Exit;
  B5706:
    begin PC := 5852; Exit end;
  B5708:
    v1 := D.Check(D.Frame^+8);
    v2 := D.Check(D.Frame^+9);
    v3 := D.Check(D.Frame^+10);
    D.ResultWord(16);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5718;
    D.Enter(45,D.Frame^);
    Exit;
  B5718:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(16);
    D.ResultWord(v2);
    PC := 5724;
    D.Enter(40,D.Frame^);
    Exit;
  end;
  procedure Routine46_1;
  label B5724, B5726, B5728, B5731, B5733, B5743, B5751, B5759, B5762, B5764, B5768, B5774, B5778, B5781, B5783, B5787, B5790, B5792, B5796, B5799, B5801, B5805, B5808, B5810, B5814, B5817, B5819, B5823, B5826, B5828, B5835, B5838, B5839, B5842, B5843, B5844, B5848, B5852, B5859, B5866, B5869, B5870, B5873, B5874, B5882, B5885, B5888, B5895, B5900, B5908, B5911, B5914;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      5724: goto B5724;
      5726: goto B5726;
      5728: goto B5728;
      5731: goto B5731;
      5733: goto B5733;
      5743: goto B5743;
      5751: goto B5751;
      5759: goto B5759;
      5762: goto B5762;
      5764: goto B5764;
      5768: goto B5768;
      5774: goto B5774;
      5778: goto B5778;
      5781: goto B5781;
      5783: goto B5783;
      5787: goto B5787;
      5790: goto B5790;
      5792: goto B5792;
      5796: goto B5796;
      5799: goto B5799;
      5801: goto B5801;
      5805: goto B5805;
      5808: goto B5808;
      5810: goto B5810;
      5814: goto B5814;
      5817: goto B5817;
      5819: goto B5819;
      5823: goto B5823;
      5826: goto B5826;
      5828: goto B5828;
      5835: goto B5835;
      5838: goto B5838;
      5839: goto B5839;
      5842: goto B5842;
      5843: goto B5843;
      5844: goto B5844;
      5848: goto B5848;
      5852: goto B5852;
      5859: goto B5859;
      5866: goto B5866;
      5869: goto B5869;
      5870: goto B5870;
      5873: goto B5873;
      5874: goto B5874;
      5882: goto B5882;
      5885: goto B5885;
      5888: goto B5888;
      5895: goto B5895;
      5900: goto B5900;
      5908: goto B5908;
      5911: goto B5911;
      5914: goto B5914;
    else D.Trap('invalid continuation') end;
  B5724:
    begin D.Step(5852); goto B5852 end;
  B5726:
    PC := 5728;
    D.Enter(44,D.Frame^);
    Exit;
  B5728:
    PC := 5731;
    D.Invoke(D.Target(1),20);
    Exit;
  B5731:
    begin D.Step(5852); goto B5852 end;
  B5733:
    v1 := D.ExternalWord(D.Target(1),12);
    if (v1<0) or (v1>34) then D.Trap('range');
    D.Words[D.Check(D.Frame^+11)] := v1;
    PC := 5743;
    D.Invoke(D.Target(1),20);
    Exit;
  B5743:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 = 33);
    if v2=0 then begin D.Step(5764); goto B5764 end else begin D.Step(5751); goto B5751 end;
  B5751:
    v1 := D.ExternalWord(D.Target(1),3);
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+11)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5759;
    D.Enter(39,D.Frame^);
    Exit;
  B5759:
    PC := 5762;
    D.Invoke(D.Target(1),20);
    Exit;
  B5762:
    begin D.Step(5852); goto B5852 end;
  B5764:
    D.ResultWord(11);
    PC := 5768;
    D.Invoke(D.Target(1),9);
    Exit;
  B5768:
    D.Words[D.ExternalAddress(D.Target(1),12)] := 3;
    begin D.Step(5852); goto B5852 end;
  B5774:
    D.ResultWord(18);
    PC := 5778;
    D.Enter(38,D.Frame^);
    Exit;
  B5778:
    PC := 5781;
    D.Invoke(D.Target(1),20);
    Exit;
  B5781:
    begin D.Step(5852); goto B5852 end;
  B5783:
    D.ResultWord(24);
    PC := 5787;
    D.Enter(38,D.Frame^);
    Exit;
  B5787:
    PC := 5790;
    D.Invoke(D.Target(1),20);
    Exit;
  B5790:
    begin D.Step(5852); goto B5852 end;
  B5792:
    D.ResultWord(25);
    PC := 5796;
    D.Enter(38,D.Frame^);
    Exit;
  B5796:
    PC := 5799;
    D.Invoke(D.Target(1),20);
    Exit;
  B5799:
    begin D.Step(5852); goto B5852 end;
  B5801:
    D.ResultWord(26);
    PC := 5805;
    D.Enter(38,D.Frame^);
    Exit;
  B5805:
    PC := 5808;
    D.Invoke(D.Target(1),20);
    Exit;
  B5808:
    begin D.Step(5852); goto B5852 end;
  B5810:
    D.ResultWord(27);
    PC := 5814;
    D.Enter(38,D.Frame^);
    Exit;
  B5814:
    PC := 5817;
    D.Invoke(D.Target(1),20);
    Exit;
  B5817:
    begin D.Step(5852); goto B5852 end;
  B5819:
    D.ResultWord(28);
    PC := 5823;
    D.Enter(38,D.Frame^);
    Exit;
  B5823:
    PC := 5826;
    D.Invoke(D.Target(1),20);
    Exit;
  B5826:
    begin D.Step(5852); goto B5852 end;
  B5828:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5839); goto B5839 end else begin D.Step(5835); goto B5835 end;
  B5835:
    D.ResultWord(6);
    PC := 5838;
    D.Enter(38,D.Frame^);
    Exit;
  B5838:
    D.ReturnFrame();
    Exit;
  B5839:
    D.ResultWord(3);
    PC := 5842;
    D.Enter(38,D.Frame^);
    Exit;
  B5842:
    D.ReturnFrame();
    Exit;
  B5843:
    v1 := D.Argument();
    begin D.Step(5844); goto B5844 end;
  B5844:
    D.ResultWord(11);
    PC := 5848;
    D.Invoke(D.Target(1),9);
    Exit;
  B5848:
    D.Words[D.ExternalAddress(D.Target(1),12)] := 3;
    begin D.Step(5852); goto B5852 end;
  B5852:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 = 3);
    if v2=0 then begin D.Step(5874); goto B5874 end else begin D.Step(5859); goto B5859 end;
  B5859:
    v1 := D.Words[D.Check(D.Frame^+5)];
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5870); goto B5870 end else begin D.Step(5866); goto B5866 end;
  B5866:
    D.ResultWord(6);
    PC := 5869;
    D.Enter(38,D.Frame^);
    Exit;
  B5869:
    D.ReturnFrame();
    Exit;
  B5870:
    D.ResultWord(3);
    PC := 5873;
    D.Enter(38,D.Frame^);
    Exit;
  B5873:
    D.ReturnFrame();
    Exit;
  B5874:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 = 29);
    if v2=0 then begin D.Step(5888); goto B5888 end else begin D.Step(5882); goto B5882 end;
  B5882:
    PC := 5885;
    D.Invoke(D.Target(1),20);
    Exit;
  B5885:
    begin PC := 5240; Exit end;
  B5888:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 <> 4);
    if v2=0 then begin D.Step(5900); goto B5900 end else begin D.Step(5895); goto B5895 end;
  B5895:
    D.ResultWord(46);
    PC := 5900;
    D.Invoke(D.Target(1),10);
    Exit;
  B5900:
    v1 := D.ExternalWord(D.Target(1),12);
    v2 := Ord(v1 = 4);
    if v2=0 then begin PC := 5240; Exit end else begin D.Step(5908); goto B5908 end;
  B5908:
    D.ResultWord(4);
    PC := 5911;
    D.Enter(38,D.Frame^);
    Exit;
  B5911:
    PC := 5914;
    D.Invoke(D.Target(1),20);
    Exit;
  B5914:
    begin D.Step(5900); goto B5900 end;
  end;
  procedure Routine10;
  label B5916, B5931, B5939, B5944, B5952, B5953, B5963, B5971, B5976, B5978, B5981, B5989, B5994, B5999, B6014, B6025;
  var v1, v2, v3: LongInt;
  begin
    case PC of
      5916: goto B5916;
      5931: goto B5931;
      5939: goto B5939;
      5944: goto B5944;
      5952: goto B5952;
      5953: goto B5953;
      5963: goto B5963;
      5971: goto B5971;
      5976: goto B5976;
      5978: goto B5978;
      5981: goto B5981;
      5989: goto B5989;
      5994: goto B5994;
      5999: goto B5999;
      6014: goto B6014;
      6025: goto B6025;
    else D.Trap('invalid continuation') end;
  B5916:
    D.Reserve(2);
    v1 := D.ExternalWord(D.Target(5),6);
    v2 := SarLongInt(v1,2 and 31);
    D.Words[D.Global(13)] := v2;
    v3 := LongInt(Cardinal(v2) shl (2 and 31));
    D.Words[D.Global(14)] := v3;
    PC := 5931;
    D.Invoke(D.Target(1),1);
    Exit;
  B5931:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 50);
    if v2=0 then begin D.Step(5953); goto B5953 end else begin D.Step(5939); goto B5939 end;
  B5939:
    D.ResultWord(50);
    PC := 5944;
    D.Invoke(D.Target(1),10);
    Exit;
  B5944:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 = 52);
    if v2=0 then begin D.Step(5953); goto B5953 end else begin D.Step(5952); goto B5952 end;
  B5952:
    D.ReturnFrame();
    Exit;
  B5953:
    D.Words[D.Check(D.Frame^+4)] := 0;
    D.Words[D.Check(D.Frame^+5)] := 1;
    v1 := D.Check(D.Frame^+4);
    v2 := D.Check(D.Frame^+5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5963;
    D.Enter(46,D.Frame^);
    Exit;
  B5963:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 51);
    if v2=0 then begin D.Step(5978); goto B5978 end else begin D.Step(5971); goto B5971 end;
  B5971:
    D.ResultWord(51);
    PC := 5976;
    D.Invoke(D.Target(1),10);
    Exit;
  B5976:
    begin D.Step(5994); goto B5994 end;
  B5978:
    PC := 5981;
    D.Invoke(D.Target(1),1);
    Exit;
  B5981:
    v1 := D.ExternalWord(D.Target(1),8);
    v2 := Ord(v1 <> 52);
    if v2=0 then begin D.Step(5994); goto B5994 end else begin D.Step(5989); goto B5989 end;
  B5989:
    D.ResultWord(16);
    PC := 5994;
    D.Invoke(D.Target(1),9);
    Exit;
  B5994:
    v1 := D.Words[D.Global(14)];
    v2 := v1 and (3);
    if v2=0 then begin D.Step(6014); goto B6014 end else begin D.Step(5999); goto B5999 end;
  B5999:
    v1 := D.ExternalWord(D.Target(5),5);
    v2 := D.Words[D.Global(14)];
    if (v2<0) or (v2>2047) then D.Trap('range');
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(0);
    v3 := D.Global(14);
    Inc(D.Words[D.Check(v3)],1);
    begin D.Step(5994); goto B5994 end;
  B6014:
    v1 := D.Words[D.Global(14)];
    D.Words[D.ExternalAddress(D.Target(5),6)] := v1;
    v2 := D.ExternalWord(D.Target(1),7);
    v3 := D.Words[D.Global(13)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6025;
    D.Invoke(D.Target(7),8);
    Exit;
  B6025:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6026;
  begin
    case PC of
      6026: goto B6026;
    else D.Trap('invalid continuation') end;
  B6026:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    188..234: Routine11;
    236..347: Routine12;
    349..498: Routine13;
    500..557: Routine14;
    558..585: Routine15;
    586..643: Routine16;
    644..709: Routine17;
    710..746: Routine18;
    747..783: Routine19;
    784..920: Routine20;
    925..1037: Routine21;
    1039..1187: Routine22;
    1189..1403: Routine23;
    1405..1475: Routine24;
    1476..1548: Routine26;
    1550..2019: Routine25;
    2022..2425: Routine25_1;
    2427..2604: Routine25_2;
    2605..2645: Routine27;
    2646..2688: Routine28;
    2690..2978: Routine29;
    2979..3223: Routine30;
    3224..3281: Routine1;
    3282..3371: Routine2;
    3372..3430: Routine3;
    3431..3501: Routine31;
    3502..3561: Routine32;
    3562..3601: Routine33;
    3602..3828: Routine4;
    3829..3973: Routine5;
    3974..3999: Routine34;
    4000..4042: Routine35;
    4043..4085: Routine36;
    4086..4128: Routine37;
    4129..4354: Routine6;
    4355..4505: Routine7;
    4506..4656: Routine9;
    4657..4807: Routine8;
    4808..4833: Routine38;
    4834..4844: Routine39;
    4845..4896: Routine40;
    4897..4932: Routine41;
    4933..4980: Routine42;
    4981..5024: Routine43;
    5025..5027: Routine44;
    5028..5184: Routine45;
    5185..5718: Routine46;
    5724..5914: Routine46_1;
    5916..6025: Routine10;
    6026..6026: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
