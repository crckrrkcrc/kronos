unit ExAot310_inExpr;
{$mode objfpc}{$H+}{$B-}{$goto on}
interface
uses ExCodeTypes, ExDirectApi;

{ Generated from m86o/inExpr.m. Routine numbers and
  continuation addresses follow the MX procedure table. }
procedure Init310(var Image: TCodeModule);
procedure Run310(var PC: Integer; const D: TDirectContext);

implementation
uses SysUtils, ExKronos;
procedure Init310(var Image: TCodeModule);
  const DataBytes: array[0..1319] of Byte = (
    105,110,69,120,112,114,0,0,101,114,114,111,114,32,105,110,32,99,111,109,112,105,108,101,114,0,0,0,105,108,108,101,
    103,97,108,32,116,121,112,101,0,0,0,0,135,2,0,0,157,2,0,0,222,2,0,0,179,2,0,0,21,2,0,0,
    43,2,0,0,108,2,0,0,65,2,0,0,113,3,0,0,113,3,0,0,153,3,0,0,153,3,0,0,153,3,0,0,
    153,3,0,0,153,3,0,0,153,3,0,0,153,3,0,0,82,3,0,0,54,3,0,0,68,4,0,0,68,4,0,0,
    108,4,0,0,108,4,0,0,108,4,0,0,108,4,0,0,108,4,0,0,108,4,0,0,180,3,0,0,198,3,0,0,
    216,3,0,0,14,4,0,0,102,5,0,0,102,5,0,0,136,5,0,0,136,5,0,0,136,5,0,0,136,5,0,0,
    136,5,0,0,136,5,0,0,250,4,0,0,3,5,0,0,12,5,0,0,57,5,0,0,217,4,0,0,222,4,0,0,
    227,4,0,0,232,4,0,0,233,5,0,0,247,5,0,0,6,6,0,0,6,6,0,0,6,6,0,0,6,6,0,0,
    6,6,0,0,6,6,0,0,197,5,0,0,215,5,0,0,210,5,0,0,228,5,0,0,36,67,109,112,66,121,116,0,
    76,6,0,0,80,6,0,0,84,6,0,0,88,6,0,0,116,6,0,0,125,6,0,0,129,6,0,0,133,6,0,0,
    120,6,0,0,137,6,0,0,147,6,0,0,142,6,0,0,239,8,0,0,246,8,0,0,211,8,0,0,218,8,0,0,
    225,8,0,0,232,8,0,0,253,8,0,0,173,8,0,0,4,9,0,0,192,8,0,0,4,9,0,0,4,9,0,0,
    4,9,0,0,4,9,0,0,4,9,0,0,4,9,0,0,167,8,0,0,60,9,0,0,38,10,0,0,29,10,0,0,
    215,9,0,0,196,9,0,0,114,9,0,0,129,9,0,0,192,9,0,0,144,9,0,0,72,10,0,0,87,10,0,0,
    174,10,0,0,134,10,0,0,145,10,0,0,174,10,0,0,174,10,0,0,102,10,0,0,215,10,0,0,230,10,0,0,
    36,11,0,0,21,11,0,0,97,11,0,0,154,11,0,0,154,11,0,0,245,10,0,0,36,85,110,115,77,117,108,0,
    28,12,0,0,44,12,0,0,89,12,0,0,74,12,0,0,150,12,0,0,36,83,103,110,81,117,111,0,36,85,110,115,
    68,105,118,0,232,13,0,0,6,14,0,0,80,14,0,0,36,14,0,0,51,14,0,0,111,14,0,0,127,14,0,0,
    36,83,103,110,82,101,109,0,36,83,103,110,77,111,100,66,121,116,0,0,36,83,103,110,77,111,100,87,114,100,0,0,
    36,83,103,110,77,111,100,0,169,15,0,0,179,15,0,0,200,15,0,0,189,15,0,0,36,85,110,115,82,101,109,0,
    134,16,0,0,164,16,0,0,226,16,0,0,238,16,0,0,105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,
    118,101,114,115,105,111,110,0,105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,
    105,108,108,101,103,97,108,32,116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,105,108,108,101,103,97,108,32,
    116,121,112,101,32,99,111,110,118,101,114,115,105,111,110,0,139,19,0,0,122,20,0,0,113,20,0,0,113,20,0,0,
    94,20,0,0,193,19,0,0,233,19,0,0,90,20,0,0,17,20,0,0,145,20,0,0,157,20,0,0,169,20,0,0,
    181,20,0,0,193,20,0,0,203,20,0,0,210,20,0,0,198,20,0,0,81,23,0,0,24,24,0,0,24,24,0,0,
    24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,
    24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,
    24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,
    24,24,0,0,24,24,0,0,71,23,0,0,176,23,0,0,76,23,0,0,245,23,0,0,238,23,0,0,252,23,0,0,
    17,24,0,0,224,23,0,0,231,23,0,0,217,23,0,0,3,24,0,0,10,24,0,0,161,23,0,0,151,23,0,0,
    146,23,0,0,205,23,0,0,211,23,0,0,181,23,0,0,187,23,0,0,193,23,0,0,199,23,0,0,166,23,0,0,
    94,23,0,0,89,23,0,0,99,23,0,0,104,23,0,0,131,23,0,0,114,23,0,0,109,23,0,0,119,23,0,0,
    125,23,0,0,171,23,0,0,24,24,0,0,24,24,0,0,141,23,0,0,136,23,0,0,156,23,0,0,24,24,0,0,
    24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,24,24,0,0,63,23,0,0,30,24,0,0,
    142,8,0,0,18,23,0,0,44,1,0,0,196,0,0,0,236,0,0,0,20,1,0,0,61,1,0,0,84,1,0,0,
    157,1,0,0,225,1,0,0,230,2,0,0,31,3,0,0,157,3,0,0,112,4,0,0,120,4,0,0,140,5,0,0,
    14,6,0,0,94,6,0,0,157,6,0,0,221,6,0,0,250,6,0,0,30,9,0,0,39,10,0,0,184,10,0,0,
    164,11,0,0,254,11,0,0,217,12,0,0,82,13,0,0,211,13,0,0,90,14,0,0,168,14,0,0,53,15,0,0,
    220,15,0,0,113,16,0,0,205,16,0,0,23,17,0,0,70,17,0,0,216,17,0,0,33,18,0,0,225,18,0,0,
    37,19,0,0,109,19,0,0,123,20,0,0,222,20,0,0,166,22,0,0,191,22,0,0,217,22,0,0,240,22,0,0,
    4,0,0,0,4,0,0,0);

  begin with Image do begin
    Name := 'inExpr'; Path := Name+'.pas';
    Pool := 279; Procs := 49; Code := Procs;
    Multi := 1; Extra := 4;
    Globals := 14; SetLength(Imports,8);
    SetLength(Data,64+SizeOf(DataBytes)); Move(DataBytes,Data[64],SizeOf(DataBytes));
    Imports[0].Target := 309;
    Imports[1].Target := 311;
    Imports[2].Target := 307;
    Imports[3].Target := 316;
    Imports[4].Target := 332;
    Imports[5].Target := 312;
    Imports[6].Target := 333;
    Imports[7].Target := 328;
  end end;

procedure Run310(var PC: Integer; const D: TDirectContext);
  procedure Routine4;
  label B196, B206, B212, B218, B221, B233;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      196: goto B196;
      206: goto B206;
      212: goto B212;
      218: goto B218;
      221: goto B221;
      233: goto B233;
    else D.Trap('invalid continuation') end;
  B196:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := v2 div 4+1;
    v4 := D.Reserve(v3);
    D.Words[D.Check(D.Frame^+7)] := v4;
    D.CopyWords(v4,v1,v3);
    v5 := D.Words[D.Check(D.Frame^+8)];
    v6 := Ord(v5 <> 2147483520);
    if v6=0 then begin D.Step(221); goto B221 end else begin D.Step(206); goto B206 end;
  B206:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 4);
    if v3=0 then begin D.Step(221); goto B221 end else begin D.Step(212); goto B212 end;
  B212:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(221); goto B221 end else begin D.Step(218); goto B218 end;
  B218:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(3)] := v2;
    begin D.Step(221); goto B221 end;
  B221:
    v1 := D.Words[D.Global(3)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.ExternalWord(D.Target(1),10);
    D.Store(v6);
    D.ResultWord(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 233;
    D.IndirectCall();
    Exit;
  B233:
    D.Release(1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine5;
  label B236, B245, B253, B255, B260, B265, B274;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      236: goto B236;
      245: goto B245;
      253: goto B253;
      255: goto B255;
      260: goto B260;
      265: goto B265;
      274: goto B274;
    else D.Trap('invalid continuation') end;
  B236:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+7)] := 0;
    D.Words[D.Check(D.Frame^+8)] := 30;
    begin D.Step(245); goto B245 end;
  B245:
    v1 := D.Words[D.Check(D.Frame^+7)];
    if Cardinal(v1)>31 then D.Trap('set element');
    v2 := LongInt(Cardinal(1) shl v1);
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := Ord(v3 < v4);
    if v5=0 then begin D.Step(255); goto B255 end else begin D.Step(253); goto B253 end;
  B253:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  B255:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := Ord(v1 = v2);
    if v3=0 then begin D.Step(265); goto B265 end else begin D.Step(260); goto B260 end;
  B260:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    D.ResultWord(1);
    D.ReturnFrame();
    Exit;
  B265:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+7)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(245); goto B245 end else begin D.Step(274); goto B274 end;
  B274:
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine6;
  label B276, B288, B289, B299;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      276: goto B276;
      288: goto B288;
      289: goto B289;
      299: goto B299;
    else D.Trap('invalid continuation') end;
  B276:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord((Cardinal(v4)<32) and Odd(Cardinal(776) shr (v4 and 31)));
    if v5=0 then begin D.Step(289); goto B289 end else begin D.Step(288); goto B288 end;
  B288:
    D.ReturnFrame();
    Exit;
  B289:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+2;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 299;
    D.Enter(4,D.Frame^);
    Exit;
  B299:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine3;
  label B300, B311, B314;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      300: goto B300;
      311: goto B311;
      314: goto B314;
    else D.Trap('invalid continuation') end;
  B300:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 311;
    D.Invoke(D.Target(8),8);
    Exit;
  B311:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 314;
    D.Enter(6,D.Frame^);
    Exit;
  B314:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine7;
  label B317, B326, B330, B333, B339;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      317: goto B317;
      326: goto B326;
      330: goto B330;
      333: goto B333;
      339: goto B339;
    else D.Trap('invalid continuation') end;
  B317:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 326;
    D.Enter(2,D.Frame^);
    Exit;
  B326:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(339); goto B339 end else begin D.Step(330); goto B330 end;
  B330:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 333;
    D.Enter(3,D.Frame^);
    Exit;
  B333:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 339;
    D.Invoke(D.Target(6),18);
    Exit;
  B339:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine8;
  label B340, B351, B354, B359, B360, B367, B376, B379, B385, B386, B390, B393, B399, B405, B408;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      340: goto B340;
      351: goto B351;
      354: goto B354;
      359: goto B359;
      360: goto B360;
      367: goto B367;
      376: goto B376;
      379: goto B379;
      385: goto B385;
      386: goto B386;
      390: goto B390;
      393: goto B393;
      399: goto B399;
      405: goto B405;
      408: goto B408;
    else D.Trap('invalid continuation') end;
  B340:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 351;
    D.Enter(2,D.Frame^);
    Exit;
  B351:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 354;
    D.Enter(2,D.Frame^);
    Exit;
  B354:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(360); goto B360 end else begin D.Step(359); goto B359 end;
  B359:
    D.ReturnFrame();
    Exit;
  B360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(386); goto B386 end else begin D.Step(367); goto B367 end;
  B367:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(386); goto B386 end else begin D.Step(376); goto B376 end;
  B376:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 379;
    D.Enter(3,D.Frame^);
    Exit;
  B379:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 385;
    D.Invoke(D.Target(6),18);
    Exit;
  B385:
    D.ReturnFrame();
    Exit;
  B386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(399); goto B399 end else begin D.Step(390); goto B390 end;
  B390:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 393;
    D.Enter(3,D.Frame^);
    Exit;
  B393:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 399;
    D.Invoke(D.Target(6),18);
    Exit;
  B399:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(408); goto B408 end else begin D.Step(405); goto B405 end;
  B405:
    PC := 408;
    D.Invoke(D.Target(6),10);
    Exit;
  B408:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ForwardWords(v1,v2,4);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine9;
  label B413, B424, B432, B435, B438, B444, B449, B452, B455, B460, B461, B466, B471, B475, B477, B480;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      413: goto B413;
      424: goto B424;
      432: goto B432;
      435: goto B435;
      438: goto B438;
      444: goto B444;
      449: goto B449;
      452: goto B452;
      455: goto B455;
      460: goto B460;
      461: goto B461;
      466: goto B466;
      471: goto B471;
      475: goto B475;
      477: goto B477;
      480: goto B480;
    else D.Trap('invalid continuation') end;
  B413:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 424;
    D.Enter(3,D.Frame^);
    Exit;
  B424:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+8)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(22) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(435); goto B435 end else begin D.Step(432); goto B432 end;
  B432:
    D.Trap('TRAP 72');
    Exit;
  B435:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 438;
    D.Enter(2,D.Frame^);
    Exit;
  B438:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(452); goto B452 end else begin D.Step(444); goto B444 end;
  B444:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 449;
    D.Invoke(D.Target(6),18);
    Exit;
  B449:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    begin D.Step(452); goto B452 end;
  B452:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 455;
    D.Enter(2,D.Frame^);
    Exit;
  B455:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(461); goto B461 end else begin D.Step(460); goto B460 end;
  B460:
    D.ReturnFrame();
    Exit;
  B461:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 466;
    D.Invoke(D.Target(6),18);
    Exit;
  B466:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3<>0 then begin D.ResultWord(1); begin D.Step(475); goto B475 end end else begin D.Step(471); goto B471 end;
  B471:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    D.ResultWord(v3);
    begin D.Step(475); goto B475 end;
  B475:
    v1 := D.Argument();
    if v1=0 then begin D.Step(480); goto B480 end else begin D.Step(477); goto B477 end;
  B477:
    PC := 480;
    D.Invoke(D.Target(6),10);
    Exit;
  B480:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine10;
  label B481, B495, B511, B530, B533, B538, B543, B548, B553, B555, B560, B565, B570, B575, B577, B582, B587, B592, B597, B602, B607, B612, B617, B619, B620, B623, B625, B644, B647, B652, B657, B662, B667, B669, B674, B679, B684, B689, B691, B696, B701, B706, B711, B716, B721, B726, B731, B733, B734, B737;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      481: goto B481;
      495: goto B495;
      511: goto B511;
      530: goto B530;
      533: goto B533;
      538: goto B538;
      543: goto B543;
      548: goto B548;
      553: goto B553;
      555: goto B555;
      560: goto B560;
      565: goto B565;
      570: goto B570;
      575: goto B575;
      577: goto B577;
      582: goto B582;
      587: goto B587;
      592: goto B592;
      597: goto B597;
      602: goto B602;
      607: goto B607;
      612: goto B612;
      617: goto B617;
      619: goto B619;
      620: goto B620;
      623: goto B623;
      625: goto B625;
      644: goto B644;
      647: goto B647;
      652: goto B652;
      657: goto B657;
      662: goto B662;
      667: goto B667;
      669: goto B669;
      674: goto B674;
      679: goto B679;
      684: goto B684;
      689: goto B689;
      691: goto B691;
      696: goto B696;
      701: goto B701;
      706: goto B706;
      711: goto B711;
      716: goto B716;
      721: goto B721;
      726: goto B726;
      731: goto B731;
      733: goto B733;
      734: goto B734;
      737: goto B737;
    else D.Trap('invalid continuation') end;
  B481:
    D.Reserve(2);
    v1 := D.Pool()+11;
    D.Words[D.Check(D.Frame^+5)] := v1;
    v2 := D.Pool()+15;
    D.Words[D.Check(D.Frame^+4)] := v2;
    D.ResultWord(2);
    PC := 495;
    D.Invoke(D.Target(6),1);
    Exit;
  B495:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(625); goto B625 end else begin D.Step(511); goto B511 end;
  B511:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(619); goto B619 end else begin D.Step(530); goto B530 end;
  B530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B533:
    D.ResultWord(246);
    PC := 538;
    D.Invoke(D.Target(4),1);
    Exit;
  B538:
    D.ResultWord(208);
    PC := 543;
    D.Invoke(D.Target(4),1);
    Exit;
  B543:
    D.ResultWord(34);
    PC := 548;
    D.Invoke(D.Target(4),1);
    Exit;
  B548:
    D.ResultWord(200);
    PC := 553;
    D.Invoke(D.Target(4),1);
    Exit;
  B553:
    begin D.Step(737); goto B737 end;
  B555:
    D.ResultWord(247);
    PC := 560;
    D.Invoke(D.Target(4),1);
    Exit;
  B560:
    D.ResultWord(208);
    PC := 565;
    D.Invoke(D.Target(4),1);
    Exit;
  B565:
    D.ResultWord(35);
    PC := 570;
    D.Invoke(D.Target(4),1);
    Exit;
  B570:
    D.ResultWord(200);
    PC := 575;
    D.Invoke(D.Target(4),1);
    Exit;
  B575:
    begin D.Step(737); goto B737 end;
  B577:
    D.ResultWord(247);
    PC := 582;
    D.Invoke(D.Target(4),1);
    Exit;
  B582:
    D.ResultWord(208);
    PC := 587;
    D.Invoke(D.Target(4),1);
    Exit;
  B587:
    D.ResultWord(35);
    PC := 592;
    D.Invoke(D.Target(4),1);
    Exit;
  B592:
    D.ResultWord(200);
    PC := 597;
    D.Invoke(D.Target(4),1);
    Exit;
  B597:
    D.ResultWord(247);
    PC := 602;
    D.Invoke(D.Target(4),1);
    Exit;
  B602:
    D.ResultWord(210);
    PC := 607;
    D.Invoke(D.Target(4),1);
    Exit;
  B607:
    D.ResultWord(35);
    PC := 612;
    D.Invoke(D.Target(4),1);
    Exit;
  B612:
    D.ResultWord(218);
    PC := 617;
    D.Invoke(D.Target(4),1);
    Exit;
  B617:
    begin D.Step(737); goto B737 end;
  B619:
    v1 := D.Argument();
    begin D.Step(620); goto B620 end;
  B620:
    D.Trap('TRAP 69');
    Exit;
  B623:
    begin D.Step(737); goto B737 end;
  B625:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(733); goto B733 end else begin D.Step(644); goto B644 end;
  B644:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B647:
    D.ResultWord(246);
    PC := 652;
    D.Invoke(D.Target(4),1);
    Exit;
  B652:
    D.ResultWord(209);
    PC := 657;
    D.Invoke(D.Target(4),1);
    Exit;
  B657:
    D.ResultWord(34);
    PC := 662;
    D.Invoke(D.Target(4),1);
    Exit;
  B662:
    D.ResultWord(193);
    PC := 667;
    D.Invoke(D.Target(4),1);
    Exit;
  B667:
    begin D.Step(737); goto B737 end;
  B669:
    D.ResultWord(247);
    PC := 674;
    D.Invoke(D.Target(4),1);
    Exit;
  B674:
    D.ResultWord(209);
    PC := 679;
    D.Invoke(D.Target(4),1);
    Exit;
  B679:
    D.ResultWord(35);
    PC := 684;
    D.Invoke(D.Target(4),1);
    Exit;
  B684:
    D.ResultWord(193);
    PC := 689;
    D.Invoke(D.Target(4),1);
    Exit;
  B689:
    begin D.Step(737); goto B737 end;
  B691:
    D.ResultWord(247);
    PC := 696;
    D.Invoke(D.Target(4),1);
    Exit;
  B696:
    D.ResultWord(209);
    PC := 701;
    D.Invoke(D.Target(4),1);
    Exit;
  B701:
    D.ResultWord(35);
    PC := 706;
    D.Invoke(D.Target(4),1);
    Exit;
  B706:
    D.ResultWord(193);
    PC := 711;
    D.Invoke(D.Target(4),1);
    Exit;
  B711:
    D.ResultWord(247);
    PC := 716;
    D.Invoke(D.Target(4),1);
    Exit;
  B716:
    D.ResultWord(211);
    PC := 721;
    D.Invoke(D.Target(4),1);
    Exit;
  B721:
    D.ResultWord(35);
    PC := 726;
    D.Invoke(D.Target(4),1);
    Exit;
  B726:
    D.ResultWord(211);
    PC := 731;
    D.Invoke(D.Target(4),1);
    Exit;
  B731:
    begin D.Step(737); goto B737 end;
  B733:
    v1 := D.Argument();
    begin D.Step(734); goto B734 end;
  B734:
    D.Trap('TRAP 69');
    Exit;
  B737:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine11;
  label B742, B758, B774, B778, B783, B785, B789, B794;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      742: goto B742;
      758: goto B758;
      774: goto B774;
      778: goto B778;
      783: goto B783;
      785: goto B785;
      789: goto B789;
      794: goto B794;
    else D.Trap('invalid continuation') end;
  B742:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 > 2);
    if v5=0 then begin D.Step(794); goto B794 end else begin D.Step(758); goto B758 end;
  B758:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(785); goto B785 end else begin D.Step(774); goto B774 end;
  B774:
    D.ResultWord(11);
    PC := 778;
    D.Invoke(D.Target(4),1);
    Exit;
  B778:
    D.ResultWord(194);
    PC := 783;
    D.Invoke(D.Target(4),1);
    Exit;
  B783:
    begin D.Step(794); goto B794 end;
  B785:
    D.ResultWord(11);
    PC := 789;
    D.Invoke(D.Target(4),1);
    Exit;
  B789:
    D.ResultWord(203);
    PC := 794;
    D.Invoke(D.Target(4),1);
    Exit;
  B794:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine12;
  label B799, B819, B822, B828, B844, B845, B846, B850, B856, B872, B875, B876, B877, B881, B887, B903, B908, B909, B910, B915, B920, B921, B924;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      799: goto B799;
      819: goto B819;
      822: goto B822;
      828: goto B828;
      844: goto B844;
      845: goto B845;
      846: goto B846;
      850: goto B850;
      856: goto B856;
      872: goto B872;
      875: goto B875;
      876: goto B876;
      877: goto B877;
      881: goto B881;
      887: goto B887;
      903: goto B903;
      908: goto B908;
      909: goto B909;
      910: goto B910;
      915: goto B915;
      920: goto B920;
      921: goto B921;
      924: goto B924;
    else D.Trap('invalid continuation') end;
  B799:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+19;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (4));
    v8 := Ord((v7>=0) and (v7<=10));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(920); goto B920 end else begin D.Step(819); goto B819 end;
  B819:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B822:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 828;
    D.Enter(9,D.Frame^);
    Exit;
  B828:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 844;
    D.Invoke(D.Target(6),18);
    Exit;
  B844:
    PC := 845;
    D.Enter(10,D.Frame^);
    Exit;
  B845:
    PC := 846;
    D.Enter(11,D.Frame^);
    Exit;
  B846:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B850:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 856;
    D.Enter(9,D.Frame^);
    Exit;
  B856:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 872;
    D.Invoke(D.Target(6),18);
    Exit;
  B872:
    PC := 875;
    D.Invoke(D.Target(6),10);
    Exit;
  B875:
    PC := 876;
    D.Enter(10,D.Frame^);
    Exit;
  B876:
    PC := 877;
    D.Enter(11,D.Frame^);
    Exit;
  B877:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    D.ReturnFrame();
    Exit;
  B881:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 887;
    D.Enter(8,D.Frame^);
    Exit;
  B887:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(910); goto B910 end else begin D.Step(903); goto B903 end;
  B903:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 908;
    D.Invoke(D.Target(6),6);
    Exit;
  B908:
    PC := 909;
    D.Enter(11,D.Frame^);
    Exit;
  B909:
    D.ReturnFrame();
    Exit;
  B910:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 915;
    D.Invoke(D.Target(6),6);
    Exit;
  B915:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B920:
    v1 := D.Argument();
    begin D.Step(921); goto B921 end;
  B921:
    D.Trap('TRAP 69');
    Exit;
  B924:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine13;
  label B925, B945, B948, B954, B959, B962, B966, B972, B977, B980, B984, B990, B1006, B1011, B1014, B1021, B1026, B1031, B1034, B1037, B1038, B1044, B1060, B1065, B1068, B1075, B1080, B1085, B1088, B1091, B1092, B1098, B1114, B1119, B1120, B1121, B1126, B1131, B1132, B1135;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      925: goto B925;
      945: goto B945;
      948: goto B948;
      954: goto B954;
      959: goto B959;
      962: goto B962;
      966: goto B966;
      972: goto B972;
      977: goto B977;
      980: goto B980;
      984: goto B984;
      990: goto B990;
      1006: goto B1006;
      1011: goto B1011;
      1014: goto B1014;
      1021: goto B1021;
      1026: goto B1026;
      1031: goto B1031;
      1034: goto B1034;
      1037: goto B1037;
      1038: goto B1038;
      1044: goto B1044;
      1060: goto B1060;
      1065: goto B1065;
      1068: goto B1068;
      1075: goto B1075;
      1080: goto B1080;
      1085: goto B1085;
      1088: goto B1088;
      1091: goto B1091;
      1092: goto B1092;
      1098: goto B1098;
      1114: goto B1114;
      1119: goto B1119;
      1120: goto B1120;
      1121: goto B1121;
      1126: goto B1126;
      1131: goto B1131;
      1132: goto B1132;
      1135: goto B1135;
    else D.Trap('invalid continuation') end;
  B925:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+30;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+4)];
    v6 := D.Words[D.Check(Int64(v5)+0)];
    v7 := LongInt(Int64(v6) - (4));
    v8 := Ord((v7>=0) and (v7<=11));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(1131); goto B1131 end else begin D.Step(945); goto B945 end;
  B945:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B948:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 954;
    D.Enter(9,D.Frame^);
    Exit;
  B954:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 959;
    D.Invoke(D.Target(6),6);
    Exit;
  B959:
    PC := 962;
    D.Invoke(D.Target(6),11);
    Exit;
  B962:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B966:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 972;
    D.Enter(9,D.Frame^);
    Exit;
  B972:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 977;
    D.Invoke(D.Target(6),6);
    Exit;
  B977:
    PC := 980;
    D.Invoke(D.Target(6),11);
    Exit;
  B980:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B984:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 990;
    D.Enter(9,D.Frame^);
    Exit;
  B990:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1026); goto B1026 end else begin D.Step(1006); goto B1006 end;
  B1006:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1011;
    D.Invoke(D.Target(6),18);
    Exit;
  B1011:
    PC := 1014;
    D.Invoke(D.Target(6),10);
    Exit;
  B1014:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1021;
    D.Invoke(D.Target(6),6);
    Exit;
  B1021:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    begin D.Step(1034); goto B1034 end;
  B1026:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1031;
    D.Invoke(D.Target(6),6);
    Exit;
  B1031:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    begin D.Step(1034); goto B1034 end;
  B1034:
    PC := 1037;
    D.Invoke(D.Target(6),11);
    Exit;
  B1037:
    D.ReturnFrame();
    Exit;
  B1038:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1044;
    D.Enter(9,D.Frame^);
    Exit;
  B1044:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1080); goto B1080 end else begin D.Step(1060); goto B1060 end;
  B1060:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1065;
    D.Invoke(D.Target(6),18);
    Exit;
  B1065:
    PC := 1068;
    D.Invoke(D.Target(6),10);
    Exit;
  B1068:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1075;
    D.Invoke(D.Target(6),6);
    Exit;
  B1075:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    begin D.Step(1088); goto B1088 end;
  B1080:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1085;
    D.Invoke(D.Target(6),6);
    Exit;
  B1085:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    begin D.Step(1088); goto B1088 end;
  B1088:
    PC := 1091;
    D.Invoke(D.Target(6),11);
    Exit;
  B1091:
    D.ReturnFrame();
    Exit;
  B1092:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1098;
    D.Enter(8,D.Frame^);
    Exit;
  B1098:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1121); goto B1121 end else begin D.Step(1114); goto B1114 end;
  B1114:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 1119;
    D.Invoke(D.Target(6),6);
    Exit;
  B1119:
    PC := 1120;
    D.Enter(11,D.Frame^);
    Exit;
  B1120:
    D.ReturnFrame();
    Exit;
  B1121:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1126;
    D.Invoke(D.Target(6),6);
    Exit;
  B1126:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1131:
    v1 := D.Argument();
    begin D.Step(1132); goto B1132 end;
  B1132:
    D.Trap('TRAP 69');
    Exit;
  B1135:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine14;
  label B1136, B1143;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      1136: goto B1136;
      1143: goto B1143;
    else D.Trap('invalid continuation') end;
  B1136:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1143;
    D.Enter(13,D.Frame^);
    Exit;
  B1143:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine15;
  label B1144, B1166, B1170, B1174, B1181, B1190, B1194, B1200, B1202, B1206, B1210, B1216, B1222, B1225, B1238, B1241, B1246, B1251, B1256, B1261, B1262, B1271, B1274, B1279, B1282, B1283, B1288, B1291, B1292, B1308, B1313, B1316, B1323, B1328, B1333, B1336, B1337, B1353, B1358, B1361, B1368, B1373, B1378, B1381, B1382, B1398, B1403, B1404, B1405, B1410, B1415, B1416, B1419;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1144: goto B1144;
      1166: goto B1166;
      1170: goto B1170;
      1174: goto B1174;
      1181: goto B1181;
      1190: goto B1190;
      1194: goto B1194;
      1200: goto B1200;
      1202: goto B1202;
      1206: goto B1206;
      1210: goto B1210;
      1216: goto B1216;
      1222: goto B1222;
      1225: goto B1225;
      1238: goto B1238;
      1241: goto B1241;
      1246: goto B1246;
      1251: goto B1251;
      1256: goto B1256;
      1261: goto B1261;
      1262: goto B1262;
      1271: goto B1271;
      1274: goto B1274;
      1279: goto B1279;
      1282: goto B1282;
      1283: goto B1283;
      1288: goto B1288;
      1291: goto B1291;
      1292: goto B1292;
      1308: goto B1308;
      1313: goto B1313;
      1316: goto B1316;
      1323: goto B1323;
      1328: goto B1328;
      1333: goto B1333;
      1336: goto B1336;
      1337: goto B1337;
      1353: goto B1353;
      1358: goto B1358;
      1361: goto B1361;
      1368: goto B1368;
      1373: goto B1373;
      1378: goto B1378;
      1381: goto B1381;
      1382: goto B1382;
      1398: goto B1398;
      1403: goto B1403;
      1404: goto B1404;
      1405: goto B1405;
      1410: goto B1410;
      1415: goto B1415;
      1416: goto B1416;
      1419: goto B1419;
    else D.Trap('invalid continuation') end;
  B1144:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+42;
    D.Words[D.Check(D.Frame^+10)] := v3;
    v4 := D.Pool()+54;
    D.Words[D.Check(D.Frame^+9)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+5)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1166;
    D.Enter(2,D.Frame^);
    Exit;
  B1166:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1170;
    D.Enter(2,D.Frame^);
    Exit;
  B1170:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1262); goto B1262 end else begin D.Step(1174); goto B1174 end;
  B1174:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1181); goto B1181 end;
  B1181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(1202); goto B1202 end else begin D.Step(1190); goto B1190 end;
  B1190:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1194;
    D.Enter(3,D.Frame^);
    Exit;
  B1194:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1200;
    D.Invoke(D.Target(6),18);
    Exit;
  B1200:
    begin D.Step(1262); goto B1262 end;
  B1202:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    if v2=0 then begin D.Step(1216); goto B1216 end else begin D.Step(1206); goto B1206 end;
  B1206:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1210;
    D.Enter(3,D.Frame^);
    Exit;
  B1210:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1216;
    D.Invoke(D.Target(6),18);
    Exit;
  B1216:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(1225); goto B1225 end else begin D.Step(1222); goto B1222 end;
  B1222:
    PC := 1225;
    D.Invoke(D.Target(6),10);
    Exit;
  B1225:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ForwardWords(v1,v2,4);
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := LongInt(Int64(v4) - (12));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(1261); goto B1261 end else begin D.Step(1238); goto B1238 end;
  B1238:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1241:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 15;
    begin D.Step(1262); goto B1262 end;
  B1246:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 14;
    begin D.Step(1262); goto B1262 end;
  B1251:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    begin D.Step(1262); goto B1262 end;
  B1256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    begin D.Step(1262); goto B1262 end;
  B1261:
    v1 := D.Argument();
    begin D.Step(1262); goto B1262 end;
  B1262:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1415); goto B1415 end else begin D.Step(1271); goto B1271 end;
  B1271:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1274:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1279;
    D.Invoke(D.Target(6),6);
    Exit;
  B1279:
    PC := 1282;
    D.Invoke(D.Target(6),11);
    Exit;
  B1282:
    D.ReturnFrame();
    Exit;
  B1283:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1288;
    D.Invoke(D.Target(6),6);
    Exit;
  B1288:
    PC := 1291;
    D.Invoke(D.Target(6),11);
    Exit;
  B1291:
    D.ReturnFrame();
    Exit;
  B1292:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1328); goto B1328 end else begin D.Step(1308); goto B1308 end;
  B1308:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1313;
    D.Invoke(D.Target(6),18);
    Exit;
  B1313:
    PC := 1316;
    D.Invoke(D.Target(6),10);
    Exit;
  B1316:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1323;
    D.Invoke(D.Target(6),6);
    Exit;
  B1323:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 13;
    begin D.Step(1333); goto B1333 end;
  B1328:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1333;
    D.Invoke(D.Target(6),6);
    Exit;
  B1333:
    PC := 1336;
    D.Invoke(D.Target(6),11);
    Exit;
  B1336:
    D.ReturnFrame();
    Exit;
  B1337:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1373); goto B1373 end else begin D.Step(1353); goto B1353 end;
  B1353:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1358;
    D.Invoke(D.Target(6),18);
    Exit;
  B1358:
    PC := 1361;
    D.Invoke(D.Target(6),10);
    Exit;
  B1361:
    v1 := D.ExternalWord(D.Target(6),2);
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1368;
    D.Invoke(D.Target(6),6);
    Exit;
  B1368:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 12;
    begin D.Step(1378); goto B1378 end;
  B1373:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1378;
    D.Invoke(D.Target(6),6);
    Exit;
  B1378:
    PC := 1381;
    D.Invoke(D.Target(6),11);
    Exit;
  B1381:
    D.ReturnFrame();
    Exit;
  B1382:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 4);
    if v5=0 then begin D.Step(1405); goto B1405 end else begin D.Step(1398); goto B1398 end;
  B1398:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 1403;
    D.Invoke(D.Target(6),6);
    Exit;
  B1403:
    PC := 1404;
    D.Enter(11,D.Frame^);
    Exit;
  B1404:
    D.ReturnFrame();
    Exit;
  B1405:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1410;
    D.Invoke(D.Target(6),6);
    Exit;
  B1410:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  B1415:
    v1 := D.Argument();
    begin D.Step(1416); goto B1416 end;
  B1416:
    D.Trap('TRAP 69');
    Exit;
  B1419:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine16;
  label B1420, B1435, B1440, B1446, B1450, B1456, B1465, B1474, B1477, B1485, B1490, B1495, B1503, B1508, B1513, B1522, B1527, B1536, B1541, B1542, B1545;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1420: goto B1420;
      1435: goto B1435;
      1440: goto B1440;
      1446: goto B1446;
      1450: goto B1450;
      1456: goto B1456;
      1465: goto B1465;
      1474: goto B1474;
      1477: goto B1477;
      1485: goto B1485;
      1490: goto B1490;
      1495: goto B1495;
      1503: goto B1503;
      1508: goto B1508;
      1513: goto B1513;
      1522: goto B1522;
      1527: goto B1527;
      1536: goto B1536;
      1541: goto B1541;
      1542: goto B1542;
      1545: goto B1545;
    else D.Trap('invalid continuation') end;
  B1420:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+58;
    D.Words[D.Check(D.Frame^+8)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 1435;
    D.Enter(3,D.Frame^);
    Exit;
  B1435:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 1440;
    D.Enter(2,D.Frame^);
    Exit;
  B1440:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1446;
    D.Invoke(D.Target(7),1);
    Exit;
  B1446:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1450;
    D.Enter(2,D.Frame^);
    Exit;
  B1450:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(5);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1456;
    D.Invoke(D.Target(7),1);
    Exit;
  B1456:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 65;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(5);
    D.ResultWord(v2);
    PC := 1465;
    D.Invoke(D.Target(6),6);
    Exit;
  B1465:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := LongInt(Int64(v2) - (4));
    v4 := Ord((v3>=0) and (v3<=11));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(1541); goto B1541 end else begin D.Step(1474); goto B1474 end;
  B1474:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1477:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1485;
    D.Invoke(D.Target(6),6);
    Exit;
  B1485:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1545); goto B1545 end;
  B1490:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1545); goto B1545 end;
  B1495:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1503;
    D.Invoke(D.Target(6),6);
    Exit;
  B1503:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1545); goto B1545 end;
  B1508:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1545); goto B1545 end;
  B1513:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 64;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1522;
    D.Invoke(D.Target(6),6);
    Exit;
  B1522:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 4;
    begin D.Step(1545); goto B1545 end;
  B1527:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 64;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 1536;
    D.Invoke(D.Target(6),6);
    Exit;
  B1536:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 5;
    begin D.Step(1545); goto B1545 end;
  B1541:
    v1 := D.Argument();
    begin D.Step(1542); goto B1542 end;
  B1542:
    D.Trap('TRAP 69');
    Exit;
  B1545:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine17;
  label B1550, B1567, B1572, B1578, B1583, B1586, B1595, B1609, B1612, B1616, B1620, B1624, B1628;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1550: goto B1550;
      1567: goto B1567;
      1572: goto B1572;
      1578: goto B1578;
      1583: goto B1583;
      1586: goto B1586;
      1595: goto B1595;
      1609: goto B1609;
      1612: goto B1612;
      1616: goto B1616;
      1620: goto B1620;
      1624: goto B1624;
      1628: goto B1628;
    else D.Trap('invalid continuation') end;
  B1550:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+72;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 1567;
    D.Invoke(D.Target(8),11);
    Exit;
  B1567:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1572;
    D.Invoke(D.Target(6),18);
    Exit;
  B1572:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1578;
    D.Invoke(D.Target(8),11);
    Exit;
  B1578:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 1583;
    D.Invoke(D.Target(6),18);
    Exit;
  B1583:
    PC := 1586;
    D.Invoke(D.Target(6),13);
    Exit;
  B1586:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Pool()+70;
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(7);
    PC := 1595;
    D.Invoke(D.Target(3),6);
    Exit;
  B1595:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := LongInt(Int64(v3) - (12));
    v5 := Ord((v4>=0) and (v4<=3));
    D.ResultWord(v4);
    if v5=0 then begin D.Step(1628); goto B1628 end else begin D.Step(1609); goto B1609 end;
  B1609:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1612:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 2;
    D.ReturnFrame();
    Exit;
  B1616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B1620:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 6;
    D.ReturnFrame();
    Exit;
  B1624:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 7;
    D.ReturnFrame();
    Exit;
  B1628:
    v1 := D.Argument();
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine18;
  label B1630, B1644, B1649, B1652, B1655, B1656, B1660, B1661, B1664, B1665, B1668, B1669, B1672, B1673, B1677, B1678, B1681, B1682, B1683, B1692;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      1630: goto B1630;
      1644: goto B1644;
      1649: goto B1649;
      1652: goto B1652;
      1655: goto B1655;
      1656: goto B1656;
      1660: goto B1660;
      1661: goto B1661;
      1664: goto B1664;
      1665: goto B1665;
      1668: goto B1668;
      1669: goto B1669;
      1672: goto B1672;
      1673: goto B1673;
      1677: goto B1677;
      1678: goto B1678;
      1681: goto B1681;
      1682: goto B1682;
      1683: goto B1683;
      1692: goto B1692;
    else D.Trap('invalid continuation') end;
  B1630:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+76;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 1644;
    D.Invoke(D.Target(5),15);
    Exit;
  B1644:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(1682); goto B1682 end else begin D.Step(1649); goto B1649 end;
  B1649:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B1652:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1655;
    D.Enter(15,D.Frame^);
    Exit;
  B1655:
    D.ReturnFrame();
    Exit;
  B1656:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1660;
    D.Enter(16,D.Frame^);
    Exit;
  B1660:
    D.ReturnFrame();
    Exit;
  B1661:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1664;
    D.Enter(13,D.Frame^);
    Exit;
  B1664:
    D.ReturnFrame();
    Exit;
  B1665:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1668;
    D.Enter(13,D.Frame^);
    Exit;
  B1668:
    D.ReturnFrame();
    Exit;
  B1669:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1672;
    D.Enter(12,D.Frame^);
    Exit;
  B1672:
    D.ReturnFrame();
    Exit;
  B1673:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1677;
    D.Enter(17,D.Frame^);
    Exit;
  B1677:
    D.ReturnFrame();
    Exit;
  B1678:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1681;
    D.Enter(14,D.Frame^);
    Exit;
  B1681:
    D.ReturnFrame();
    Exit;
  B1682:
    v1 := D.Argument();
    begin D.Step(1683); goto B1683 end;
  B1683:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 1692;
    D.Enter(4,D.Frame^);
    Exit;
  B1692:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine19;
  label B1693, B1703, B1711, B1718, B1722, B1729, B1737;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      1693: goto B1693;
      1703: goto B1703;
      1711: goto B1711;
      1718: goto B1718;
      1722: goto B1722;
      1729: goto B1729;
      1737: goto B1737;
    else D.Trap('invalid continuation') end;
  B1693:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Check(D.Frame^+4);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1703;
    D.Enter(18,D.Frame^);
    Exit;
  B1703:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1711;
    D.Invoke(D.Target(6),18);
    Exit;
  B1711:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := LongInt(Int64(112) + (v1));
    D.ResultWord(v2);
    PC := 1718;
    D.Invoke(D.Target(4),1);
    Exit;
  B1718:
    D.ResultWord(0);
    PC := 1722;
    D.Invoke(D.Target(4),1);
    Exit;
  B1722:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 1729;
    D.Invoke(D.Target(6),11);
    Exit;
  B1729:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 1737;
    D.Invoke(D.Target(6),18);
    Exit;
  B1737:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.Words[D.Check(D.Frame^+7)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine20;
  label B1757, B1763;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      1757: goto B1757;
      1763: goto B1763;
    else D.Trap('invalid continuation') end;
  B1757:
    D.SaveValues();
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Check(D.Frame^+6);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1763;
    D.Enter(18,D.Frame^);
    Exit;
  B1763:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+1)] := 3;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v2)+0)] := v3;
    v4 := D.ExternalWord(D.Target(3),2);
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+3)] := v5;
    v6 := D.ExternalWord(D.Target(3),2);
    v7 := D.Words[D.Check(D.Frame^+6)];
    if (v7<0) or (v7>15) then D.Trap('range');
    D.Words[D.Check(Int64(v6)+2)] := v7;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine21;
  label B1786, B1804, B1808, B1814, B1820, B1823, B1829, B1834, B1839, B1848, B1859, B1867, B1871, B1880, B1888, B1892, B1901, B1905, B1907, B1912, B1921, B1926, B1935, B1939, B1944, B1947, B1954, B1959, B1971, B1985, B1990, B2020, B2034, B2042, B2046, B2059, B2076, B2090, B2094, B2099, B2105, B2108, B2113, B2115, B2120, B2125, B2130, B2146, B2150, B2155, B2157, B2161, B2166, B2169;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      1786: goto B1786;
      1804: goto B1804;
      1808: goto B1808;
      1814: goto B1814;
      1820: goto B1820;
      1823: goto B1823;
      1829: goto B1829;
      1834: goto B1834;
      1839: goto B1839;
      1848: goto B1848;
      1859: goto B1859;
      1867: goto B1867;
      1871: goto B1871;
      1880: goto B1880;
      1888: goto B1888;
      1892: goto B1892;
      1901: goto B1901;
      1905: goto B1905;
      1907: goto B1907;
      1912: goto B1912;
      1921: goto B1921;
      1926: goto B1926;
      1935: goto B1935;
      1939: goto B1939;
      1944: goto B1944;
      1947: goto B1947;
      1954: goto B1954;
      1959: goto B1959;
      1971: goto B1971;
      1985: goto B1985;
      1990: goto B1990;
      2020: goto B2020;
      2034: goto B2034;
      2042: goto B2042;
      2046: goto B2046;
      2059: goto B2059;
      2076: goto B2076;
      2090: goto B2090;
      2094: goto B2094;
      2099: goto B2099;
      2105: goto B2105;
      2108: goto B2108;
      2113: goto B2113;
      2115: goto B2115;
      2120: goto B2120;
      2125: goto B2125;
      2130: goto B2130;
      2146: goto B2146;
      2150: goto B2150;
      2155: goto B2155;
      2157: goto B2157;
      2161: goto B2161;
      2166: goto B2166;
      2169: goto B2169;
    else D.Trap('invalid continuation') end;
  B1786:
    D.Reserve(11);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+8)] := v5;
    v6 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+9)] := v6;
    v7 := D.Words[D.Check(D.Frame^+6)];
    v8 := D.Words[D.Check(Int64(v7)+5)];
    v9 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v8);
    D.ResultWord(v9);
    PC := 1804;
    D.Enter(2,D.Frame^);
    Exit;
  B1804:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1808;
    D.Enter(2,D.Frame^);
    Exit;
  B1808:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(1823); goto B1823 end else begin D.Step(1814); goto B1814 end;
  B1814:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(5) shr (v2 and 31)));
    if v3=0 then begin D.Step(1823); goto B1823 end else begin D.Step(1820); goto B1820 end;
  B1820:
    PC := 1823;
    D.Invoke(D.Target(6),10);
    Exit;
  B1823:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 1829;
    D.Invoke(D.Target(5),14);
    Exit;
  B1829:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+14)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 1834;
    D.Enter(3,D.Frame^);
    Exit;
  B1834:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+12)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    D.ResultWord(v4);
    PC := 1839;
    D.Enter(3,D.Frame^);
    Exit;
  B1839:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+13)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+2)];
    v6 := Ord(v5 <> 15);
    if v6=0 then begin D.Step(1859); goto B1859 end else begin D.Step(1848); goto B1848 end;
  B1848:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+2;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 1859;
    D.Enter(4,D.Frame^);
    Exit;
  B1859:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1867;
    D.Invoke(D.Target(8),3);
    Exit;
  B1867:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1871;
    D.Enter(6,D.Frame^);
    Exit;
  B1871:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+10)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+0)];
    v5 := Ord(v4 = 3);
    if v5=0 then begin D.Step(1921); goto B1921 end else begin D.Step(1880); goto B1880 end;
  B1880:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 1888;
    D.Invoke(D.Target(8),4);
    Exit;
  B1888:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 1892;
    D.Enter(6,D.Frame^);
    Exit;
  B1892:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := Ord(v4 < v5);
    if v6<>0 then begin D.ResultWord(1); begin D.Step(1905); goto B1905 end end else begin D.Step(1901); goto B1901 end;
  B1901:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+11)];
    v4 := Ord(v2 > v3);
    D.ResultWord(v4);
    begin D.Step(1905); goto B1905 end;
  B1905:
    v1 := D.Argument();
    if v1=0 then begin D.Step(1912); goto B1912 end else begin D.Step(1907); goto B1907 end;
  B1907:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    begin D.Step(2094); goto B2094 end;
  B1912:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    v4 := LongInt(Int64(v2) - (v3));
    if Cardinal(v4)>31 then D.Trap('set element');
    v5 := LongInt(Cardinal(1) shl v4);
    D.Words[D.Check(Int64(v1)+1)] := v5;
    begin D.Step(2094); goto B2094 end;
  B1921:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(D.Frame^+12)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 1926;
    D.Invoke(D.Target(6),18);
    Exit;
  B1926:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+9)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(5) shr (v3 and 31)));
    if v4=0 then begin D.Step(1939); goto B1939 end else begin D.Step(1935); goto B1935 end;
  B1935:
    D.ResultWord(2);
    PC := 1939;
    D.Invoke(D.Target(6),1);
    Exit;
  B1939:
    v1 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 1944;
    D.Invoke(D.Target(6),6);
    Exit;
  B1944:
    v1 := D.Words[D.Check(D.Frame^+14)];
    if v1=0 then begin D.Step(1954); goto B1954 end else begin D.Step(1947); goto B1947 end;
  B1947:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+2)] := 13;
    begin D.Step(1959); goto B1959 end;
  B1954:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+2)] := 3;
    begin D.Step(1959); goto B1959 end;
  B1959:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+3)] := v2;
    v3 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v3);
    D.SaveValues();
    PC := 1971;
    D.Invoke(D.Target(3),1);
    Exit;
  B1971:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+1)] := 3;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 1985;
    D.Invoke(D.Target(3),3);
    Exit;
  B1985:
    v1 := D.Words[D.Check(D.Frame^+12)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(2034); goto B2034 end else begin D.Step(1990); goto B1990 end;
  B1990:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+2)] := 4;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    v7 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v7);
    D.SaveValues();
    PC := 2020;
    D.Invoke(D.Target(3),1);
    Exit;
  B2020:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+1)] := 3;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 2034;
    D.Invoke(D.Target(3),3);
    Exit;
  B2034:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2042;
    D.Invoke(D.Target(8),4);
    Exit;
  B2042:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2046;
    D.Enter(6,D.Frame^);
    Exit;
  B2046:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    v4 := D.Words[D.Check(D.Frame^+11)];
    v5 := D.Words[D.Check(D.Frame^+10)];
    v6 := LongInt(Int64(v4) - (v5));
    D.Words[D.Check(Int64(v3)+1)] := v6;
    v7 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(6);
    D.ResultWord(v7);
    PC := 2059;
    D.Invoke(D.Target(6),6);
    Exit;
  B2059:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+2)] := 6;
    v2 := D.ExternalWord(D.Target(3),2);
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+3)] := v3;
    v4 := D.ExternalWord(D.Target(3),2);
    D.ResultWord(v4);
    D.SaveValues();
    PC := 2076;
    D.Invoke(D.Target(3),1);
    Exit;
  B2076:
    v1 := D.Argument();
    D.RestoreValues(v1);
    v2 := D.Argument();
    v3 := D.Argument();
    D.Words[D.Check(Int64(v3)+0)] := v2;
    v4 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v4)+1)] := 3;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(Int64(v5)+0)];
    D.ResultWord(v6);
    PC := 2090;
    D.Invoke(D.Target(3),3);
    Exit;
  B2090:
    v1 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    PC := 2094;
    D.Invoke(D.Target(8),15);
    Exit;
  B2094:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(2115); goto B2115 end else begin D.Step(2099); goto B2099 end;
  B2099:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 2);
    if v3=0 then begin D.Step(2108); goto B2108 end else begin D.Step(2105); goto B2105 end;
  B2105:
    PC := 2108;
    D.Invoke(D.Target(6),10);
    Exit;
  B2108:
    v1 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 2113;
    D.Invoke(D.Target(6),6);
    Exit;
  B2113:
    begin D.Step(2125); goto B2125 end;
  B2115:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Words[D.Check(D.Frame^+13)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2120;
    D.Invoke(D.Target(6),18);
    Exit;
  B2120:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 2125;
    D.Invoke(D.Target(6),6);
    Exit;
  B2125:
    v1 := D.Words[D.Check(D.Frame^+13)];
    v2 := Ord(v1 > 2);
    if v2=0 then begin D.Step(2166); goto B2166 end else begin D.Step(2130); goto B2130 end;
  B2130:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2157); goto B2157 end else begin D.Step(2146); goto B2146 end;
  B2146:
    D.ResultWord(11);
    PC := 2150;
    D.Invoke(D.Target(4),1);
    Exit;
  B2150:
    D.ResultWord(194);
    PC := 2155;
    D.Invoke(D.Target(4),1);
    Exit;
  B2155:
    begin D.Step(2166); goto B2166 end;
  B2157:
    D.ResultWord(11);
    PC := 2161;
    D.Invoke(D.Target(4),1);
    Exit;
  B2161:
    D.ResultWord(203);
    PC := 2166;
    D.Invoke(D.Target(4),1);
    Exit;
  B2166:
    PC := 2169;
    D.Invoke(D.Target(6),11);
    Exit;
  B2169:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+1)] := 3;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := 5;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+3)] := v4;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v5)+0)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine1;
  label B2190, B2212, B2215, B2220, B2221, B2224, B2230, B2234, B2239, B2240, B2243, B2249, B2253, B2258, B2259, B2265, B2266, B2272, B2273, B2279, B2280, B2286, B2287, B2293, B2294, B2300, B2301, B2306, B2307, B2308, B2310, B2313;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      2190: goto B2190;
      2212: goto B2212;
      2215: goto B2215;
      2220: goto B2220;
      2221: goto B2221;
      2224: goto B2224;
      2230: goto B2230;
      2234: goto B2234;
      2239: goto B2239;
      2240: goto B2240;
      2243: goto B2243;
      2249: goto B2249;
      2253: goto B2253;
      2258: goto B2258;
      2259: goto B2259;
      2265: goto B2265;
      2266: goto B2266;
      2272: goto B2272;
      2273: goto B2273;
      2279: goto B2279;
      2280: goto B2280;
      2286: goto B2286;
      2287: goto B2287;
      2293: goto B2293;
      2294: goto B2294;
      2300: goto B2300;
      2301: goto B2301;
      2306: goto B2306;
      2307: goto B2307;
      2308: goto B2308;
      2310: goto B2310;
      2313: goto B2313;
    else D.Trap('invalid continuation') end;
  B2190:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Pool()+84;
    D.Words[D.Check(D.Frame^+8)] := v4;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := D.Words[D.Check(Int64(v5)+2)];
    v7 := LongInt(Int64(v6) - (45));
    v8 := Ord((v7>=0) and (v7<=16));
    D.ResultWord(v7);
    if v8=0 then begin D.Step(2307); goto B2307 end else begin D.Step(2212); goto B2212 end;
  B2212:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2215:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2220;
    D.Enter(1,D.Frame^);
    Exit;
  B2220:
    D.ReturnFrame();
    Exit;
  B2221:
    PC := 2224;
    D.Invoke(D.Target(3),1);
    Exit;
  B2224:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2230;
    D.Enter(1,D.Frame^);
    Exit;
  B2230:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2234;
    D.Invoke(D.Target(3),3);
    Exit;
  B2234:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2239;
    D.Enter(1,D.Frame^);
    Exit;
  B2239:
    D.ReturnFrame();
    Exit;
  B2240:
    PC := 2243;
    D.Invoke(D.Target(3),1);
    Exit;
  B2243:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2249;
    D.Enter(1,D.Frame^);
    Exit;
  B2249:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    PC := 2253;
    D.Invoke(D.Target(3),3);
    Exit;
  B2253:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2258;
    D.Enter(1,D.Frame^);
    Exit;
  B2258:
    D.ReturnFrame();
    Exit;
  B2259:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(12);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2265;
    D.Enter(20,D.Frame^);
    Exit;
  B2265:
    D.ReturnFrame();
    Exit;
  B2266:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(14);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2272;
    D.Enter(20,D.Frame^);
    Exit;
  B2272:
    D.ReturnFrame();
    Exit;
  B2273:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(15);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2279;
    D.Enter(20,D.Frame^);
    Exit;
  B2279:
    D.ReturnFrame();
    Exit;
  B2280:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(13);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2286;
    D.Enter(20,D.Frame^);
    Exit;
  B2286:
    D.ReturnFrame();
    Exit;
  B2287:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2293;
    D.Enter(20,D.Frame^);
    Exit;
  B2293:
    D.ReturnFrame();
    Exit;
  B2294:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(5);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2300;
    D.Enter(20,D.Frame^);
    Exit;
  B2300:
    D.ReturnFrame();
    Exit;
  B2301:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2306;
    D.Enter(21,D.Frame^);
    Exit;
  B2306:
    D.ReturnFrame();
    Exit;
  B2307:
    v1 := D.Argument();
    begin D.Step(2308); goto B2308 end;
  B2308:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2310;
    D.Enter(7,D.Frame^);
    Exit;
  B2310:
    PC := 2313;
    D.Invoke(D.Target(6),15);
    Exit;
  B2313:
    v1 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v1)+1)] := 3;
    v2 := D.ExternalWord(D.Target(3),2);
    D.Words[D.Check(Int64(v2)+2)] := 5;
    v3 := D.ExternalWord(D.Target(3),2);
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v3)+0)] := v4;
    v5 := D.ExternalWord(D.Target(3),2);
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v5)+3)] := v6;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine22;
  label B2334, B2350, B2355, B2360, B2363, B2364, B2368, B2374, B2381, B2397, B2403, B2407, B2415, B2418, B2423, B2432, B2433, B2438, B2447, B2448, B2453, B2462, B2467, B2476, B2481, B2490, B2494, B2495, B2496, B2499, B2500, B2504, B2511, B2515, B2519, B2522, B2528, B2535, B2538, B2548, B2551, B2587, B2588, B2589, B2598;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15: LongInt;
  begin
    case PC of
      2334: goto B2334;
      2350: goto B2350;
      2355: goto B2355;
      2360: goto B2360;
      2363: goto B2363;
      2364: goto B2364;
      2368: goto B2368;
      2374: goto B2374;
      2381: goto B2381;
      2397: goto B2397;
      2403: goto B2403;
      2407: goto B2407;
      2415: goto B2415;
      2418: goto B2418;
      2423: goto B2423;
      2432: goto B2432;
      2433: goto B2433;
      2438: goto B2438;
      2447: goto B2447;
      2448: goto B2448;
      2453: goto B2453;
      2462: goto B2462;
      2467: goto B2467;
      2476: goto B2476;
      2481: goto B2481;
      2490: goto B2490;
      2494: goto B2494;
      2495: goto B2495;
      2496: goto B2496;
      2499: goto B2499;
      2500: goto B2500;
      2504: goto B2504;
      2511: goto B2511;
      2515: goto B2515;
      2519: goto B2519;
      2522: goto B2522;
      2528: goto B2528;
      2535: goto B2535;
      2538: goto B2538;
      2548: goto B2548;
      2551: goto B2551;
      2587: goto B2587;
      2588: goto B2588;
      2589: goto B2589;
      2598: goto B2598;
    else D.Trap('invalid continuation') end;
  B2334:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+101;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+106;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 2350;
    D.Enter(2,D.Frame^);
    Exit;
  B2350:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2355;
    D.Invoke(D.Target(5),15);
    Exit;
  B2355:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2588); goto B2588 end else begin D.Step(2360); goto B2360 end;
  B2360:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2363:
    D.ReturnFrame();
    Exit;
  B2364:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2368;
    D.Enter(3,D.Frame^);
    Exit;
  B2368:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2374;
    D.Invoke(D.Target(6),18);
    Exit;
  B2374:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(1);
    PC := 2381;
    D.Invoke(D.Target(6),1);
    Exit;
  B2381:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(2403); goto B2403 end else begin D.Step(2397); goto B2397 end;
  B2397:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(2407); goto B2407 end;
  B2403:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(2407); goto B2407 end;
  B2407:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(2495); goto B2495 end else begin D.Step(2415); goto B2415 end;
  B2415:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2418:
    D.ResultWord(246);
    PC := 2423;
    D.Invoke(D.Target(4),1);
    Exit;
  B2423:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2432;
    D.Invoke(D.Target(4),1);
    Exit;
  B2432:
    D.ReturnFrame();
    Exit;
  B2433:
    D.ResultWord(247);
    PC := 2438;
    D.Invoke(D.Target(4),1);
    Exit;
  B2438:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2447;
    D.Invoke(D.Target(4),1);
    Exit;
  B2447:
    D.ReturnFrame();
    Exit;
  B2448:
    D.ResultWord(247);
    PC := 2453;
    D.Invoke(D.Target(4),1);
    Exit;
  B2453:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2462;
    D.Invoke(D.Target(4),1);
    Exit;
  B2462:
    D.ResultWord(247);
    PC := 2467;
    D.Invoke(D.Target(4),1);
    Exit;
  B2467:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2476;
    D.Invoke(D.Target(4),1);
    Exit;
  B2476:
    D.ResultWord(131);
    PC := 2481;
    D.Invoke(D.Target(4),1);
    Exit;
  B2481:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 2490;
    D.Invoke(D.Target(4),1);
    Exit;
  B2490:
    D.ResultWord(0);
    PC := 2494;
    D.Invoke(D.Target(4),1);
    Exit;
  B2494:
    D.ReturnFrame();
    Exit;
  B2495:
    v1 := D.Argument();
    begin D.Step(2496); goto B2496 end;
  B2496:
    D.Trap('TRAP 69');
    Exit;
  B2499:
    D.ReturnFrame();
    Exit;
  B2500:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2504;
    D.Enter(3,D.Frame^);
    Exit;
  B2504:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2511;
    D.Invoke(D.Target(7),1);
    Exit;
  B2511:
    D.ResultWord(1);
    PC := 2515;
    D.Invoke(D.Target(7),3);
    Exit;
  B2515:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2519:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2522;
    D.Enter(3,D.Frame^);
    Exit;
  B2522:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2528;
    D.Invoke(D.Target(6),18);
    Exit;
  B2528:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2535;
    D.Invoke(D.Target(8),3);
    Exit;
  B2535:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2538;
    D.Enter(6,D.Frame^);
    Exit;
  B2538:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Check(D.Frame^+6)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+4)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 2548;
    D.Invoke(D.Target(8),4);
    Exit;
  B2548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2551;
    D.Enter(6,D.Frame^);
    Exit;
  B2551:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Int64(v2) - (v3));
    D.Words[D.Check(D.Frame^+6)] := v4;
    v5 := D.Words[D.Global(4)];
    v6 := D.Words[D.Check(D.Frame^+6)];
    if (v6<0) or (v6>31) then D.Trap('range');
    D.Store(v6);
    v7 := LongInt(Int64(v6) - (0));
    v8 := Ord(v7 >= 0);
    v9 := LongInt(RorDWord(Cardinal(v8),1 and 31));
    v10 := SarLongInt(v9,v7 and 31);
    v11 := D.Take();
    v12 := LongInt(Int64(31) - (v11));
    v13 := LongInt(RorDWord(Cardinal(v10),v12 and 31));
    D.Words[D.Check(Int64(v5)+1)] := v13;
    v14 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v14)+0)] := 0;
    v15 := D.Words[D.Global(4)];
    D.ResultWord(4);
    D.ResultWord(v15);
    PC := 2587;
    D.Invoke(D.Target(6),6);
    Exit;
  B2587:
    D.ReturnFrame();
    Exit;
  B2588:
    v1 := D.Argument();
    begin D.Step(2589); goto B2589 end;
  B2589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2598;
    D.Enter(4,D.Frame^);
    Exit;
  B2598:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine23;
  label B2599, B2613, B2617, B2618, B2624, B2629, B2632, B2638, B2643, B2647, B2653, B2658, B2662, B2668, B2670, B2680, B2686, B2690, B2694, B2697, B2700, B2701, B2705, B2708, B2713, B2719, B2723, B2729, B2733, B2734, B2743;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2599: goto B2599;
      2613: goto B2613;
      2617: goto B2617;
      2618: goto B2618;
      2624: goto B2624;
      2629: goto B2629;
      2632: goto B2632;
      2638: goto B2638;
      2643: goto B2643;
      2647: goto B2647;
      2653: goto B2653;
      2658: goto B2658;
      2662: goto B2662;
      2668: goto B2668;
      2670: goto B2670;
      2680: goto B2680;
      2686: goto B2686;
      2690: goto B2690;
      2694: goto B2694;
      2697: goto B2697;
      2700: goto B2700;
      2701: goto B2701;
      2705: goto B2705;
      2708: goto B2708;
      2713: goto B2713;
      2719: goto B2719;
      2723: goto B2723;
      2729: goto B2729;
      2733: goto B2733;
      2734: goto B2734;
      2743: goto B2743;
    else D.Trap('invalid continuation') end;
  B2599:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+110;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := Ord(v5 = 2147483520);
    if v6=0 then begin D.Step(2618); goto B2618 end else begin D.Step(2613); goto B2613 end;
  B2613:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2617;
    D.Enter(22,D.Frame^);
    Exit;
  B2617:
    D.ReturnFrame();
    Exit;
  B2618:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2624;
    D.Invoke(D.Target(5),15);
    Exit;
  B2624:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2733); goto B2733 end else begin D.Step(2629); goto B2629 end;
  B2629:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2632:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2638;
    D.Enter(9,D.Frame^);
    Exit;
  B2638:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2643;
    D.Invoke(D.Target(6),6);
    Exit;
  B2643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2647:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2653;
    D.Enter(9,D.Frame^);
    Exit;
  B2653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 2658;
    D.Invoke(D.Target(6),6);
    Exit;
  B2658:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2662:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2668;
    D.Invoke(D.Target(5),15);
    Exit;
  B2668:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2680); goto B2680 end else begin D.Step(2670); goto B2670 end;
  B2670:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2680;
    D.Enter(4,D.Frame^);
    Exit;
  B2680:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2686;
    D.Enter(9,D.Frame^);
    Exit;
  B2686:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2690;
    D.Invoke(D.Target(6),23);
    Exit;
  B2690:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2694:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    D.ResultWord(v2);
    PC := 2697;
    D.Enter(7,D.Frame^);
    Exit;
  B2697:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 2700;
    D.Enter(7,D.Frame^);
    Exit;
  B2700:
    PC := 2701;
    D.Enter(10,D.Frame^);
    Exit;
  B2701:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2705:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2708;
    D.Enter(3,D.Frame^);
    Exit;
  B2708:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2713;
    D.Enter(2,D.Frame^);
    Exit;
  B2713:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2719;
    D.Invoke(D.Target(7),1);
    Exit;
  B2719:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2723;
    D.Enter(2,D.Frame^);
    Exit;
  B2723:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(2);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2729;
    D.Invoke(D.Target(7),1);
    Exit;
  B2729:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2733:
    v1 := D.Argument();
    begin D.Step(2734); goto B2734 end;
  B2734:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2743;
    D.Enter(4,D.Frame^);
    Exit;
  B2743:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine24;
  label B2744, B2767, B2772, B2775, B2781, B2786, B2790, B2796, B2801, B2805, B2811, B2813, B2823, B2829, B2833, B2837, B2843, B2848, B2852, B2855, B2859, B2863, B2868, B2872, B2880, B2883, B2892, B2900, B2909, B2913, B2916, B2921, B2925, B2931, B2937, B2939, B2945, B2951, B2953, B2959, B2965, B2969, B2970, B2979;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      2744: goto B2744;
      2767: goto B2767;
      2772: goto B2772;
      2775: goto B2775;
      2781: goto B2781;
      2786: goto B2786;
      2790: goto B2790;
      2796: goto B2796;
      2801: goto B2801;
      2805: goto B2805;
      2811: goto B2811;
      2813: goto B2813;
      2823: goto B2823;
      2829: goto B2829;
      2833: goto B2833;
      2837: goto B2837;
      2843: goto B2843;
      2848: goto B2848;
      2852: goto B2852;
      2855: goto B2855;
      2859: goto B2859;
      2863: goto B2863;
      2868: goto B2868;
      2872: goto B2872;
      2880: goto B2880;
      2883: goto B2883;
      2892: goto B2892;
      2900: goto B2900;
      2909: goto B2909;
      2913: goto B2913;
      2916: goto B2916;
      2921: goto B2921;
      2925: goto B2925;
      2931: goto B2931;
      2937: goto B2937;
      2939: goto B2939;
      2945: goto B2945;
      2951: goto B2951;
      2953: goto B2953;
      2959: goto B2959;
      2965: goto B2965;
      2969: goto B2969;
      2970: goto B2970;
      2979: goto B2979;
    else D.Trap('invalid continuation') end;
  B2744:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+118;
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+5)];
    v7 := D.Words[D.Check(Int64(v6)+4)];
    D.ResultWord(v7);
    PC := 2767;
    D.Invoke(D.Target(5),15);
    Exit;
  B2767:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(2969); goto B2969 end else begin D.Step(2772); goto B2772 end;
  B2772:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B2775:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2781;
    D.Enter(8,D.Frame^);
    Exit;
  B2781:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2786;
    D.Invoke(D.Target(6),6);
    Exit;
  B2786:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2790:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2796;
    D.Enter(8,D.Frame^);
    Exit;
  B2796:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(1);
    D.ResultWord(v1);
    PC := 2801;
    D.Invoke(D.Target(6),6);
    Exit;
  B2801:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2805:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 2811;
    D.Invoke(D.Target(5),15);
    Exit;
  B2811:
    v1 := D.Argument();
    if v1=0 then begin D.Step(2823); goto B2823 end else begin D.Step(2813); goto B2813 end;
  B2813:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 2823;
    D.Enter(4,D.Frame^);
    Exit;
  B2823:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2829;
    D.Enter(9,D.Frame^);
    Exit;
  B2829:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    PC := 2833;
    D.Invoke(D.Target(6),22);
    Exit;
  B2833:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2837:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 2843;
    D.Enter(8,D.Frame^);
    Exit;
  B2843:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(3);
    D.ResultWord(v1);
    PC := 2848;
    D.Invoke(D.Target(6),6);
    Exit;
  B2848:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2852:
    PC := 2855;
    D.Invoke(D.Target(3),1);
    Exit;
  B2855:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 2859;
    D.Invoke(D.Target(3),1);
    Exit;
  B2859:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 2863;
    D.Invoke(D.Target(3),1);
    Exit;
  B2863:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2868;
    D.Enter(1,D.Frame^);
    Exit;
  B2868:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 2872;
    D.Invoke(D.Target(3),3);
    Exit;
  B2872:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2880;
    D.Invoke(D.Target(6),18);
    Exit;
  B2880:
    PC := 2883;
    D.Invoke(D.Target(6),11);
    Exit;
  B2883:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 2892;
    D.Invoke(D.Target(3),3);
    Exit;
  B2892:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 2900;
    D.Invoke(D.Target(6),18);
    Exit;
  B2900:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 2909;
    D.Invoke(D.Target(3),3);
    Exit;
  B2909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B2913:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 2916;
    D.Enter(3,D.Frame^);
    Exit;
  B2916:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 2921;
    D.Enter(2,D.Frame^);
    Exit;
  B2921:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 2925;
    D.Enter(2,D.Frame^);
    Exit;
  B2925:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2939); goto B2939 end else begin D.Step(2931); goto B2931 end;
  B2931:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2937;
    D.Invoke(D.Target(7),1);
    Exit;
  B2937:
    begin D.Step(2965); goto B2965 end;
  B2939:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(2953); goto B2953 end else begin D.Step(2945); goto B2945 end;
  B2945:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2951;
    D.Invoke(D.Target(7),1);
    Exit;
  B2951:
    begin D.Step(2965); goto B2965 end;
  B2953:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2959;
    D.Invoke(D.Target(7),1);
    Exit;
  B2959:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 2965;
    D.Invoke(D.Target(7),1);
    Exit;
  B2965:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B2969:
    v1 := D.Argument();
    begin D.Step(2970); goto B2970 end;
  B2970:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 2979;
    D.Enter(4,D.Frame^);
    Exit;
  B2979:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine25;
  label B2980, B2997, B3000, B3008, B3010, B3014, B3030, B3035, B3040, B3042, B3047, B3052;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      2980: goto B2980;
      2997: goto B2997;
      3000: goto B3000;
      3008: goto B3008;
      3010: goto B3010;
      3014: goto B3014;
      3030: goto B3030;
      3035: goto B3035;
      3040: goto B3040;
      3042: goto B3042;
      3047: goto B3047;
      3052: goto B3052;
    else D.Trap('invalid continuation') end;
  B2980:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(3010); goto B3010 end else begin D.Step(2997); goto B2997 end;
  B2997:
    PC := 3000;
    D.Invoke(D.Target(6),13);
    Exit;
  B3000:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+126;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3008;
    D.Invoke(D.Target(3),6);
    Exit;
  B3008:
    begin D.Step(3052); goto B3052 end;
  B3010:
    D.ResultWord(2);
    PC := 3014;
    D.Invoke(D.Target(6),1);
    Exit;
  B3014:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3042); goto B3042 end else begin D.Step(3030); goto B3030 end;
  B3030:
    D.ResultWord(247);
    PC := 3035;
    D.Invoke(D.Target(4),1);
    Exit;
  B3035:
    D.ResultWord(225);
    PC := 3040;
    D.Invoke(D.Target(4),1);
    Exit;
  B3040:
    begin D.Step(3052); goto B3052 end;
  B3042:
    D.ResultWord(246);
    PC := 3047;
    D.Invoke(D.Target(4),1);
    Exit;
  B3047:
    D.ResultWord(225);
    PC := 3052;
    D.Invoke(D.Target(4),1);
    Exit;
  B3052:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine26;
  label B3070, B3092, B3097, B3100, B3106, B3112, B3116, B3122, B3138, B3142, B3146, B3152, B3157, B3161, B3164, B3168, B3172, B3177, B3181, B3189, B3192, B3201, B3209, B3218, B3222, B3225, B3230, B3234, B3240, B3246, B3248, B3254, B3260, B3262, B3268, B3274, B3278, B3288;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3070: goto B3070;
      3092: goto B3092;
      3097: goto B3097;
      3100: goto B3100;
      3106: goto B3106;
      3112: goto B3112;
      3116: goto B3116;
      3122: goto B3122;
      3138: goto B3138;
      3142: goto B3142;
      3146: goto B3146;
      3152: goto B3152;
      3157: goto B3157;
      3161: goto B3161;
      3164: goto B3164;
      3168: goto B3168;
      3172: goto B3172;
      3177: goto B3177;
      3181: goto B3181;
      3189: goto B3189;
      3192: goto B3192;
      3201: goto B3201;
      3209: goto B3209;
      3218: goto B3218;
      3222: goto B3222;
      3225: goto B3225;
      3230: goto B3230;
      3234: goto B3234;
      3240: goto B3240;
      3246: goto B3246;
      3248: goto B3248;
      3254: goto B3254;
      3260: goto B3260;
      3262: goto B3262;
      3268: goto B3268;
      3274: goto B3274;
      3278: goto B3278;
      3288: goto B3288;
    else D.Trap('invalid continuation') end;
  B3070:
    D.Reserve(8);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+128;
    D.Words[D.Check(D.Frame^+11)] := v3;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 3092;
    D.Invoke(D.Target(5),15);
    Exit;
  B3092:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3278); goto B3278 end else begin D.Step(3097); goto B3097 end;
  B3097:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3100:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3106;
    D.Enter(8,D.Frame^);
    Exit;
  B3106:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3112;
    D.Invoke(D.Target(6),25);
    Exit;
  B3112:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3116:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3122;
    D.Enter(8,D.Frame^);
    Exit;
  B3122:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3138;
    D.Invoke(D.Target(6),18);
    Exit;
  B3138:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3142;
    D.Enter(25,D.Frame^);
    Exit;
  B3142:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3146:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3152;
    D.Enter(8,D.Frame^);
    Exit;
  B3152:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(5);
    D.ResultWord(v1);
    PC := 3157;
    D.Invoke(D.Target(6),6);
    Exit;
  B3157:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3161:
    PC := 3164;
    D.Invoke(D.Target(3),1);
    Exit;
  B3164:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 3168;
    D.Invoke(D.Target(3),1);
    Exit;
  B3168:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    PC := 3172;
    D.Invoke(D.Target(3),1);
    Exit;
  B3172:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3177;
    D.Enter(1,D.Frame^);
    Exit;
  B3177:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 3181;
    D.Invoke(D.Target(3),3);
    Exit;
  B3181:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3189;
    D.Invoke(D.Target(6),18);
    Exit;
  B3189:
    PC := 3192;
    D.Invoke(D.Target(6),11);
    Exit;
  B3192:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 3201;
    D.Invoke(D.Target(3),3);
    Exit;
  B3201:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 3209;
    D.Invoke(D.Target(6),18);
    Exit;
  B3209:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 3218;
    D.Invoke(D.Target(3),3);
    Exit;
  B3218:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3222:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3225;
    D.Enter(3,D.Frame^);
    Exit;
  B3225:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3230;
    D.Enter(2,D.Frame^);
    Exit;
  B3230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+10)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3234;
    D.Enter(2,D.Frame^);
    Exit;
  B3234:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3248); goto B3248 end else begin D.Step(3240); goto B3240 end;
  B3240:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3246;
    D.Invoke(D.Target(7),1);
    Exit;
  B3246:
    begin D.Step(3274); goto B3274 end;
  B3248:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2 = 1);
    if v3=0 then begin D.Step(3262); goto B3262 end else begin D.Step(3254); goto B3254 end;
  B3254:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3260;
    D.Invoke(D.Target(7),1);
    Exit;
  B3260:
    begin D.Step(3274); goto B3274 end;
  B3262:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3268;
    D.Invoke(D.Target(7),1);
    Exit;
  B3268:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+9)];
    D.ResultWord(3);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3274;
    D.Invoke(D.Target(7),1);
    Exit;
  B3274:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3278:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3288;
    D.Enter(4,D.Frame^);
    Exit;
  B3288:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine27;
  label B3289, B3306, B3309, B3317, B3319, B3323, B3339, B3344, B3360, B3365, B3370, B3375, B3377, B3382, B3387, B3392;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3289: goto B3289;
      3306: goto B3306;
      3309: goto B3309;
      3317: goto B3317;
      3319: goto B3319;
      3323: goto B3323;
      3339: goto B3339;
      3344: goto B3344;
      3360: goto B3360;
      3365: goto B3365;
      3370: goto B3370;
      3375: goto B3375;
      3377: goto B3377;
      3382: goto B3382;
      3387: goto B3387;
      3392: goto B3392;
    else D.Trap('invalid continuation') end;
  B3289:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(3319); goto B3319 end else begin D.Step(3306); goto B3306 end;
  B3306:
    PC := 3309;
    D.Invoke(D.Target(6),13);
    Exit;
  B3309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+133;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3317;
    D.Invoke(D.Target(3),6);
    Exit;
  B3317:
    begin D.Step(3392); goto B3392 end;
  B3319:
    D.ResultWord(2);
    PC := 3323;
    D.Invoke(D.Target(6),1);
    Exit;
  B3323:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3344); goto B3344 end else begin D.Step(3339); goto B3339 end;
  B3339:
    D.ResultWord(145);
    PC := 3344;
    D.Invoke(D.Target(4),1);
    Exit;
  B3344:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3377); goto B3377 end else begin D.Step(3360); goto B3360 end;
  B3360:
    D.ResultWord(153);
    PC := 3365;
    D.Invoke(D.Target(4),1);
    Exit;
  B3365:
    D.ResultWord(247);
    PC := 3370;
    D.Invoke(D.Target(4),1);
    Exit;
  B3370:
    D.ResultWord(249);
    PC := 3375;
    D.Invoke(D.Target(4),1);
    Exit;
  B3375:
    begin D.Step(3392); goto B3392 end;
  B3377:
    D.ResultWord(152);
    PC := 3382;
    D.Invoke(D.Target(4),1);
    Exit;
  B3382:
    D.ResultWord(246);
    PC := 3387;
    D.Invoke(D.Target(4),1);
    Exit;
  B3387:
    D.ResultWord(249);
    PC := 3392;
    D.Invoke(D.Target(4),1);
    Exit;
  B3392:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine28;
  label B3410, B3427, B3430, B3438, B3440, B3444, B3460, B3465, B3481, B3486, B3490, B3495, B3500, B3502, B3507, B3511, B3516, B3521;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3410: goto B3410;
      3427: goto B3427;
      3430: goto B3430;
      3438: goto B3438;
      3440: goto B3440;
      3444: goto B3444;
      3460: goto B3460;
      3465: goto B3465;
      3481: goto B3481;
      3486: goto B3486;
      3490: goto B3490;
      3495: goto B3495;
      3500: goto B3500;
      3502: goto B3502;
      3507: goto B3507;
      3511: goto B3511;
      3516: goto B3516;
      3521: goto B3521;
    else D.Trap('invalid continuation') end;
  B3410:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(3440); goto B3440 end else begin D.Step(3427); goto B3427 end;
  B3427:
    PC := 3430;
    D.Invoke(D.Target(6),13);
    Exit;
  B3430:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+135;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3438;
    D.Invoke(D.Target(3),6);
    Exit;
  B3438:
    begin D.Step(3521); goto B3521 end;
  B3440:
    D.ResultWord(2);
    PC := 3444;
    D.Invoke(D.Target(6),1);
    Exit;
  B3444:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3465); goto B3465 end else begin D.Step(3460); goto B3460 end;
  B3460:
    D.ResultWord(145);
    PC := 3465;
    D.Invoke(D.Target(4),1);
    Exit;
  B3465:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3502); goto B3502 end else begin D.Step(3481); goto B3481 end;
  B3481:
    D.ResultWord(186);
    PC := 3486;
    D.Invoke(D.Target(4),1);
    Exit;
  B3486:
    D.ResultWord(0);
    PC := 3490;
    D.Invoke(D.Target(4),2);
    Exit;
  B3490:
    D.ResultWord(247);
    PC := 3495;
    D.Invoke(D.Target(4),1);
    Exit;
  B3495:
    D.ResultWord(241);
    PC := 3500;
    D.Invoke(D.Target(4),1);
    Exit;
  B3500:
    begin D.Step(3521); goto B3521 end;
  B3502:
    D.ResultWord(180);
    PC := 3507;
    D.Invoke(D.Target(4),1);
    Exit;
  B3507:
    D.ResultWord(0);
    PC := 3511;
    D.Invoke(D.Target(4),1);
    Exit;
  B3511:
    D.ResultWord(246);
    PC := 3516;
    D.Invoke(D.Target(4),1);
    Exit;
  B3516:
    D.ResultWord(241);
    PC := 3521;
    D.Invoke(D.Target(4),1);
    Exit;
  B3521:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine29;
  label B3539, B3552, B3557, B3560, B3566, B3582, B3586, B3590, B3596, B3612, B3616, B3620, B3626, B3631, B3635, B3638, B3643, B3649, B3653, B3659, B3663, B3664, B3673;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3539: goto B3539;
      3552: goto B3552;
      3557: goto B3557;
      3560: goto B3560;
      3566: goto B3566;
      3582: goto B3582;
      3586: goto B3586;
      3590: goto B3590;
      3596: goto B3596;
      3612: goto B3612;
      3616: goto B3616;
      3620: goto B3620;
      3626: goto B3626;
      3631: goto B3631;
      3635: goto B3635;
      3638: goto B3638;
      3643: goto B3643;
      3649: goto B3649;
      3653: goto B3653;
      3659: goto B3659;
      3663: goto B3663;
      3664: goto B3664;
      3673: goto B3673;
    else D.Trap('invalid continuation') end;
  B3539:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+137;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 3552;
    D.Invoke(D.Target(5),15);
    Exit;
  B3552:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3663); goto B3663 end else begin D.Step(3557); goto B3557 end;
  B3557:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3560:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3566;
    D.Enter(9,D.Frame^);
    Exit;
  B3566:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3582;
    D.Invoke(D.Target(6),18);
    Exit;
  B3582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3586;
    D.Enter(27,D.Frame^);
    Exit;
  B3586:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3590:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3596;
    D.Enter(9,D.Frame^);
    Exit;
  B3596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3612;
    D.Invoke(D.Target(6),18);
    Exit;
  B3612:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3616;
    D.Enter(28,D.Frame^);
    Exit;
  B3616:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3620:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3626;
    D.Enter(8,D.Frame^);
    Exit;
  B3626:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(4);
    D.ResultWord(v1);
    PC := 3631;
    D.Invoke(D.Target(6),6);
    Exit;
  B3631:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3635:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 3638;
    D.Enter(3,D.Frame^);
    Exit;
  B3638:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 3643;
    D.Enter(2,D.Frame^);
    Exit;
  B3643:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3649;
    D.Invoke(D.Target(7),1);
    Exit;
  B3649:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3653;
    D.Enter(2,D.Frame^);
    Exit;
  B3653:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(4);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 3659;
    D.Invoke(D.Target(7),1);
    Exit;
  B3659:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B3663:
    v1 := D.Argument();
    begin D.Step(3664); goto B3664 end;
  B3664:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 3673;
    D.Enter(4,D.Frame^);
    Exit;
  B3673:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine30;
  label B3674, B3687, B3692, B3695, B3701, B3707, B3711, B3717, B3733, B3737, B3741, B3751;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      3674: goto B3674;
      3687: goto B3687;
      3692: goto B3692;
      3695: goto B3695;
      3701: goto B3701;
      3707: goto B3707;
      3711: goto B3711;
      3717: goto B3717;
      3733: goto B3733;
      3737: goto B3737;
      3741: goto B3741;
      3751: goto B3751;
    else D.Trap('invalid continuation') end;
  B3674:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+142;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 3687;
    D.Invoke(D.Target(5),15);
    Exit;
  B3687:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(3741); goto B3741 end else begin D.Step(3692); goto B3692 end;
  B3692:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B3695:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3701;
    D.Enter(9,D.Frame^);
    Exit;
  B3701:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3707;
    D.Invoke(D.Target(6),26);
    Exit;
  B3707:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3711:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 3717;
    D.Enter(9,D.Frame^);
    Exit;
  B3717:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3733;
    D.Invoke(D.Target(6),18);
    Exit;
  B3733:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 3737;
    D.Enter(28,D.Frame^);
    Exit;
  B3737:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3741:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 3751;
    D.Enter(4,D.Frame^);
    Exit;
  B3751:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine31;
  label B3752, B3769, B3772, B3780, B3782, B3786, B3802, B3807, B3823, B3828, B3833, B3838, B3843, B3848, B3850, B3855, B3860, B3865, B3870, B3875;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      3752: goto B3752;
      3769: goto B3769;
      3772: goto B3772;
      3780: goto B3780;
      3782: goto B3782;
      3786: goto B3786;
      3802: goto B3802;
      3807: goto B3807;
      3823: goto B3823;
      3828: goto B3828;
      3833: goto B3833;
      3838: goto B3838;
      3843: goto B3843;
      3848: goto B3848;
      3850: goto B3850;
      3855: goto B3855;
      3860: goto B3860;
      3865: goto B3865;
      3870: goto B3870;
      3875: goto B3875;
    else D.Trap('invalid continuation') end;
  B3752:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(3782); goto B3782 end else begin D.Step(3769); goto B3769 end;
  B3769:
    PC := 3772;
    D.Invoke(D.Target(6),13);
    Exit;
  B3772:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+144;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 3780;
    D.Invoke(D.Target(3),6);
    Exit;
  B3780:
    begin D.Step(3875); goto B3875 end;
  B3782:
    D.ResultWord(2);
    PC := 3786;
    D.Invoke(D.Target(6),1);
    Exit;
  B3786:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(3807); goto B3807 end else begin D.Step(3802); goto B3802 end;
  B3802:
    D.ResultWord(145);
    PC := 3807;
    D.Invoke(D.Target(4),1);
    Exit;
  B3807:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(3850); goto B3850 end else begin D.Step(3823); goto B3823 end;
  B3823:
    D.ResultWord(153);
    PC := 3828;
    D.Invoke(D.Target(4),1);
    Exit;
  B3828:
    D.ResultWord(247);
    PC := 3833;
    D.Invoke(D.Target(4),1);
    Exit;
  B3833:
    D.ResultWord(249);
    PC := 3838;
    D.Invoke(D.Target(4),1);
    Exit;
  B3838:
    D.ResultWord(139);
    PC := 3843;
    D.Invoke(D.Target(4),1);
    Exit;
  B3843:
    D.ResultWord(194);
    PC := 3848;
    D.Invoke(D.Target(4),1);
    Exit;
  B3848:
    begin D.Step(3875); goto B3875 end;
  B3850:
    D.ResultWord(152);
    PC := 3855;
    D.Invoke(D.Target(4),1);
    Exit;
  B3855:
    D.ResultWord(246);
    PC := 3860;
    D.Invoke(D.Target(4),1);
    Exit;
  B3860:
    D.ResultWord(249);
    PC := 3865;
    D.Invoke(D.Target(4),1);
    Exit;
  B3865:
    D.ResultWord(138);
    PC := 3870;
    D.Invoke(D.Target(4),1);
    Exit;
  B3870:
    D.ResultWord(196);
    PC := 3875;
    D.Invoke(D.Target(4),1);
    Exit;
  B3875:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine32;
  label B3893, B3909, B3914, B3916, B3920, B3931, B3964, B3968, B3971, B3987, B4006, B4009, B4017, B4019, B4027, B4029, B4037, B4039, B4040, B4043;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12: LongInt;
  begin
    case PC of
      3893: goto B3893;
      3909: goto B3909;
      3914: goto B3914;
      3916: goto B3916;
      3920: goto B3920;
      3931: goto B3931;
      3964: goto B3964;
      3968: goto B3968;
      3971: goto B3971;
      3987: goto B3987;
      4006: goto B4006;
      4009: goto B4009;
      4017: goto B4017;
      4019: goto B4019;
      4027: goto B4027;
      4029: goto B4029;
      4037: goto B4037;
      4039: goto B4039;
      4040: goto B4040;
      4043: goto B4043;
    else D.Trap('invalid continuation') end;
  B3893:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+154;
    D.Words[D.Check(D.Frame^+7)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    v5 := D.Words[D.Check(Int64(v4)+0)];
    v6 := Ord((Cardinal(v5)<32) and Odd(Cardinal(776) shr (v5 and 31)));
    if v6=0 then begin D.Step(3968); goto B3968 end else begin D.Step(3909); goto B3909 end;
  B3909:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Check(D.Frame^+6);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 3914;
    D.Enter(5,D.Frame^);
    Exit;
  B3914:
    v1 := D.Argument();
    if v1=0 then begin D.Step(3968); goto B3968 end else begin D.Step(3916); goto B3916 end;
  B3916:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(3931); goto B3931 end else begin D.Step(3920); goto B3920 end;
  B3920:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v2)+1)] := 0;
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v3)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B3931:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>31) then D.Trap('range');
    D.Store(v3);
    v4 := LongInt(Int64(v3) - (0));
    v5 := Ord(v4 >= 0);
    v6 := LongInt(RorDWord(Cardinal(v5),1 and 31));
    v7 := SarLongInt(v6,v4 and 31);
    v8 := D.Take();
    v9 := LongInt(Int64(31) - (v8));
    v10 := LongInt(RorDWord(Cardinal(v7),v9 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v10;
    v11 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v11)+0)] := 3;
    v12 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(5);
    D.ResultWord(v12);
    PC := 3964;
    D.Invoke(D.Target(6),6);
    Exit;
  B3964:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B3968:
    PC := 3971;
    D.Invoke(D.Target(6),13);
    Exit;
  B3971:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 3987;
    D.Invoke(D.Target(6),24);
    Exit;
  B3987:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := LongInt(Int64(v4) - (1));
    v6 := Ord((v5>=0) and (v5<=3));
    D.ResultWord(v5);
    if v6=0 then begin D.Step(4039); goto B4039 end else begin D.Step(4006); goto B4006 end;
  B4006:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4009:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+146;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 4017;
    D.Invoke(D.Target(3),6);
    Exit;
  B4017:
    begin D.Step(4043); goto B4043 end;
  B4019:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+149;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(10);
    PC := 4027;
    D.Invoke(D.Target(3),6);
    Exit;
  B4027:
    begin D.Step(4043); goto B4043 end;
  B4029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+152;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 4037;
    D.Invoke(D.Target(3),6);
    Exit;
  B4037:
    begin D.Step(4043); goto B4043 end;
  B4039:
    v1 := D.Argument();
    begin D.Step(4040); goto B4040 end;
  B4040:
    D.Trap('TRAP 69');
    Exit;
  B4043:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    D.Words[D.Check(Int64(v1)+(v3))] := 1;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine33;
  label B4060, B4077, B4080, B4088, B4090, B4094, B4110, B4115, B4131, B4136, B4140, B4145, B4150, B4155, B4160, B4162, B4167, B4171, B4176, B4181, B4186, B4191;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4060: goto B4060;
      4077: goto B4077;
      4080: goto B4080;
      4088: goto B4088;
      4090: goto B4090;
      4094: goto B4094;
      4110: goto B4110;
      4115: goto B4115;
      4131: goto B4131;
      4136: goto B4136;
      4140: goto B4140;
      4145: goto B4145;
      4150: goto B4150;
      4155: goto B4155;
      4160: goto B4160;
      4162: goto B4162;
      4167: goto B4167;
      4171: goto B4171;
      4176: goto B4176;
      4181: goto B4181;
      4186: goto B4186;
      4191: goto B4191;
    else D.Trap('invalid continuation') end;
  B4060:
    v1 := D.Argument();
    D.Store(v1);
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    v6 := Ord(v5 = 4);
    if v6=0 then begin D.Step(4090); goto B4090 end else begin D.Step(4077); goto B4077 end;
  B4077:
    PC := 4080;
    D.Invoke(D.Target(6),13);
    Exit;
  B4080:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Pool()+158;
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(7);
    PC := 4088;
    D.Invoke(D.Target(3),6);
    Exit;
  B4088:
    begin D.Step(4191); goto B4191 end;
  B4090:
    D.ResultWord(2);
    PC := 4094;
    D.Invoke(D.Target(6),1);
    Exit;
  B4094:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(4115); goto B4115 end else begin D.Step(4110); goto B4110 end;
  B4110:
    D.ResultWord(145);
    PC := 4115;
    D.Invoke(D.Target(4),1);
    Exit;
  B4115:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 2);
    if v5=0 then begin D.Step(4162); goto B4162 end else begin D.Step(4131); goto B4131 end;
  B4131:
    D.ResultWord(186);
    PC := 4136;
    D.Invoke(D.Target(4),1);
    Exit;
  B4136:
    D.ResultWord(0);
    PC := 4140;
    D.Invoke(D.Target(4),2);
    Exit;
  B4140:
    D.ResultWord(247);
    PC := 4145;
    D.Invoke(D.Target(4),1);
    Exit;
  B4145:
    D.ResultWord(241);
    PC := 4150;
    D.Invoke(D.Target(4),1);
    Exit;
  B4150:
    D.ResultWord(139);
    PC := 4155;
    D.Invoke(D.Target(4),1);
    Exit;
  B4155:
    D.ResultWord(194);
    PC := 4160;
    D.Invoke(D.Target(4),1);
    Exit;
  B4160:
    begin D.Step(4191); goto B4191 end;
  B4162:
    D.ResultWord(180);
    PC := 4167;
    D.Invoke(D.Target(4),1);
    Exit;
  B4167:
    D.ResultWord(0);
    PC := 4171;
    D.Invoke(D.Target(4),1);
    Exit;
  B4171:
    D.ResultWord(246);
    PC := 4176;
    D.Invoke(D.Target(4),1);
    Exit;
  B4176:
    D.ResultWord(241);
    PC := 4181;
    D.Invoke(D.Target(4),1);
    Exit;
  B4181:
    D.ResultWord(138);
    PC := 4186;
    D.Invoke(D.Target(4),1);
    Exit;
  B4186:
    D.ResultWord(196);
    PC := 4191;
    D.Invoke(D.Target(4),1);
    Exit;
  B4191:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine34;
  label B4209, B4222, B4227, B4230, B4236, B4252, B4256, B4260, B4266, B4282, B4286, B4290, B4300;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4209: goto B4209;
      4222: goto B4222;
      4227: goto B4227;
      4230: goto B4230;
      4236: goto B4236;
      4252: goto B4252;
      4256: goto B4256;
      4260: goto B4260;
      4266: goto B4266;
      4282: goto B4282;
      4286: goto B4286;
      4290: goto B4290;
      4300: goto B4300;
    else D.Trap('invalid continuation') end;
  B4209:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+160;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 4222;
    D.Invoke(D.Target(5),15);
    Exit;
  B4222:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4290); goto B4290 end else begin D.Step(4227); goto B4227 end;
  B4227:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4230:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4236;
    D.Enter(9,D.Frame^);
    Exit;
  B4236:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4252;
    D.Invoke(D.Target(6),18);
    Exit;
  B4252:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4256;
    D.Enter(31,D.Frame^);
    Exit;
  B4256:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4260:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4266;
    D.Enter(9,D.Frame^);
    Exit;
  B4266:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4282;
    D.Invoke(D.Target(6),18);
    Exit;
  B4282:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4286;
    D.Enter(33,D.Frame^);
    Exit;
  B4286:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4290:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4300;
    D.Enter(4,D.Frame^);
    Exit;
  B4300:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine35;
  label B4301, B4314, B4319, B4322, B4328, B4333, B4334, B4340, B4356, B4360, B4364, B4374;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      4301: goto B4301;
      4314: goto B4314;
      4319: goto B4319;
      4322: goto B4322;
      4328: goto B4328;
      4333: goto B4333;
      4334: goto B4334;
      4340: goto B4340;
      4356: goto B4356;
      4360: goto B4360;
      4364: goto B4364;
      4374: goto B4374;
    else D.Trap('invalid continuation') end;
  B4301:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+162;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 4314;
    D.Invoke(D.Target(5),15);
    Exit;
  B4314:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=1));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(4364); goto B4364 end else begin D.Step(4319); goto B4319 end;
  B4319:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B4322:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4328;
    D.Enter(9,D.Frame^);
    Exit;
  B4328:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4333;
    D.Enter(32,D.Frame^);
    Exit;
  B4333:
    D.ReturnFrame();
    Exit;
  B4334:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+5)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4340;
    D.Enter(9,D.Frame^);
    Exit;
  B4340:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.ExternalWord(D.Target(6),6);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    v5 := D.Words[D.Check(Int64(v2)+(v4))];
    D.ResultWord(v1);
    D.ResultWord(v5);
    PC := 4356;
    D.Invoke(D.Target(6),18);
    Exit;
  B4356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.ResultWord(v2);
    PC := 4360;
    D.Enter(33,D.Frame^);
    Exit;
  B4360:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B4364:
    v1 := D.Argument();
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Pool()+7;
    v4 := -(1);
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v4);
    PC := 4374;
    D.Enter(4,D.Frame^);
    Exit;
  B4374:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine36;
  label B4375, B4386, B4394, B4404, B4409, B4421;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      4375: goto B4375;
      4386: goto B4386;
      4394: goto B4394;
      4404: goto B4404;
      4409: goto B4409;
      4421: goto B4421;
    else D.Trap('invalid continuation') end;
  B4375:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    v6 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v5);
    D.ResultWord(v6);
    PC := 4386;
    D.Invoke(D.Target(8),9);
    Exit;
  B4386:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(4404); goto B4404 end else begin D.Step(4394); goto B4394 end;
  B4394:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Cardinal(v2) shl (3 and 31));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v4)+0)] := 3;
    D.ReturnFrame();
    Exit;
  B4404:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(4);
    PC := 4409;
    D.Invoke(D.Target(6),18);
    Exit;
  B4409:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := 8;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := D.Words[D.Global(4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4421;
    D.Invoke(D.Target(6),25);
    Exit;
  B4421:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine37;
  label B4422, B4436, B4443, B4449, B4458, B4463, B4474, B4480, B4483, B4493, B4494, B4500, B4506, B4513, B4519, B4529, B4530, B4535, B4550, B4557, B4567;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4422: goto B4422;
      4436: goto B4436;
      4443: goto B4443;
      4449: goto B4449;
      4458: goto B4458;
      4463: goto B4463;
      4474: goto B4474;
      4480: goto B4480;
      4483: goto B4483;
      4493: goto B4493;
      4494: goto B4494;
      4500: goto B4500;
      4506: goto B4506;
      4513: goto B4513;
      4519: goto B4519;
      4529: goto B4529;
      4530: goto B4530;
      4535: goto B4535;
      4550: goto B4550;
      4557: goto B4557;
      4567: goto B4567;
    else D.Trap('invalid continuation') end;
  B4422:
    D.Reserve(6);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4436;
    D.Enter(2,D.Frame^);
    Exit;
  B4436:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4443;
    D.Invoke(D.Target(8),9);
    Exit;
  B4443:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 4449;
    D.Invoke(D.Target(5),15);
    Exit;
  B4449:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4458;
    D.Invoke(D.Target(8),9);
    Exit;
  B4458:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4463;
    D.Invoke(D.Target(5),15);
    Exit;
  B4463:
    v1 := D.Argument();
    if (v1<0) or (v1>7) then D.Trap('range');
    D.Words[D.Check(D.Frame^+9)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+0)];
    v4 := Ord((Cardinal(v3)<32) and Odd(Cardinal(776) shr (v3 and 31)));
    if v4=0 then begin D.ResultWord(0); begin D.Step(4480); goto B4480 end end else begin D.Step(4474); goto B4474 end;
  B4474:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(4480); goto B4480 end;
  B4480:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4494); goto B4494 end else begin D.Step(4483); goto B4483 end;
  B4483:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+164;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4493;
    D.Enter(4,D.Frame^);
    Exit;
  B4493:
    D.ReturnFrame();
    Exit;
  B4494:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(143) shr (v1 and 31)));
    if v2=0 then begin D.Step(4550); goto B4550 end else begin D.Step(4500); goto B4500 end;
  B4500:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := Ord((Cardinal(v1)<32) and Odd(Cardinal(143) shr (v1 and 31)));
    if v2=0 then begin D.Step(4550); goto B4550 end else begin D.Step(4506); goto B4506 end;
  B4506:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 < v4);
    if v5=0 then begin D.Step(4530); goto B4530 end else begin D.Step(4513); goto B4513 end;
  B4513:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    D.ResultWord(v1);
    D.ResultWord(v3);
    PC := 4519;
    D.Invoke(D.Target(6),18);
    Exit;
  B4519:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+1)];
    v4 := D.Words[D.Check(D.Frame^+8)];
    v5 := Ord(v4=0);
    D.ResultWord(v3);
    D.ResultWord(v5);
    PC := 4529;
    D.Invoke(D.Target(6),17);
    Exit;
  B4529:
    D.ReturnFrame();
    Exit;
  B4530:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord(v2=0);
    if v3=0 then begin D.Step(4567); goto B4567 end else begin D.Step(4535); goto B4535 end;
  B4535:
    v1 := D.ExternalWord(D.Target(6),6);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(D.Frame^+7)];
    v5 := D.Words[D.Check(Int64(v4)+1)];
    D.Words[D.Check(Int64(v1)+(v3))] := v5;
    D.ReturnFrame();
    Exit;
  B4550:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(4567); goto B4567 end else begin D.Step(4557); goto B4557 end;
  B4557:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+170;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4567;
    D.Enter(4,D.Frame^);
    Exit;
  B4567:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine38;
  label B4568, B4582, B4589, B4595, B4603, B4609, B4612, B4622, B4623, B4630, B4640;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4568: goto B4568;
      4582: goto B4582;
      4589: goto B4589;
      4595: goto B4595;
      4603: goto B4603;
      4609: goto B4609;
      4612: goto B4612;
      4622: goto B4622;
      4623: goto B4623;
      4630: goto B4630;
      4640: goto B4640;
    else D.Trap('invalid continuation') end;
  B4568:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Reserve(4);
    D.Words[D.Check(D.Frame^+7)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4582;
    D.Enter(2,D.Frame^);
    Exit;
  B4582:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4589;
    D.Invoke(D.Target(8),9);
    Exit;
  B4589:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 4595;
    D.Invoke(D.Target(8),9);
    Exit;
  B4595:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.ResultWord(0); begin D.Step(4609); goto B4609 end end else begin D.Step(4603); goto B4603 end;
  B4603:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    D.ResultWord(v3);
    begin D.Step(4609); goto B4609 end;
  B4609:
    v1 := D.Argument();
    v2 := Ord(v1=0);
    if v2=0 then begin D.Step(4623); goto B4623 end else begin D.Step(4612); goto B4612 end;
  B4612:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+176;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4622;
    D.Enter(4,D.Frame^);
    Exit;
  B4622:
    D.ReturnFrame();
    Exit;
  B4623:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := D.Words[D.Check(Int64(v3)+1)];
    v5 := Ord(v2 <> v4);
    if v5=0 then begin D.Step(4640); goto B4640 end else begin D.Step(4630); goto B4630 end;
  B4630:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+182;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(23);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 4640;
    D.Enter(4,D.Frame^);
    Exit;
  B4640:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine39;
  label B4641, B4649, B4668, B4677, B4680, B4685, B4688, B4692, B4697, B4699, B4704, B4712, B4721, B4726, B4729, B4733, B4738, B4740, B4745, B4749, B4751, B4756, B4760, B4765, B4767, B4772, B4780, B4787, B4791, B4796, B4798, B4803, B4807, B4828, B4832;
  var v1, v2, v3, v4, v5, v6, v7, v8, v9: LongInt;
  begin
    case PC of
      4641: goto B4641;
      4649: goto B4649;
      4668: goto B4668;
      4677: goto B4677;
      4680: goto B4680;
      4685: goto B4685;
      4688: goto B4688;
      4692: goto B4692;
      4697: goto B4697;
      4699: goto B4699;
      4704: goto B4704;
      4712: goto B4712;
      4721: goto B4721;
      4726: goto B4726;
      4729: goto B4729;
      4733: goto B4733;
      4738: goto B4738;
      4740: goto B4740;
      4745: goto B4745;
      4749: goto B4749;
      4751: goto B4751;
      4756: goto B4756;
      4760: goto B4760;
      4765: goto B4765;
      4767: goto B4767;
      4772: goto B4772;
      4780: goto B4780;
      4787: goto B4787;
      4791: goto B4791;
      4796: goto B4796;
      4798: goto B4798;
      4803: goto B4803;
      4807: goto B4807;
      4828: goto B4828;
      4832: goto B4832;
    else D.Trap('invalid continuation') end;
  B4641:
    D.Reserve(4);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4649;
    D.Enter(2,D.Frame^);
    Exit;
  B4649:
    v1 := D.ExternalWord(D.Target(5),19);
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    v5 := D.ExternalWord(D.Target(5),20);
    if (v4<0) or (v4>v5) then D.Trap('range');
    v6 := D.Check(Int64(v1)+Int64(v4)*10);
    D.Words[D.Check(D.Frame^+7)] := v6;
    v7 := D.Words[D.Check(D.Frame^+4)];
    v8 := D.Words[D.Check(D.Frame^+7)];
    v9 := D.Words[D.Check(Int64(v8)+9)];
    D.ResultWord(v7);
    D.ResultWord(v9);
    PC := 4668;
    D.Invoke(D.Target(6),18);
    Exit;
  B4668:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+9)];
    v4 := Ord(v3 = 4);
    if v4=0 then begin D.Step(4751); goto B4751 end else begin D.Step(4677); goto B4677 end;
  B4677:
    PC := 4680;
    D.Invoke(D.Target(6),12);
    Exit;
  B4680:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4685;
    D.Invoke(D.Target(6),6);
    Exit;
  B4685:
    PC := 4688;
    D.Invoke(D.Target(6),11);
    Exit;
  B4688:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4699); goto B4699 end else begin D.Step(4692); goto B4692 end;
  B4692:
    D.ResultWord(124);
    PC := 4697;
    D.Invoke(D.Target(4),1);
    Exit;
  B4697:
    begin D.Step(4704); goto B4704 end;
  B4699:
    D.ResultWord(114);
    PC := 4704;
    D.Invoke(D.Target(4),1);
    Exit;
  B4704:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 4712;
    D.Invoke(D.Target(4),1);
    Exit;
  B4712:
    v1 := D.Words[D.Global(4)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := LongInt(Int64(v3) + (1));
    D.Words[D.Check(Int64(v1)+1)] := v4;
    PC := 4721;
    D.Invoke(D.Target(6),12);
    Exit;
  B4721:
    v1 := D.Words[D.Global(4)];
    D.ResultWord(2);
    D.ResultWord(v1);
    PC := 4726;
    D.Invoke(D.Target(6),6);
    Exit;
  B4726:
    PC := 4729;
    D.Invoke(D.Target(6),11);
    Exit;
  B4729:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4740); goto B4740 end else begin D.Step(4733); goto B4733 end;
  B4733:
    D.ResultWord(124);
    PC := 4738;
    D.Invoke(D.Target(4),1);
    Exit;
  B4738:
    begin D.Step(4745); goto B4745 end;
  B4740:
    D.ResultWord(114);
    PC := 4745;
    D.Invoke(D.Target(4),1);
    Exit;
  B4745:
    D.ResultWord(2);
    PC := 4749;
    D.Invoke(D.Target(4),1);
    Exit;
  B4749:
    begin D.Step(4807); goto B4807 end;
  B4751:
    v1 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(6);
    D.ResultWord(v1);
    PC := 4756;
    D.Invoke(D.Target(6),6);
    Exit;
  B4756:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4767); goto B4767 end else begin D.Step(4760); goto B4760 end;
  B4760:
    D.ResultWord(124);
    PC := 4765;
    D.Invoke(D.Target(4),1);
    Exit;
  B4765:
    begin D.Step(4772); goto B4772 end;
  B4767:
    D.ResultWord(114);
    PC := 4772;
    D.Invoke(D.Target(4),1);
    Exit;
  B4772:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    D.ResultWord(0);
    PC := 4780;
    D.Invoke(D.Target(4),1);
    Exit;
  B4780:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(v1) + (4));
    D.ResultWord(6);
    D.ResultWord(v2);
    PC := 4787;
    D.Invoke(D.Target(6),6);
    Exit;
  B4787:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := D.Words[D.Check(Int64(v1)+8)];
    if v2=0 then begin D.Step(4798); goto B4798 end else begin D.Step(4791); goto B4791 end;
  B4791:
    D.ResultWord(126);
    PC := 4796;
    D.Invoke(D.Target(4),1);
    Exit;
  B4796:
    begin D.Step(4803); goto B4803 end;
  B4798:
    D.ResultWord(118);
    PC := 4803;
    D.Invoke(D.Target(4),1);
    Exit;
  B4803:
    D.ResultWord(2);
    PC := 4807;
    D.Invoke(D.Target(4),1);
    Exit;
  B4807:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.ExternalWord(D.Target(4),3);
    if (v2<0) or (v2>v3) then D.Trap('range');
    v4 := D.ExternalWord(D.Target(4),4);
    v5 := D.Words[D.Check(D.Frame^+6)];
    v6 := LongInt(Int64(v4) - (v5));
    v7 := LongInt(Int64(v6) - (1));
    D.Bytes[D.ByteIndex(v1,v2)] := Byte(v7);
    D.ResultWord(205);
    PC := 4828;
    D.Invoke(D.Target(4),1);
    Exit;
  B4828:
    D.ResultWord(4);
    PC := 4832;
    D.Invoke(D.Target(4),1);
    Exit;
  B4832:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine40;
  label B4833, B4841, B4846, B4849, B4857, B4862, B4866, B4873, B4881;
  var v1, v2, v3, v4, v5, v6, v7, v8: LongInt;
  begin
    case PC of
      4833: goto B4833;
      4841: goto B4841;
      4846: goto B4846;
      4849: goto B4849;
      4857: goto B4857;
      4862: goto B4862;
      4866: goto B4866;
      4873: goto B4873;
      4881: goto B4881;
    else D.Trap('invalid continuation') end;
  B4833:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 4841;
    D.Enter(2,D.Frame^);
    Exit;
  B4841:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 4846;
    D.Invoke(D.Target(6),18);
    Exit;
  B4846:
    PC := 4849;
    D.Invoke(D.Target(6),15);
    Exit;
  B4849:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4857;
    D.Invoke(D.Target(6),18);
    Exit;
  B4857:
    D.ResultWord(116);
    PC := 4862;
    D.Invoke(D.Target(4),1);
    Exit;
  B4862:
    D.ResultWord(0);
    PC := 4866;
    D.Invoke(D.Target(4),1);
    Exit;
  B4866:
    v1 := D.ExternalWord(D.Target(4),4);
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 4873;
    D.Invoke(D.Target(6),11);
    Exit;
  B4873:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4881;
    D.Invoke(D.Target(6),18);
    Exit;
  B4881:
    v1 := D.ExternalWord(D.Target(4),2);
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := D.ExternalWord(D.Target(4),3);
    if (v3<0) or (v3>v4) then D.Trap('range');
    v5 := D.ExternalWord(D.Target(4),4);
    v6 := D.Words[D.Check(D.Frame^+6)];
    v7 := LongInt(Int64(v5) - (v6));
    D.Bytes[D.ByteIndex(v1,v3)] := Byte(v7);
    v8 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v8)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine41;
  label B4901, B4914, B4918, B4922, B4928, B4932, B4940, B4943, B4952, B4960, B4969;
  var v1, v2, v3, v4: LongInt;
  begin
    case PC of
      4901: goto B4901;
      4914: goto B4914;
      4918: goto B4918;
      4922: goto B4922;
      4928: goto B4928;
      4932: goto B4932;
      4940: goto B4940;
      4943: goto B4943;
      4952: goto B4952;
      4960: goto B4960;
      4969: goto B4969;
    else D.Trap('invalid continuation') end;
  B4901:
    D.Reserve(5);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    D.Words[D.Check(D.Frame^+6)] := 2147483520;
    D.Words[D.Check(D.Frame^+7)] := 2147483520;
    D.Words[D.Check(D.Frame^+8)] := 2147483520;
    PC := 4914;
    D.Invoke(D.Target(3),1);
    Exit;
  B4914:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    PC := 4918;
    D.Invoke(D.Target(3),1);
    Exit;
  B4918:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    PC := 4922;
    D.Invoke(D.Target(3),1);
    Exit;
  B4922:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 4928;
    D.Enter(21,D.Frame^);
    Exit;
  B4928:
    v1 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    PC := 4932;
    D.Invoke(D.Target(3),3);
    Exit;
  B4932:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 1;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4940;
    D.Invoke(D.Target(6),18);
    Exit;
  B4940:
    PC := 4943;
    D.Invoke(D.Target(6),11);
    Exit;
  B4943:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v3);
    PC := 4952;
    D.Invoke(D.Target(3),3);
    Exit;
  B4952:
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+1)] := 0;
    v2 := D.Words[D.Global(4)];
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 4960;
    D.Invoke(D.Target(6),18);
    Exit;
  B4960:
    v1 := D.ExternalWord(D.Target(3),2);
    v2 := D.Words[D.Check(D.Frame^+8)];
    D.Words[D.Check(Int64(v1)+0)] := v2;
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v3);
    PC := 4969;
    D.Invoke(D.Target(3),3);
    Exit;
  B4969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine42;
  label B4973, B4989, B4994, B4999, B5002, B5003, B5007, B5013, B5020, B5036, B5042, B5046, B5054, B5057, B5062, B5073, B5078, B5082, B5087, B5096, B5097, B5102, B5113, B5118, B5122, B5127, B5136, B5137, B5142, B5153, B5158, B5162, B5167, B5176, B5181, B5190, B5195, B5204, B5208, B5209, B5210, B5213, B5214, B5217, B5224, B5228, B5232, B5233, B5242;
  var v1, v2, v3, v4, v5, v6, v7: LongInt;
  begin
    case PC of
      4973: goto B4973;
      4989: goto B4989;
      4994: goto B4994;
      4999: goto B4999;
      5002: goto B5002;
      5003: goto B5003;
      5007: goto B5007;
      5013: goto B5013;
      5020: goto B5020;
      5036: goto B5036;
      5042: goto B5042;
      5046: goto B5046;
      5054: goto B5054;
      5057: goto B5057;
      5062: goto B5062;
      5073: goto B5073;
      5078: goto B5078;
      5082: goto B5082;
      5087: goto B5087;
      5096: goto B5096;
      5097: goto B5097;
      5102: goto B5102;
      5113: goto B5113;
      5118: goto B5118;
      5122: goto B5122;
      5127: goto B5127;
      5136: goto B5136;
      5137: goto B5137;
      5142: goto B5142;
      5153: goto B5153;
      5158: goto B5158;
      5162: goto B5162;
      5167: goto B5167;
      5176: goto B5176;
      5181: goto B5181;
      5190: goto B5190;
      5195: goto B5195;
      5204: goto B5204;
      5208: goto B5208;
      5209: goto B5209;
      5210: goto B5210;
      5213: goto B5213;
      5214: goto B5214;
      5217: goto B5217;
      5224: goto B5224;
      5228: goto B5228;
      5232: goto B5232;
      5233: goto B5233;
      5242: goto B5242;
    else D.Trap('invalid continuation') end;
  B4973:
    D.Reserve(7);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+188;
    D.Words[D.Check(D.Frame^+9)] := v3;
    v4 := D.Pool()+193;
    D.Words[D.Check(D.Frame^+10)] := v4;
    v5 := D.Words[D.Check(D.Frame^+5)];
    v6 := D.Words[D.Check(Int64(v5)+6)];
    v7 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v6);
    D.ResultWord(v7);
    PC := 4989;
    D.Enter(2,D.Frame^);
    Exit;
  B4989:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 4994;
    D.Invoke(D.Target(5),15);
    Exit;
  B4994:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=4));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5232); goto B5232 end else begin D.Step(4999); goto B4999 end;
  B4999:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5002:
    D.ReturnFrame();
    Exit;
  B5003:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(Int64(v2)+4)];
    D.ResultWord(v3);
    PC := 5007;
    D.Enter(3,D.Frame^);
    Exit;
  B5007:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5013;
    D.Invoke(D.Target(6),18);
    Exit;
  B5013:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ResultWord(1);
    PC := 5020;
    D.Invoke(D.Target(6),1);
    Exit;
  B5020:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5042); goto B5042 end else begin D.Step(5036); goto B5036 end;
  B5036:
    D.Words[D.Check(D.Frame^+6)] := 0;
    D.Words[D.Check(D.Frame^+7)] := 2;
    begin D.Step(5046); goto B5046 end;
  B5042:
    D.Words[D.Check(D.Frame^+6)] := 1;
    D.Words[D.Check(D.Frame^+7)] := 3;
    begin D.Step(5046); goto B5046 end;
  B5046:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(v1) - (1));
    v3 := Ord((v2>=0) and (v2<=3));
    D.ResultWord(v2);
    if v3=0 then begin D.Step(5209); goto B5209 end else begin D.Step(5054); goto B5054 end;
  B5054:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5057:
    D.ResultWord(34);
    PC := 5062;
    D.Invoke(D.Target(4),1);
    Exit;
  B5062:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 5073;
    D.Invoke(D.Target(4),1);
    Exit;
  B5073:
    D.ResultWord(121);
    PC := 5078;
    D.Invoke(D.Target(4),1);
    Exit;
  B5078:
    D.ResultWord(2);
    PC := 5082;
    D.Invoke(D.Target(4),1);
    Exit;
  B5082:
    D.ResultWord(246);
    PC := 5087;
    D.Invoke(D.Target(4),1);
    Exit;
  B5087:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5096;
    D.Invoke(D.Target(4),1);
    Exit;
  B5096:
    D.ReturnFrame();
    Exit;
  B5097:
    D.ResultWord(35);
    PC := 5102;
    D.Invoke(D.Target(4),1);
    Exit;
  B5102:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+6)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 5113;
    D.Invoke(D.Target(4),1);
    Exit;
  B5113:
    D.ResultWord(121);
    PC := 5118;
    D.Invoke(D.Target(4),1);
    Exit;
  B5118:
    D.ResultWord(2);
    PC := 5122;
    D.Invoke(D.Target(4),1);
    Exit;
  B5122:
    D.ResultWord(247);
    PC := 5127;
    D.Invoke(D.Target(4),1);
    Exit;
  B5127:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5136;
    D.Invoke(D.Target(4),1);
    Exit;
  B5136:
    D.ReturnFrame();
    Exit;
  B5137:
    D.ResultWord(35);
    PC := 5142;
    D.Invoke(D.Target(4),1);
    Exit;
  B5142:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Words[D.Check(D.Frame^+7)];
    v4 := LongInt(Cardinal(v3) shl (3 and 31));
    v5 := LongInt(Int64(v2) + (v4));
    D.ResultWord(v5);
    PC := 5153;
    D.Invoke(D.Target(4),1);
    Exit;
  B5153:
    D.ResultWord(121);
    PC := 5158;
    D.Invoke(D.Target(4),1);
    Exit;
  B5158:
    D.ResultWord(7);
    PC := 5162;
    D.Invoke(D.Target(4),1);
    Exit;
  B5162:
    D.ResultWord(247);
    PC := 5167;
    D.Invoke(D.Target(4),1);
    Exit;
  B5167:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5176;
    D.Invoke(D.Target(4),1);
    Exit;
  B5176:
    D.ResultWord(247);
    PC := 5181;
    D.Invoke(D.Target(4),1);
    Exit;
  B5181:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5190;
    D.Invoke(D.Target(4),1);
    Exit;
  B5190:
    D.ResultWord(131);
    PC := 5195;
    D.Invoke(D.Target(4),1);
    Exit;
  B5195:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5204;
    D.Invoke(D.Target(4),1);
    Exit;
  B5204:
    D.ResultWord(0);
    PC := 5208;
    D.Invoke(D.Target(4),1);
    Exit;
  B5208:
    D.ReturnFrame();
    Exit;
  B5209:
    v1 := D.Argument();
    begin D.Step(5210); goto B5210 end;
  B5210:
    D.Trap('TRAP 69');
    Exit;
  B5213:
    D.ReturnFrame();
    Exit;
  B5214:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5217;
    D.Enter(3,D.Frame^);
    Exit;
  B5217:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+8)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+8)];
    D.ResultWord(0);
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5224;
    D.Invoke(D.Target(7),1);
    Exit;
  B5224:
    D.ResultWord(0);
    PC := 5228;
    D.Invoke(D.Target(7),3);
    Exit;
  B5228:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  B5232:
    v1 := D.Argument();
    begin D.Step(5233); goto B5233 end;
  B5233:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Pool()+7;
    v3 := -(1);
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    D.ResultWord(2147483520);
    D.ResultWord(v3);
    PC := 5242;
    D.Enter(4,D.Frame^);
    Exit;
  B5242:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine43;
  label B5243, B5257, B5262, B5265, B5268, B5273, B5277, B5280, B5285, B5289, B5292, B5297, B5301, B5304, B5309, B5313, B5317, B5318, B5322, B5323, B5329, B5330, B5336, B5337, B5341;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5243: goto B5243;
      5257: goto B5257;
      5262: goto B5262;
      5265: goto B5265;
      5268: goto B5268;
      5273: goto B5273;
      5277: goto B5277;
      5280: goto B5280;
      5285: goto B5285;
      5289: goto B5289;
      5292: goto B5292;
      5297: goto B5297;
      5301: goto B5301;
      5304: goto B5304;
      5309: goto B5309;
      5313: goto B5313;
      5317: goto B5317;
      5318: goto B5318;
      5322: goto B5322;
      5323: goto B5323;
      5329: goto B5329;
      5330: goto B5330;
      5336: goto B5336;
      5337: goto B5337;
      5341: goto B5341;
    else D.Trap('invalid continuation') end;
  B5243:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+197;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := D.Words[D.Check(Int64(v4)+6)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 5257;
    D.Invoke(D.Target(5),15);
    Exit;
  B5257:
    v1 := D.Argument();
    v2 := Ord((v1>=0) and (v1<=7));
    D.ResultWord(v1);
    if v2=0 then begin D.Step(5337); goto B5337 end else begin D.Step(5262); goto B5262 end;
  B5262:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5265:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5268;
    D.Enter(7,D.Frame^);
    Exit;
  B5268:
    D.ResultWord(4);
    D.ResultWord(1);
    PC := 5273;
    D.Invoke(D.Target(6),17);
    Exit;
  B5273:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5277:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5280;
    D.Enter(7,D.Frame^);
    Exit;
  B5280:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5285;
    D.Invoke(D.Target(6),17);
    Exit;
  B5285:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5289:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5292;
    D.Enter(7,D.Frame^);
    Exit;
  B5292:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5297;
    D.Invoke(D.Target(6),17);
    Exit;
  B5297:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5301:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5304;
    D.Enter(7,D.Frame^);
    Exit;
  B5304:
    D.ResultWord(4);
    D.ResultWord(0);
    PC := 5309;
    D.Invoke(D.Target(6),17);
    Exit;
  B5309:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5313:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5317;
    D.Enter(2,D.Frame^);
    Exit;
  B5317:
    D.ReturnFrame();
    Exit;
  B5318:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5322;
    D.Enter(2,D.Frame^);
    Exit;
  B5322:
    D.ReturnFrame();
    Exit;
  B5323:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5329;
    D.Invoke(D.Target(8),11);
    Exit;
  B5329:
    D.ReturnFrame();
    Exit;
  B5330:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5336;
    D.Invoke(D.Target(8),11);
    Exit;
  B5336:
    D.ReturnFrame();
    Exit;
  B5337:
    v1 := D.Argument();
    D.Trap('TRAP 69');
    Exit;
  B5341:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine44;
  label B5342, B5351, B5356, B5361, B5367, B5371, B5379, B5382, B5387, B5398, B5405, B5421, B5426, B5428, B5433, B5438, B5445, B5451, B5467, B5473, B5477, B5489, B5494, B5503, B5508, B5517, B5522, B5531, B5535, B5544, B5548, B5553, B5557, B5573, B5581, B5587, B5596, B5599, B5604, B5613, B5618, B5627, B5632, B5637, B5641, B5646, B5655, B5660, B5669, B5674, B5683, B5687, B5692, B5701, B5706, B5711, B5717, B5720, B5724, B5740, B5745, B5750, B5755, B5757, B5762, B5765, B5770, B5772, B5777, B5794;
  var v1, v2, v3, v4, v5, v6: LongInt;
  begin
    case PC of
      5342: goto B5342;
      5351: goto B5351;
      5356: goto B5356;
      5361: goto B5361;
      5367: goto B5367;
      5371: goto B5371;
      5379: goto B5379;
      5382: goto B5382;
      5387: goto B5387;
      5398: goto B5398;
      5405: goto B5405;
      5421: goto B5421;
      5426: goto B5426;
      5428: goto B5428;
      5433: goto B5433;
      5438: goto B5438;
      5445: goto B5445;
      5451: goto B5451;
      5467: goto B5467;
      5473: goto B5473;
      5477: goto B5477;
      5489: goto B5489;
      5494: goto B5494;
      5503: goto B5503;
      5508: goto B5508;
      5517: goto B5517;
      5522: goto B5522;
      5531: goto B5531;
      5535: goto B5535;
      5544: goto B5544;
      5548: goto B5548;
      5553: goto B5553;
      5557: goto B5557;
      5573: goto B5573;
      5581: goto B5581;
      5587: goto B5587;
      5596: goto B5596;
      5599: goto B5599;
      5604: goto B5604;
      5613: goto B5613;
      5618: goto B5618;
      5627: goto B5627;
      5632: goto B5632;
      5637: goto B5637;
      5641: goto B5641;
      5646: goto B5646;
      5655: goto B5655;
      5660: goto B5660;
      5669: goto B5669;
      5674: goto B5674;
      5683: goto B5683;
      5687: goto B5687;
      5692: goto B5692;
      5701: goto B5701;
      5706: goto B5706;
      5711: goto B5711;
      5717: goto B5717;
      5720: goto B5720;
      5724: goto B5724;
      5740: goto B5740;
      5745: goto B5745;
      5750: goto B5750;
      5755: goto B5755;
      5757: goto B5757;
      5762: goto B5762;
      5765: goto B5765;
      5770: goto B5770;
      5772: goto B5772;
      5777: goto B5777;
      5794: goto B5794;
    else D.Trap('invalid continuation') end;
  B5342:
    D.Reserve(9);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+6)];
    v5 := D.Words[D.Check(Int64(v4)+5)];
    v6 := D.Words[D.Check(Int64(v5)+4)];
    D.ResultWord(v6);
    PC := 5351;
    D.Enter(3,D.Frame^);
    Exit;
  B5351:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+7)] := v1;
    v2 := D.Words[D.Check(D.Frame^+6)];
    v3 := D.Words[D.Check(Int64(v2)+5)];
    v4 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5356;
    D.Enter(2,D.Frame^);
    Exit;
  B5356:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+7)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5361;
    D.Invoke(D.Target(6),18);
    Exit;
  B5361:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 4);
    if v2=0 then begin D.Step(5717); goto B5717 end else begin D.Step(5367); goto B5367 end;
  B5367:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5371;
    D.Enter(2,D.Frame^);
    Exit;
  B5371:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    if v3=0 then begin D.Step(5548); goto B5548 end else begin D.Step(5379); goto B5379 end;
  B5379:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5387); goto B5387 end else begin D.Step(5382); goto B5382 end;
  B5382:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := -(v2);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5387); goto B5387 end;
  B5387:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := v2 and (31);
    D.Words[D.Check(Int64(v1)+1)] := v3;
    D.ResultWord(1);
    PC := 5398;
    D.Invoke(D.Target(6),1);
    Exit;
  B5398:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 >= 16);
    if v3=0 then begin D.Step(5445); goto B5445 end else begin D.Step(5405); goto B5405 end;
  B5405:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5428); goto B5428 end else begin D.Step(5421); goto B5421 end;
  B5421:
    D.ResultWord(146);
    PC := 5426;
    D.Invoke(D.Target(4),1);
    Exit;
  B5426:
    begin D.Step(5438); goto B5438 end;
  B5428:
    D.ResultWord(135);
    PC := 5433;
    D.Invoke(D.Target(4),1);
    Exit;
  B5433:
    D.ResultWord(203);
    PC := 5438;
    D.Invoke(D.Target(4),1);
    Exit;
  B5438:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (16));
    D.Words[D.Check(Int64(v1)+1)] := v3;
    begin D.Step(5445); goto B5445 end;
  B5445:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := Ord(v2 <= 3);
    if v3=0 then begin D.Step(5548); goto B5548 end else begin D.Step(5451); goto B5451 end;
  B5451:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5473); goto B5473 end else begin D.Step(5467); goto B5467 end;
  B5467:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    begin D.Step(5477); goto B5477 end;
  B5473:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    begin D.Step(5477); goto B5477 end;
  B5477:
    D.Words[D.Check(D.Frame^+11)] := 0;
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    v3 := LongInt(Int64(v2) - (1));
    D.Words[D.Check(D.Frame^+12)] := v3;
    v4 := Ord(v3 >= 0);
    if v4=0 then begin D.Step(5544); goto B5544 end else begin D.Step(5489); goto B5489 end;
  B5489:
    D.ResultWord(209);
    PC := 5494;
    D.Invoke(D.Target(4),1);
    Exit;
  B5494:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 5503;
    D.Invoke(D.Target(4),1);
    Exit;
  B5503:
    D.ResultWord(209);
    PC := 5508;
    D.Invoke(D.Target(4),1);
    Exit;
  B5508:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5517;
    D.Invoke(D.Target(4),1);
    Exit;
  B5517:
    D.ResultWord(128);
    PC := 5522;
    D.Invoke(D.Target(4),1);
    Exit;
  B5522:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5531;
    D.Invoke(D.Target(4),1);
    Exit;
  B5531:
    D.ResultWord(0);
    PC := 5535;
    D.Invoke(D.Target(4),1);
    Exit;
  B5535:
    v1 := D.Words[D.Check(D.Frame^+11)];
    v2 := LongInt(Int64(v1) + (1));
    D.Words[D.Check(D.Frame^+11)] := v2;
    v3 := D.Words[D.Check(D.Frame^+12)];
    v4 := Ord(v2 > v3);
    if v4=0 then begin D.Step(5489); goto B5489 end else begin D.Step(5544); goto B5544 end;
  B5544:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5548:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5553;
    D.Invoke(D.Target(6),18);
    Exit;
  B5553:
    D.ResultWord(2);
    PC := 5557;
    D.Invoke(D.Target(6),1);
    Exit;
  B5557:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5581); goto B5581 end else begin D.Step(5573); goto B5573 end;
  B5573:
    D.Words[D.Check(D.Frame^+8)] := 1;
    D.Words[D.Check(D.Frame^+9)] := 3;
    D.Words[D.Check(D.Frame^+10)] := 0;
    begin D.Step(5587); goto B5587 end;
  B5581:
    D.Words[D.Check(D.Frame^+8)] := 0;
    D.Words[D.Check(D.Frame^+9)] := 2;
    D.Words[D.Check(D.Frame^+10)] := 1;
    begin D.Step(5587); goto B5587 end;
  B5587:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+0)];
    v3 := Ord((Cardinal(v2)<32) and Odd(Cardinal(776) shr (v2 and 31)));
    v4 := Ord(v3=0);
    if v4=0 then begin D.Step(5641); goto B5641 end else begin D.Step(5596); goto B5596 end;
  B5596:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5613); goto B5613 end else begin D.Step(5599); goto B5599 end;
  B5599:
    D.ResultWord(246);
    PC := 5604;
    D.Invoke(D.Target(4),1);
    Exit;
  B5604:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+24);
    D.ResultWord(v3);
    PC := 5613;
    D.Invoke(D.Target(4),1);
    Exit;
  B5613:
    D.ResultWord(128);
    PC := 5618;
    D.Invoke(D.Target(4),1);
    Exit;
  B5618:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 5627;
    D.Invoke(D.Target(4),1);
    Exit;
  B5627:
    D.ResultWord(31);
    PC := 5632;
    D.Invoke(D.Target(4),1);
    Exit;
  B5632:
    D.ResultWord(116);
    PC := 5637;
    D.Invoke(D.Target(4),1);
    Exit;
  B5637:
    D.ResultWord(11);
    PC := 5641;
    D.Invoke(D.Target(4),1);
    Exit;
  B5641:
    D.ResultWord(209);
    PC := 5646;
    D.Invoke(D.Target(4),1);
    Exit;
  B5646:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+32);
    D.ResultWord(v3);
    PC := 5655;
    D.Invoke(D.Target(4),1);
    Exit;
  B5655:
    D.ResultWord(209);
    PC := 5660;
    D.Invoke(D.Target(4),1);
    Exit;
  B5660:
    v1 := D.Words[D.Check(D.Frame^+9)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5669;
    D.Invoke(D.Target(4),1);
    Exit;
  B5669:
    D.ResultWord(128);
    PC := 5674;
    D.Invoke(D.Target(4),1);
    Exit;
  B5674:
    v1 := D.Words[D.Check(D.Frame^+8)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := D.Check(Int64(v2)+16);
    D.ResultWord(v3);
    PC := 5683;
    D.Invoke(D.Target(4),1);
    Exit;
  B5683:
    D.ResultWord(0);
    PC := 5687;
    D.Invoke(D.Target(4),1);
    Exit;
  B5687:
    D.ResultWord(254);
    PC := 5692;
    D.Invoke(D.Target(4),1);
    Exit;
  B5692:
    v1 := D.Words[D.Check(D.Frame^+10)];
    v2 := LongInt(Int64(192) + (v1));
    v3 := LongInt(Int64(v2) + (8));
    D.ResultWord(v3);
    PC := 5701;
    D.Invoke(D.Target(4),1);
    Exit;
  B5701:
    D.ResultWord(117);
    PC := 5706;
    D.Invoke(D.Target(4),1);
    Exit;
  B5706:
    v1 := -(11);
    D.ResultWord(v1);
    PC := 5711;
    D.Invoke(D.Target(4),1);
    Exit;
  B5711:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    begin D.Step(5794); goto B5794 end;
  B5717:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    D.ResultWord(v2);
    PC := 5720;
    D.Enter(7,D.Frame^);
    Exit;
  B5720:
    D.ResultWord(2);
    PC := 5724;
    D.Invoke(D.Target(6),1);
    Exit;
  B5724:
    v1 := D.ExternalWord(D.Target(6),5);
    v2 := D.ExternalWord(D.Target(6),4);
    v3 := LongInt(Int64(v2) - (1));
    if (v3<0) or (v3>99) then D.Trap('range');
    v4 := D.Words[D.Check(Int64(v1)+(v3))];
    v5 := Ord(v4 = 1);
    if v5=0 then begin D.Step(5745); goto B5745 end else begin D.Step(5740); goto B5740 end;
  B5740:
    D.ResultWord(145);
    PC := 5745;
    D.Invoke(D.Target(4),1);
    Exit;
  B5745:
    v1 := D.Words[D.Check(D.Frame^+7)];
    v2 := Ord(v1 = 1);
    if v2=0 then begin D.Step(5757); goto B5757 end else begin D.Step(5750); goto B5750 end;
  B5750:
    D.ResultWord(210);
    PC := 5755;
    D.Invoke(D.Target(4),1);
    Exit;
  B5755:
    begin D.Step(5762); goto B5762 end;
  B5757:
    D.ResultWord(211);
    PC := 5762;
    D.Invoke(D.Target(4),1);
    Exit;
  B5762:
    v1 := D.Words[D.Check(D.Frame^+4)];
    if v1=0 then begin D.Step(5772); goto B5772 end else begin D.Step(5765); goto B5765 end;
  B5765:
    D.ResultWord(200);
    PC := 5770;
    D.Invoke(D.Target(4),1);
    Exit;
  B5770:
    begin D.Step(5777); goto B5777 end;
  B5772:
    D.ResultWord(192);
    PC := 5777;
    D.Invoke(D.Target(4),1);
    Exit;
  B5777:
    v1 := D.ExternalAddress(D.Target(6),4);
    Dec(D.Words[D.Check(v1)],1);
    v2 := D.ExternalWord(D.Target(6),5);
    v3 := D.ExternalWord(D.Target(6),4);
    v4 := LongInt(Int64(v3) - (1));
    if (v4<0) or (v4>99) then D.Trap('range');
    D.Words[D.Check(Int64(v2)+(v4))] := 1;
    begin D.Step(5794); goto B5794 end;
  B5794:
    v1 := D.Words[D.Check(D.Frame^+5)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine45;
  label B5798, B5806, B5811, B5822;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5798: goto B5798;
      5806: goto B5806;
      5811: goto B5811;
      5822: goto B5822;
    else D.Trap('invalid continuation') end;
  B5798:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5806;
    D.Enter(2,D.Frame^);
    Exit;
  B5806:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5811;
    D.Invoke(D.Target(6),18);
    Exit;
  B5811:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := 1;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 5822;
    D.Invoke(D.Target(6),6);
    Exit;
  B5822:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine46;
  label B5823, B5831, B5836, B5848;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5823: goto B5823;
      5831: goto B5831;
      5836: goto B5836;
      5848: goto B5848;
    else D.Trap('invalid continuation') end;
  B5823:
    D.Reserve(2);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v4);
    D.ResultWord(v5);
    PC := 5831;
    D.Enter(2,D.Frame^);
    Exit;
  B5831:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(1);
    PC := 5836;
    D.Invoke(D.Target(6),18);
    Exit;
  B5836:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    v2 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v2)+1)] := 223;
    v3 := D.Words[D.Global(4)];
    D.ResultWord(5);
    D.ResultWord(v3);
    PC := 5848;
    D.Invoke(D.Target(6),6);
    Exit;
  B5848:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine47;
  label B5849, B5857, B5862, B5868;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5849: goto B5849;
      5857: goto B5857;
      5862: goto B5862;
      5868: goto B5868;
    else D.Trap('invalid continuation') end;
  B5849:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5857;
    D.Enter(3,D.Frame^);
    Exit;
  B5857:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5862;
    D.Enter(2,D.Frame^);
    Exit;
  B5862:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5868;
    D.Invoke(D.Target(7),2);
    Exit;
  B5868:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 1;
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine48;
  label B5872, B5880, B5885, B5891, B5894, B5900, B5905;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5872: goto B5872;
      5880: goto B5880;
      5885: goto B5885;
      5891: goto B5891;
      5894: goto B5894;
      5900: goto B5900;
      5905: goto B5905;
    else D.Trap('invalid continuation') end;
  B5872:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+6)];
    v5 := D.Words[D.Check(Int64(v4)+4)];
    D.ResultWord(v5);
    PC := 5880;
    D.Enter(3,D.Frame^);
    Exit;
  B5880:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+5)];
    v3 := D.Words[D.Check(Int64(v2)+6)];
    v4 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v3);
    D.ResultWord(v4);
    PC := 5885;
    D.Enter(2,D.Frame^);
    Exit;
  B5885:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(0);
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5891;
    D.Invoke(D.Target(7),1);
    Exit;
  B5891:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+4)];
    D.ResultWord(v2);
    PC := 5894;
    D.Enter(3,D.Frame^);
    Exit;
  B5894:
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+6)] := v1;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 5900;
    D.Invoke(D.Target(8),2);
    Exit;
  B5900:
    v1 := D.Words[D.Check(D.Frame^+4)];
    v2 := D.Words[D.Check(D.Frame^+6)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5905;
    D.Invoke(D.Target(7),5);
    Exit;
  B5905:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine2;
  label B5906, B5919, B5929, B5935, B5938, B5948, B5951, B5955, B5959, B5963, B5964, B5968, B5969, B5977, B5981, B5982, B5986, B5987, B5991, B5992, B5996, B5997, B6001, B6002, B6006, B6007, B6012, B6013, B6018, B6019, B6023, B6024, B6028, B6029, B6033, B6034, B6038, B6039, B6043, B6044, B6048, B6049, B6053, B6054, B6058, B6059, B6063, B6064, B6068, B6069, B6074, B6075, B6080, B6081, B6086, B6087, B6092, B6093, B6098, B6099, B6104, B6105, B6111, B6112, B6118, B6119, B6125, B6126, B6132, B6133, B6139, B6140, B6146, B6147, B6153, B6154, B6160, B6161, B6166, B6167, B6168, B6173;
  var v1, v2, v3, v4, v5: LongInt;
  begin
    case PC of
      5906: goto B5906;
      5919: goto B5919;
      5929: goto B5929;
      5935: goto B5935;
      5938: goto B5938;
      5948: goto B5948;
      5951: goto B5951;
      5955: goto B5955;
      5959: goto B5959;
      5963: goto B5963;
      5964: goto B5964;
      5968: goto B5968;
      5969: goto B5969;
      5977: goto B5977;
      5981: goto B5981;
      5982: goto B5982;
      5986: goto B5986;
      5987: goto B5987;
      5991: goto B5991;
      5992: goto B5992;
      5996: goto B5996;
      5997: goto B5997;
      6001: goto B6001;
      6002: goto B6002;
      6006: goto B6006;
      6007: goto B6007;
      6012: goto B6012;
      6013: goto B6013;
      6018: goto B6018;
      6019: goto B6019;
      6023: goto B6023;
      6024: goto B6024;
      6028: goto B6028;
      6029: goto B6029;
      6033: goto B6033;
      6034: goto B6034;
      6038: goto B6038;
      6039: goto B6039;
      6043: goto B6043;
      6044: goto B6044;
      6048: goto B6048;
      6049: goto B6049;
      6053: goto B6053;
      6054: goto B6054;
      6058: goto B6058;
      6059: goto B6059;
      6063: goto B6063;
      6064: goto B6064;
      6068: goto B6068;
      6069: goto B6069;
      6074: goto B6074;
      6075: goto B6075;
      6080: goto B6080;
      6081: goto B6081;
      6086: goto B6086;
      6087: goto B6087;
      6092: goto B6092;
      6093: goto B6093;
      6098: goto B6098;
      6099: goto B6099;
      6104: goto B6104;
      6105: goto B6105;
      6111: goto B6111;
      6112: goto B6112;
      6118: goto B6118;
      6119: goto B6119;
      6125: goto B6125;
      6126: goto B6126;
      6132: goto B6132;
      6133: goto B6133;
      6139: goto B6139;
      6140: goto B6140;
      6146: goto B6146;
      6147: goto B6147;
      6153: goto B6153;
      6154: goto B6154;
      6160: goto B6160;
      6161: goto B6161;
      6166: goto B6166;
      6167: goto B6167;
      6168: goto B6168;
      6173: goto B6173;
    else D.Trap('invalid continuation') end;
  B5906:
    D.Reserve(3);
    v1 := D.Argument();
    D.Words[D.Check(D.Frame^+4)] := v1;
    v2 := D.Argument();
    D.Words[D.Check(D.Frame^+5)] := v2;
    v3 := D.Pool()+205;
    D.Words[D.Check(D.Frame^+6)] := v3;
    v4 := D.Words[D.Check(D.Frame^+5)];
    v5 := Ord(v4 = 2147483520);
    if v5=0 then begin D.Step(5929); goto B5929 end else begin D.Step(5919); goto B5919 end;
  B5919:
    v1 := D.Pool()+2;
    v2 := -(1);
    D.ResultWord(2147483520);
    D.ResultWord(v1);
    D.ResultWord(17);
    D.ResultWord(2147483520);
    D.ResultWord(v2);
    PC := 5929;
    D.Enter(4,D.Frame^);
    Exit;
  B5929:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := Ord(v2 <> 1);
    if v3=0 then begin D.Step(5938); goto B5938 end else begin D.Step(5935); goto B5935 end;
  B5935:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+1)];
    D.Words[D.Global(3)] := v2;
    begin D.Step(5938); goto B5938 end;
  B5938:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+2)];
    v3 := LongInt(Int64(v2) - (1));
    v4 := Ord((v3>=0) and (v3<=73));
    D.ResultWord(v3);
    if v4=0 then begin D.Step(6167); goto B6167 end else begin D.Step(5948); goto B5948 end;
  B5948:
    v1 := D.Words[D.Check(D.Frame^+6)];
    v2 := D.Argument();
    v3 := D.Words[D.Check(Int64(v2)+(v1))];
    PC := v3;
    Exit;
  B5951:
    v1 := D.Words[D.Global(2)];
    D.Store(v1);
    v2 := D.Words[D.Check(D.Frame^+5)];
    D.ResultWord(v2);
    PC := 5955;
    D.IndirectCall();
    Exit;
  B5955:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 0;
    D.ReturnFrame();
    Exit;
  B5959:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5963;
    D.Enter(38,D.Frame^);
    Exit;
  B5963:
    D.ReturnFrame();
    Exit;
  B5964:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5968;
    D.Enter(37,D.Frame^);
    Exit;
  B5968:
    D.ReturnFrame();
    Exit;
  B5969:
    v1 := D.Words[D.Check(D.Frame^+4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Words[D.Check(D.Frame^+4)];
    v3 := D.Words[D.Check(D.Frame^+5)];
    v4 := D.Words[D.Check(Int64(v3)+7)];
    D.Words[D.Check(Int64(v2)+1)] := v4;
    D.ReturnFrame();
    Exit;
  B5977:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5981;
    D.Enter(23,D.Frame^);
    Exit;
  B5981:
    D.ReturnFrame();
    Exit;
  B5982:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5986;
    D.Enter(24,D.Frame^);
    Exit;
  B5986:
    D.ReturnFrame();
    Exit;
  B5987:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5991;
    D.Enter(26,D.Frame^);
    Exit;
  B5991:
    D.ReturnFrame();
    Exit;
  B5992:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 5996;
    D.Enter(29,D.Frame^);
    Exit;
  B5996:
    D.ReturnFrame();
    Exit;
  B5997:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6001;
    D.Enter(34,D.Frame^);
    Exit;
  B6001:
    D.ReturnFrame();
    Exit;
  B6002:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6006;
    D.Enter(35,D.Frame^);
    Exit;
  B6006:
    D.ReturnFrame();
    Exit;
  B6007:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(0);
    PC := 6012;
    D.Enter(44,D.Frame^);
    Exit;
  B6012:
    D.ReturnFrame();
    Exit;
  B6013:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(1);
    PC := 6018;
    D.Enter(44,D.Frame^);
    Exit;
  B6018:
    D.ReturnFrame();
    Exit;
  B6019:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6023;
    D.Enter(30,D.Frame^);
    Exit;
  B6023:
    D.ReturnFrame();
    Exit;
  B6024:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6028;
    D.Enter(47,D.Frame^);
    Exit;
  B6028:
    D.ReturnFrame();
    Exit;
  B6029:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6033;
    D.Enter(48,D.Frame^);
    Exit;
  B6033:
    D.ReturnFrame();
    Exit;
  B6034:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6038;
    D.Enter(46,D.Frame^);
    Exit;
  B6038:
    D.ReturnFrame();
    Exit;
  B6039:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6043;
    D.Enter(45,D.Frame^);
    Exit;
  B6043:
    D.ReturnFrame();
    Exit;
  B6044:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6048;
    D.Enter(43,D.Frame^);
    Exit;
  B6048:
    D.ReturnFrame();
    Exit;
  B6049:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6053;
    D.Enter(42,D.Frame^);
    Exit;
  B6053:
    D.ReturnFrame();
    Exit;
  B6054:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6058;
    D.Enter(41,D.Frame^);
    Exit;
  B6058:
    D.ReturnFrame();
    Exit;
  B6059:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6063;
    D.Enter(40,D.Frame^);
    Exit;
  B6063:
    D.ReturnFrame();
    Exit;
  B6064:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6068;
    D.Enter(39,D.Frame^);
    Exit;
  B6068:
    D.ReturnFrame();
    Exit;
  B6069:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(12);
    PC := 6074;
    D.Enter(19,D.Frame^);
    Exit;
  B6074:
    D.ReturnFrame();
    Exit;
  B6075:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(14);
    PC := 6080;
    D.Enter(19,D.Frame^);
    Exit;
  B6080:
    D.ReturnFrame();
    Exit;
  B6081:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(15);
    PC := 6086;
    D.Enter(19,D.Frame^);
    Exit;
  B6086:
    D.ReturnFrame();
    Exit;
  B6087:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(13);
    PC := 6092;
    D.Enter(19,D.Frame^);
    Exit;
  B6092:
    D.ReturnFrame();
    Exit;
  B6093:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(4);
    PC := 6098;
    D.Enter(19,D.Frame^);
    Exit;
  B6098:
    D.ReturnFrame();
    Exit;
  B6099:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    D.ResultWord(5);
    PC := 6104;
    D.Enter(19,D.Frame^);
    Exit;
  B6104:
    D.ReturnFrame();
    Exit;
  B6105:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6111;
    D.Invoke(D.Target(8),11);
    Exit;
  B6111:
    D.ReturnFrame();
    Exit;
  B6112:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6118;
    D.Invoke(D.Target(8),3);
    Exit;
  B6118:
    D.ReturnFrame();
    Exit;
  B6119:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6125;
    D.Invoke(D.Target(8),4);
    Exit;
  B6125:
    D.ReturnFrame();
    Exit;
  B6126:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6132;
    D.Invoke(D.Target(8),5);
    Exit;
  B6132:
    D.ReturnFrame();
    Exit;
  B6133:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6139;
    D.Invoke(D.Target(8),6);
    Exit;
  B6139:
    D.ReturnFrame();
    Exit;
  B6140:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6146;
    D.Invoke(D.Target(8),7);
    Exit;
  B6146:
    D.ReturnFrame();
    Exit;
  B6147:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6153;
    D.Invoke(D.Target(8),9);
    Exit;
  B6153:
    D.ReturnFrame();
    Exit;
  B6154:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6160;
    D.Invoke(D.Target(8),9);
    Exit;
  B6160:
    D.ReturnFrame();
    Exit;
  B6161:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(Int64(v1)+6)];
    v3 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v2);
    D.ResultWord(v3);
    PC := 6166;
    D.Enter(36,D.Frame^);
    Exit;
  B6166:
    D.ReturnFrame();
    Exit;
  B6167:
    v1 := D.Argument();
    begin D.Step(6168); goto B6168 end;
  B6168:
    v1 := D.Words[D.Check(D.Frame^+5)];
    v2 := D.Words[D.Check(D.Frame^+4)];
    D.ResultWord(v1);
    D.ResultWord(v2);
    PC := 6173;
    D.Invoke(D.Target(8),17);
    Exit;
  B6173:
    D.ReturnFrame();
    Exit;
  end;
  procedure Routine0;
  label B6174;
  var v1, v2: LongInt;
  begin
    case PC of
      6174: goto B6174;
    else D.Trap('invalid continuation') end;
  B6174:
    D.Words[D.Global(3)] := 0;
    v1 := D.Words[D.Global(4)];
    D.Words[D.Check(Int64(v1)+0)] := 3;
    v2 := D.Token(0,2);
    D.Words[D.ExternalAddress(D.Target(8),2)] := v2;
    D.ResultWord(0);
    D.ReturnFrame();
    Exit;
  end;
begin
  case PC of
    196..233: Routine4;
    236..274: Routine5;
    276..299: Routine6;
    300..314: Routine3;
    317..339: Routine7;
    340..408: Routine8;
    413..480: Routine9;
    481..737: Routine10;
    742..794: Routine11;
    799..924: Routine12;
    925..1135: Routine13;
    1136..1143: Routine14;
    1144..1419: Routine15;
    1420..1545: Routine16;
    1550..1628: Routine17;
    1630..1692: Routine18;
    1693..1737: Routine19;
    1757..1763: Routine20;
    1786..2169: Routine21;
    2190..2313: Routine1;
    2334..2598: Routine22;
    2599..2743: Routine23;
    2744..2979: Routine24;
    2980..3052: Routine25;
    3070..3288: Routine26;
    3289..3392: Routine27;
    3410..3521: Routine28;
    3539..3673: Routine29;
    3674..3751: Routine30;
    3752..3875: Routine31;
    3893..4043: Routine32;
    4060..4191: Routine33;
    4209..4300: Routine34;
    4301..4374: Routine35;
    4375..4421: Routine36;
    4422..4567: Routine37;
    4568..4640: Routine38;
    4641..4832: Routine39;
    4833..4881: Routine40;
    4901..4969: Routine41;
    4973..5242: Routine42;
    5243..5341: Routine43;
    5342..5794: Routine44;
    5798..5822: Routine45;
    5823..5848: Routine46;
    5849..5868: Routine47;
    5872..5905: Routine48;
    5906..6173: Routine2;
    6174..6174: Routine0;
  else D.Trap('invalid procedure') end;
end;
end.
